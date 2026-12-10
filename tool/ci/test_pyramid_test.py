import base64
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
import unittest
from pathlib import Path


REPO = Path(__file__).resolve().parents[2]


class PyramidTest(unittest.TestCase):
    def run_integration(self, files, arguments, flutter=None, env=None, dart_defines=(), **programs):
        with tempfile.TemporaryDirectory(prefix="morsecq-integration-") as temp:
            root = Path(temp)
            scripts = root / "tool/ci"
            scripts.mkdir(parents=True)
            runner = scripts / "run_integration_tests.sh"
            shutil.copy(REPO / "tool/ci/run_integration_tests.sh", runner)
            shutil.copy(REPO / "tool/ci/run_with_deadline.py", scripts)
            shutil.copy(REPO / "tool/ci/run_ios_xctest.sh", scripts)
            suite = root / "apps/morsecq/integration_test"
            suite.mkdir(parents=True)
            if dart_defines:
                config = suite.parent / "ios/Flutter/Generated.xcconfig"
                config.parent.mkdir(parents=True)
                config.write_text("DART_DEFINES=" + ",".join(dart_defines) + "\n")
            for name in files:
                (suite / name).touch()
            programs["flutter"] = flutter or 'printf "FILE %s\\n" "$2"'
            for name, body in programs.items():
                program = root / name
                if not body.startswith("#!"):
                    body = "#!/usr/bin/env bash\n" + body
                program.write_text(body + "\n")
                program.chmod(0o755)
            return subprocess.run(
                ["bash", str(runner), *arguments],
                env={**os.environ, "PATH": f"{root}:{os.environ['PATH']}", **(env or {})},
                capture_output=True,
                text=True,
                timeout=20,
            )

    def test_rejects_a_skip_for_a_file_that_does_not_exist(self):
        result = self.run_integration(
            ["real_test.dart"], ["-d", "phone", "--skip", "typo_test.dart"]
        )
        self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertIn("typo_test.dart", result.stderr)
        self.assertNotIn("FILE ", result.stdout)

    def test_skip_matches_only_an_exact_filename(self):
        result = self.run_integration(
            ["a.b_test.dart", "axb_test.dart"],
            ["-d", "phone", "--skip", "axb_test.dart"],
        )
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("SKIP axb_test.dart", result.stdout)
        self.assertIn("FILE integration_test/a.b_test.dart", result.stdout)

    def test_only_mobile_runs_report_rotation_coverage(self):
        for device in ["linux", "macos", "windows", "emulator-5554"]:
            with self.subTest(device=device):
                result = self.run_integration(
                    ["launch_test.dart", "rotation_test.dart"], ["-d", device]
                )
                self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                if device == "emulator-5554":
                    self.assertIn("PASS rotation_test.dart", result.stdout)
                else:
                    self.assertIn("SKIP rotation_test.dart", result.stdout)
                    self.assertNotIn("FILE integration_test/rotation_test.dart", result.stdout)

    def test_deadline_uses_the_runner_shell_and_preserves_flutter_arguments(self):
        result = self.run_integration(
            ["launch_test.dart"],
            ["-d", "named device"],
            flutter='printf "DEVICE <%s>\\n" "$4"',
            bash='#!/bin/bash\n'
                 'if [[ "$1" == -c ]]; then exit 99; fi\n'
                 'exec /bin/bash "$@"',
        )
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("DEVICE <named device>", result.stdout)

    def test_device_timeout_retries_then_reports_later_files(self):
        result = self.run_integration(
            ["a_hung_test.dart", "z_ready_test.dart"],
            ["-d", "emulator-5554"],
            flutter=('echo "FILE $2"\n'
                     'if [[ "$2" == integration_test/a_hung_test.dart ]]; then sleep 3; fi'),
            env={"MORSECQ_E2E_TIMEOUT_SECONDS": "1"},
        )
        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
        self.assertEqual(result.stdout.count("FILE integration_test/a_hung_test.dart"), 2)
        self.assertIn("FAIL a_hung_test.dart", result.stdout)
        self.assertIn("PASS z_ready_test.dart", result.stdout)
        self.assertIn("timed out after 1", result.stderr)

    def test_an_interrupted_attempt_is_not_retried(self):
        result = self.run_integration(
            ["a_interrupt_test.dart", "z_ready_test.dart"],
            ["-d", "phone"],
            flutter='echo "FILE $2"; exit 130',
        )
        self.assertEqual(result.returncode, 130, result.stdout + result.stderr)
        self.assertEqual(result.stdout.count("FILE integration_test/a_interrupt_test.dart"), 1)
        self.assertNotIn("FILE integration_test/z_ready_test.dart", result.stdout)

    def test_windows_unit_keeps_python_fixtures_out_of_the_local_run(self):
        with tempfile.TemporaryDirectory(prefix="morsecq-windows-unit-") as temp:
            root = Path(temp)
            for command, body in {
                "uname": "echo MINGW64_NT",
                "flutter": "exit 0",
                "dart": "exit 0",
                "python3": "echo unexpected-Python; exit 99",
            }.items():
                program = root / command
                program.write_text("#!/bin/bash\n" + body + "\n")
                program.chmod(0o755)
            env = {**os.environ, "PATH": f"{root}:{os.environ['PATH']}"}
            commands = ["bash", str(REPO / "tool/test_pyramid.sh"), "--level"]
            unit = subprocess.run(
                [*commands, "unit"], env=env, capture_output=True, text=True, timeout=20
            )
            self.assertEqual(unit.returncode, 0, unit.stdout + unit.stderr)
            self.assertIn("SKIP (requires macOS or Linux)", unit.stdout)
            self.assertNotIn("unexpected-Python", unit.stdout)
            automation = subprocess.run(
                [*commands, "automation"], env=env, capture_output=True, text=True, timeout=20
            )
            self.assertEqual(automation.returncode, 64, automation.stdout + automation.stderr)
            self.assertIn("requires macOS or Linux", automation.stderr)

    def test_local_automation_level_runs_both_python_suites(self):
        with tempfile.TemporaryDirectory(prefix="morsecq-regressions-") as temp:
            root = Path(temp)
            python = root / "python3"
            python.write_text('#!/bin/bash\nprintf "PYTHON %s\\n" "$1"\n')
            python.chmod(0o755)
            result = subprocess.run(
                ["bash", str(REPO / "tool/test_pyramid.sh"), "--level", "automation"],
                env={**os.environ, "PATH": f"{root}:{os.environ['PATH']}"},
                capture_output=True,
                text=True,
                timeout=20,
            )
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn("PYTHON tool/ci/test_pyramid_test.py", result.stdout)
            self.assertIn("PYTHON tool/screenshots/capture_import_test.py", result.stdout)

    def test_a_shard_with_all_its_tests_skipped_cannot_pass(self):
        result = self.run_integration(
            ["a_test.dart", "b_test.dart"],
            ["-d", "phone", "--shard", "1/2", "--skip", "a_test.dart"],
        )
        self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertIn("SKIP a_test.dart", result.stdout)
        self.assertIn("no runnable integration test files", result.stderr)

    def test_missing_runner_option_value_reports_usage_error(self):
        for option in ["-d", "--ci-ios-simulator", "--skip"]:
            with self.subTest(option=option):
                result = self.run_integration(["a_test.dart"], [option])
                self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
                self.assertIn(option, result.stderr)

    def test_pyramid_rejects_missing_values_instead_of_selecting_a_default(self):
        for arguments, option in [
            (["--level"], "--level"),
            (["--device"], "--device"),
            (["--device=", "--level=bogus"], "--device"),
        ]:
            with self.subTest(arguments=arguments):
                result = subprocess.run(
                    ["bash", str(REPO / "tool/test_pyramid.sh"), *arguments],
                    capture_output=True,
                    text=True,
                    timeout=20,
                )
                self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
                self.assertIn(option, result.stderr)

    def test_ios_shutdown_error_still_checks_whether_the_simulator_can_boot(self):
        result = self.run_integration(
            ["first_test.dart"],
            ["--ci-ios-simulator", "phone"],
            flutter='if [[ ! -f attempted ]]; then touch attempted; exit 1; fi',
            gtimeout='shift 2; exec "$@"',
            xcrun='printf "DEVICE %s\\n" "$2"; [[ "$2" != shutdown ]]',
        )
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("DEVICE bootstatus", result.stdout)
        self.assertIn("PASS (retried) first_test.dart", result.stdout)

    def test_ios_boot_failure_reports_failure_and_keeps_remaining_files_visible(self):
        result = self.run_integration(
            ["a_test.dart", "z_test.dart"],
            ["--ci-ios-simulator", "phone"],
            flutter='[[ "$2" != integration_test/a_test.dart ]]',
            gtimeout='shift 2; exec "$@"',
            xcrun='[[ "$2" != bootstatus ]]',
        )
        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
        self.assertIn("FAIL a_test.dart", result.stdout)
        self.assertIn("PASS z_test.dart", result.stdout)

    def test_failed_attempt_stops_a_child_that_outlives_the_command(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            ready, release, marker = (root / name for name in ("ready", "release", "marker"))
            child = (
                "import sys,time,pathlib\n"
                "ready, release, marker = map(pathlib.Path, sys.argv[1:])\n"
                "ready.touch()\n"
                "deadline = time.monotonic() + 3\n"
                "while not release.exists() and time.monotonic() < deadline: time.sleep(0.01)\n"
                "if release.exists(): marker.touch()\n"
            )
            parent = (
                "import subprocess,sys,time,pathlib\n"
                "subprocess.Popen([sys.executable, '-c', *sys.argv[1:]], "
                "stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)\n"
                "ready = pathlib.Path(sys.argv[2])\n"
                "deadline = time.monotonic() + 2\n"
                "while not ready.exists() and time.monotonic() < deadline: time.sleep(0.01)\n"
                "sys.exit(7 if ready.exists() else 6)\n"
            )
            result = subprocess.run(
                [sys.executable, str(REPO / "tool/ci/run_with_deadline.py"), "5",
                 sys.executable, "-c", parent, child, str(ready), str(release), str(marker)],
                capture_output=True, text=True, timeout=15,
            )
            self.assertEqual(result.returncode, 7, result.stderr)
            release.touch()
            time.sleep(0.25)
            self.assertFalse(marker.exists(), "child continued after a failed attempt")

    def test_ios_debugger_discovery_uses_one_native_retry_for_the_same_file(self):
        connection_error = "Error waiting for a debug connection: The log reader failed unexpectedly"
        key = "INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE="
        def encode(value):
            return base64.b64encode(value.encode()).decode()

        preserved = encode("MORSECQ_SHOT_LOCALES=en,zh")
        for native_status, passed in [(0, 1), (65, 0), (0, 0)]:
            with self.subTest(native_status=native_status, passed=passed):
                result = self.run_integration(
                    ["reference_walk_test.dart"],
                    ["--ci-ios-simulator", "fixture-udid"],
                    flutter='echo "flutter attempt $2"; echo "No tests ran."; '
                            'echo "$CONNECTION_ERROR" >&2; exit 1',
                    gtimeout='shift 2; exec "$@"',
                    dart_defines=[preserved, encode(key + "false")],
                    xcodebuild='echo "native invocation $*"; '
                               'while [[ $# -gt 0 ]]; do '
                               'if [[ "$1" == -xcconfig ]]; then cat "$2"; fi; shift; done; '
                               'exit "$NATIVE_STATUS"',
                    xcrun='if [[ "$1" == xcresulttool ]]; then echo "$SUMMARY"; fi',
                    env={
                        "CONNECTION_ERROR": connection_error,
                        "NATIVE_STATUS": str(native_status),
                        "SUMMARY": json.dumps({"result": "Passed", "passedTests": passed,
                                               "failedTests": 0, "skippedTests": 0}),
                    },
                )
                self.assertEqual(result.stdout.count("flutter attempt "), 1, result.stdout)
                self.assertEqual(result.stdout.count("native invocation "), 1, result.stdout)
                self.assertIn("-destination id=fixture-udid", result.stdout)
                self.assertIn("-only-testing:RunnerTests/MorseCQDartTests", result.stdout)
                self.assertIn(f"DART_DEFINES={preserved},{encode(key + 'true')}", result.stdout)
                self.assertNotIn(encode(key + "false"), result.stdout)
                self.assertEqual(result.returncode, int(native_status != 0 or passed == 0),
                                 result.stdout + result.stderr)

    def test_ios_debugger_evidence_cannot_be_combined_across_files(self):
        result = self.run_integration(
            ["a_test.dart", "b_test.dart"], ["--ci-ios-simulator", "phone"],
            flutter='if [[ "$2" == integration_test/a_test.dart ]]; then echo "No tests ran."; '
                    'else echo "Error waiting for a debug connection: The log reader failed unexpectedly"; '
                    'fi; exit 1',
            gtimeout='shift 2; exec "$@"', xcrun='exit 0',
            xcodebuild='echo "unexpected native fallback"; exit 0',
        )
        self.assertEqual(result.returncode, 1)
        self.assertNotIn("unexpected native fallback", result.stdout)
        for name in ["a_test.dart", "b_test.dart"]:
            self.assertIn(f"FAIL {name}", result.stdout)

    def test_ios_caps_a_warm_test_without_resolving_packages_again(self):
        result = self.run_integration(
            ["a_test.dart", "b_test.dart"], ["--ci-ios-simulator", "phone"],
            flutter=('mkdir -p build/ios/iphonesimulator/Runner.app\n'
                     'touch build/ios/iphonesimulator/Runner.app/Info.plist'),
            gtimeout='echo "bounded $*"; shift 2; exec "$@"',
        )
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        attempts = [x for x in result.stdout.splitlines() if x.startswith("bounded ")]
        self.assertEqual(len(attempts), 2)
        self.assertIn("25m flutter test integration_test/a_test.dart", attempts[0])
        self.assertIn("15m flutter test integration_test/b_test.dart", attempts[1])
        for command in attempts:
            self.assertIn("--no-pub", command)

    def test_ios_restarts_the_selected_simulator_after_a_timeout_or_failed_test(self):
        with tempfile.TemporaryDirectory(prefix="morsecq-ios-timeout-") as temp:
            root = Path(temp)
            scripts = root / "tool/ci"
            scripts.mkdir(parents=True)
            runner = scripts / "run_integration_tests.sh"
            shutil.copy(REPO / "tool/ci/run_integration_tests.sh", runner)
            shutil.copy(REPO / "tool/ci/run_with_deadline.py", scripts)
            suite = root / "apps/morsecq/integration_test"
            suite.mkdir(parents=True)
            (suite / "launch_test.dart").touch()
            programs = {
                "gtimeout": 'echo "bounded $*"\nshift 2\nexec "$@"',
                "xcrun": 'echo "device $*"',
                "flutter": (
                    'if [[ ! -f attempted ]]; then\n'
                    '  touch attempted\n'
                    '  mkdir -p build/ios/iphonesimulator/Runner.app\n'
                    '  touch build/ios/iphonesimulator/Runner.app/Info.plist\n'
                    '  exit "$FIRST_RESULT"\n'
                    'fi\n'
                    'exit "$RETRY_RESULT"'
                ),
            }
            for name, body in programs.items():
                program = root / name
                program.write_text("#!/usr/bin/env bash\n" + body + "\n")
                program.chmod(0o755)

            for first_result, retry_result in [(124, 0), (1, 0), (1, 1), (124, 124)]:
                with self.subTest(first_result=first_result, retry_result=retry_result):
                    (suite.parent / "attempted").unlink(missing_ok=True)
                    shutil.rmtree(suite.parent / "build", ignore_errors=True)
                    result = subprocess.run(
                        ["bash", str(runner), "--ci-ios-simulator", "fixture-udid"],
                        env={
                            **os.environ,
                            "PATH": f"{root}:{os.environ['PATH']}",
                            "FIRST_RESULT": str(first_result),
                            "RETRY_RESULT": str(retry_result),
                        },
                        text=True,
                        capture_output=True,
                    )
                    self.assertEqual(result.returncode, int(retry_result != 0), result.stderr)
                    events = [
                        line for line in result.stdout.splitlines() if line.startswith("bounded ")
                    ]
                    self.assertEqual(len(events), 4, result.stdout)
                    self.assertIn("flutter test integration_test/launch_test.dart -d fixture-udid", events[0])
                    self.assertIn("xcrun simctl shutdown fixture-udid", events[1])
                    self.assertIn("xcrun simctl bootstatus fixture-udid -b", events[2])
                    self.assertIn("25m flutter test", events[0])
                    self.assertIn("25m flutter test", events[3])
                    self.assertIn("--no-pub", events[0])
                    self.assertIn("--no-pub", events[3])
                    self.assertEqual(
                        events[0].split("flutter test", 1)[1],
                        events[3].split("flutter test", 1)[1],
                    )
                    summary = "PASS (retried)" if retry_result == 0 else "FAIL"
                    self.assertIn(f"{summary} launch_test.dart", result.stdout)

    def test_e2e_shards_partition_discovered_files(self):
        with tempfile.TemporaryDirectory(prefix="morsecq-shards-") as temp:
            root = Path(temp)
            scripts = root / "tool/ci"
            scripts.mkdir(parents=True)
            runner = scripts / "run_integration_tests.sh"
            shutil.copy(REPO / "tool/ci/run_integration_tests.sh", runner)
            shutil.copy(REPO / "tool/ci/run_with_deadline.py", scripts)
            suite = root / "apps/morsecq/integration_test"
            suite.mkdir(parents=True)
            files = [f"{letter}_test.dart" for letter in "abcdefg"]
            for name in reversed(files):
                (suite / name).touch()
            (suite / "helper.dart").touch()
            flutter = root / "flutter"
            flutter.write_text('#!/usr/bin/env bash\nprintf "FILE %s\\n" "$2"\n')
            flutter.chmod(0o755)

            for shard in range(1, 4):
                with self.subTest(shard=shard):
                    result = subprocess.run(
                        [
                            "bash", "-c", 'export PATH="$1:$PATH"; shift; exec bash "$@"',
                            "test-shard", str(root), str(runner), "-d", "phone", "--shard",
                            f"{shard}/3",
                        ],
                        capture_output=True,
                        text=True,
                        check=False,
                    )
                    self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                    self.assertEqual(
                        [line for line in result.stdout.splitlines() if line.startswith("FILE ")],
                        [f"FILE integration_test/{name}" for name in files[shard - 1::3]],
                    )

    def test_e2e_discovers_every_file_and_reports_a_persistent_failure(self):
        with tempfile.TemporaryDirectory(prefix="morsecq-pyramid-") as temp:
            root = Path(temp)
            scripts = root / "tool"
            (scripts / "ci").mkdir(parents=True)
            shutil.copy(REPO / "tool/test_pyramid.sh", scripts)
            shutil.copy(REPO / "tool/ci/run_integration_tests.sh", scripts / "ci")
            shutil.copy(REPO / "tool/ci/run_with_deadline.py", scripts / "ci")
            suite = root / "apps/morsecq/integration_test"
            suite.mkdir(parents=True)
            (suite / "a_failure_test.dart").touch()
            (suite / "z_new_test.dart").touch()
            (suite / "helper.dart").touch()

            flutter = root / "flutter"
            flutter.write_text(
                '#!/usr/bin/env bash\n'
                'printf "called <%s> <%s> <%s> <%s>\\n" "$@"\n'
                '[[ "$2" != integration_test/a_failure_test.dart ]]\n',
                encoding="utf-8",
            )
            flutter.chmod(0o755)
            result = subprocess.run(
                [
                    "bash",
                    "-c",
                    'export PATH="$1:$PATH"; bash "$2" --level e2e --device "$3"',
                    "test-pyramid",
                    str(root),
                    str(scripts / "test_pyramid.sh"),
                    "test device",
                ],
                capture_output=True,
                text=True,
                check=False,
            )

        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
        self.assertEqual(
            [line for line in result.stdout.splitlines() if line.startswith("called ")],
            [
                "called <test> <integration_test/a_failure_test.dart> <-d> <test device>",
                "called <test> <integration_test/a_failure_test.dart> <-d> <test device>",
                "called <test> <integration_test/z_new_test.dart> <-d> <test device>",
            ],
        )
        self.assertIn("FAIL a_failure_test.dart", result.stdout)
        self.assertIn("PASS z_new_test.dart", result.stdout)


if __name__ == "__main__":
    unittest.main()
