#!/usr/bin/env bash
# Run one integration file through the native XCTest bridge. The iOS workflow
# prepares Flutter configuration and CocoaPods once before invoking this runner.
set -euo pipefail
test_file=${1:?expected one integration test file}
device=${2:?expected simulator UDID}
mkdir -p build
scratch=$(mktemp -d "$PWD/build/ios-xctest.XXXXXXXX")
trap 'rm -rf "$scratch"' EXIT

# Keep each Dart suite in a separate app launch. An explicit target overrides
# the app entry point without editing the workspace configuration.
python3 - "$scratch/main.dart" "$test_file" <<'PY'
import base64
import sys
from pathlib import Path

entry, suite = map(Path, sys.argv[1:])
support = Path("integration_test/support/ios_xctest.dart")
entry.write_text(
    f"import '{suite.resolve().as_uri()}' as suite;\n"
    f"import '{support.resolve().as_uri()}';\n"
    "void main() => runIosXCTest(suite.main);\n"
)

# A previous flutter test may have disabled native test reporting.
# Preserve the other compiler defines, including screenshot settings.
settings = Path("ios/Flutter/Generated.xcconfig").read_text().splitlines()
encoded = next((v.removeprefix("DART_DEFINES=") for v in settings if v.startswith("DART_DEFINES=")), "")
key = b"INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE="
defines = [v for v in encoded.split(",") if v and not base64.b64decode(v, validate=True).startswith(key)]
defines.append(base64.b64encode(key + b"true").decode("ascii"))
(entry.parent / "Recovery.xcconfig").write_text("DART_DEFINES=" + ",".join(defines) + "\n")
PY

xcodebuild test -workspace ios/Runner.xcworkspace -scheme Runner \
  -configuration Debug -sdk iphonesimulator -destination "id=$device" \
  -parallel-testing-enabled NO -derivedDataPath "$PWD/build/ios-xctest-derived" \
  -xcconfig "$scratch/Recovery.xcconfig" -only-testing:RunnerTests/MorseCQDartTests \
  -resultBundlePath "$scratch/result.xcresult" \
  DISABLE_PORT_PUBLICATION=YES "FLUTTER_TARGET=$scratch/main.dart" \
  "GCC_PREPROCESSOR_DEFINITIONS=\$(inherited) MORSECQ_DART_XCTEST=1"

# xcodebuild can exit successfully when it discovers no tests.
xcrun xcresulttool get test-results summary --path "$scratch/result.xcresult" |
  python3 -c '
import json, sys
summary = json.load(sys.stdin)
if (summary["result"] != "Passed" or summary["passedTests"] <= 0
        or summary["failedTests"] or summary["skippedTests"]):
    sys.exit(f"Incomplete XCTest result: {summary}")
print("XCTest passed", summary["passedTests"], "Dart cases")
'
