#!/usr/bin/env bash
# Runs every apps/morsecq/integration_test/*_test.dart on one device, one app
# launch per file, and retries a failed file once so a single slow emulator
# frame does not fail the job. A file that fails twice fails the run; the
# summary lists the outcome for each file in the shard. The rotation test
# is mobile-only and is reported as skipped on desktop.
#
#   tool/ci/run_integration_tests.sh (-d <device-id> | --ci-ios-simulator <udid>) [--shard <index>/<count>] [--skip <file>]...
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEVICE=""
CI_IOS_SIMULATOR=0
SHARD_INDEX=1
SHARD_COUNT=1
declare -a SKIP=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    -d|--device|--ci-ios-simulator|--skip)
      [[ -n ${2:-} && $2 != -* ]] || { echo "expected a value after $1" >&2; exit 64; } ;;
  esac
  case "$1" in
    -d|--device) DEVICE="${2:-}"; CI_IOS_SIMULATOR=0; shift 2 ;;
    --ci-ios-simulator) DEVICE="${2:-}"; CI_IOS_SIMULATOR=1; shift 2 ;;
    --shard)
      if [[ ! ${2:-} =~ ^([1-9][0-9]{0,8})/([1-9][0-9]{0,8})$ ]]; then
        echo 'expected --shard <index>/<count> with positive integers' >&2
        exit 64
      fi
      SHARD_INDEX=${BASH_REMATCH[1]}
      SHARD_COUNT=${BASH_REMATCH[2]}
      shift 2 ;;
    --skip) SKIP+=("${2:-}"); shift 2 ;;
    *) echo "unknown flag: $1" >&2; exit 64 ;;
  esac
done
[[ -n "$DEVICE" ]] || { echo 'provide -d <device-id> or --ci-ios-simulator <udid>' >&2; exit 64; }
(( SHARD_INDEX <= SHARD_COUNT )) || { echo 'shard index exceeds shard count' >&2; exit 64; }
ATTEMPT_TIMEOUT="${MORSECQ_E2E_TIMEOUT_SECONDS:-900}"
if (( ! CI_IOS_SIMULATOR )) && [[ ! $ATTEMPT_TIMEOUT =~ ^[1-9][0-9]{0,8}$ ]]; then
  echo 'MORSECQ_E2E_TIMEOUT_SECONDS must be a positive integer' >&2
  exit 64
fi
FLUTTER_SHELL="$BASH"
# Native Windows Python must start this Git Bash, not the WSL shim.
if [[ $OSTYPE == msys* || $OSTYPE == cygwin* ]]; then
  FLUTTER_SHELL="$(cygpath -w "$BASH")"
fi

if (( CI_IOS_SIMULATOR )); then
  ios_attempt_log=$(mktemp "${TMPDIR:-/tmp}/morsecq-ios-attempt.XXXXXXXX")
  trap 'rm -f "$ios_attempt_log"' EXIT
fi

run_file() {
  local test_file=$1 attempt=$2
  if (( CI_IOS_SIMULATOR )); then
    # A built app makes the next file faster, but a restarted simulator still
    # needs time to install the bundle and establish the debug connection.
    if (( attempt == 2 )) &&
        grep -Fxq 'No tests ran.' "$ios_attempt_log" &&
        grep -Fxq 'Error waiting for a debug connection: The log reader failed unexpectedly' "$ios_attempt_log"; then
      echo "Recovering the simulator debugger connection failure with XCTest for $test_file"
      gtimeout --kill-after=30s 25m bash "$SCRIPT_DIR/run_ios_xctest.sh" "$test_file" "$DEVICE"
      return $?
    fi
    local limit=25m
    if (( attempt == 1 )) && compgen -G 'build/ios/iphonesimulator/*.app/Info.plist' >/dev/null; then
      limit=15m
    fi
    gtimeout --kill-after=30s "$limit" flutter test "$test_file" -d "$DEVICE" --reporter expanded --no-pub 2>&1 | tee "$ios_attempt_log"
  else
    # Let Bash resolve Flutter on Windows, where it is a batch file.
    python3 "$SCRIPT_DIR/run_with_deadline.py" "$ATTEMPT_TIMEOUT" \
      "$FLUTTER_SHELL" -c 'exec flutter "$@"' _ test "$test_file" -d "$DEVICE"
  fi
}

cd "$SCRIPT_DIR/../../apps/morsecq"
if [[ ${#SKIP[@]} -gt 0 ]]; then
  for name in "${SKIP[@]}"; do
    if [[ $name != *_test.dart || $name == */* || $name == .* || ! -f integration_test/$name ]]; then
      echo "unknown integration test for --skip: $name" >&2
      exit 64
    fi
  done
fi
declare -a RESULTS=()
FAILED=0
POSITION=0
ATTEMPTED=0
shopt -s nullglob
for f in integration_test/*_test.dart; do
  [[ -f "$f" ]] || continue
  POSITION=$((POSITION + 1))
  (( (POSITION - 1) % SHARD_COUNT == SHARD_INDEX - 1 )) || continue
  name="${f##*/}"
  case "$DEVICE:$name" in
    linux:rotation_test.dart|macos:rotation_test.dart|windows:rotation_test.dart)
      RESULTS+=("SKIP $name (mobile only)"); continue ;;
  esac
  if [[ ${#SKIP[@]} -gt 0 ]] && printf '%s\n' "${SKIP[@]}" | grep -Fqx -- "$name"; then
    RESULTS+=("SKIP $name"); continue
  fi
  ATTEMPTED=$((ATTEMPTED + 1))
  outcome=FAIL
  for attempt in 1 2; do
    echo "::group::$name on $DEVICE (attempt $attempt)"
    if run_file "$f" "$attempt"; then
      echo "::endgroup::"
      if [[ $attempt -eq 1 ]]; then
        outcome=PASS
      else
        outcome="PASS (retried)"
        echo "::warning::$name passed on $DEVICE only after a retry"
      fi
      break
    else
      status=$?
    fi
    if (( status == 130 || status == 143 )); then
      echo "::endgroup::"
      exit "$status"
    fi
    if (( CI_IOS_SIMULATOR && attempt == 1 )); then
      # A disconnected test process can also return exit 1 before the timeout.
      echo "::warning::$name exited with status $status on $DEVICE; restarting this simulator before retry"
      if ! gtimeout --kill-after=10s 2m xcrun simctl shutdown "$DEVICE"; then
        echo "::warning::Could not shut down $DEVICE; checking whether it can boot"
      fi
      if ! gtimeout --kill-after=10s 5m xcrun simctl bootstatus "$DEVICE" -b; then
        echo "::error::Could not boot $DEVICE; cannot retry $name"
        echo "::endgroup::"
        break
      fi
    fi
    echo "::endgroup::"
  done
  RESULTS+=("$outcome $name")
  [[ $outcome == FAIL ]] && FAILED=1
done
if [[ ${#RESULTS[@]} -gt 0 ]]; then
  printf '%s\n' "${RESULTS[@]}"
fi
(( ATTEMPTED > 0 )) || { echo 'no runnable integration test files for this shard' >&2; exit 64; }
exit "$FAILED"
