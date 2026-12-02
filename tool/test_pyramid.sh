#!/usr/bin/env bash
# The test pyramid, bottom up, in one command.
#
#   tool/test_pyramid.sh [--level gates|unit|widget|e2e|automation|all] [--device <id>] [--help]
#
#   gates   analyzer (zero issues), complexity, import guard, shared package
#           pins, UI literal guard
#   unit    packages/*, Dart gate tools and Python automation regressions
#   automation  Python runner and screenshot import regressions only
#   widget  apps/morsecq/test — hermetic widget tests (local learning, no host)
#   e2e     every apps/morsecq/integration_test/*_test.dart on a real device
#           or desktop window, using the same runner as CI
#   all     gates, unit, widget and E2E (default)
#
# E2E uses --device or the host desktop. E2E and POSIX automation need Python 3.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LEVEL="all"
DEVICE=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --level|--device)
      [[ -n ${2:-} && $2 != -* ]] || { echo "expected a value after $1" >&2; exit 64; } ;;
    --device=)
      echo 'expected a value after --device=' >&2; exit 64 ;;
  esac
  case "$1" in
    --level) LEVEL="${2:-}"; shift 2 ;;
    --level=*) LEVEL="${1#*=}"; shift ;;
    --device) DEVICE="${2:-}"; shift 2 ;;
    --device=*) DEVICE="${1#*=}"; shift ;;
    --help|-h) sed -n '2,15p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown flag: $1" >&2; exit 64 ;;
  esac
done
case "$LEVEL" in gates|unit|widget|e2e|automation|all) ;; *) echo "bad --level $LEVEL" >&2; exit 64 ;; esac

GREEN='\033[0;32m'; RED='\033[0;31m'; CYAN='\033[0;36m'; NC='\033[0m'
step() { echo -e "${CYAN}==>${NC} $*"; }
cd "$REPO_ROOT"

declare -a RESULTS=()
FAILED=0
run_step() {  # <label> <command...>
  local label="$1"; shift
  local start=$SECONDS rc=0
  step "$label"
  "$@" || rc=$?
  local secs=$((SECONDS - start))
  if [[ $rc -eq 0 ]]; then RESULTS+=("$(printf '%-34s %s %4ss' "$label" "PASS" "$secs")")
  else RESULTS+=("$(printf '%-34s %s %4ss' "$label" "FAIL" "$secs")"); FAILED=1; fi
}

level_gates() {
  for dir in packages/* apps/*; do
    [[ -f "$dir/pubspec.yaml" ]] || continue
    run_step "analyze $dir" flutter analyze "$dir"
  done
  run_step "analyze tool" dart analyze --fatal-infos tool
  run_step "complexity gate" dart run tool/check_complexity.dart
  run_step "import guard" dart run tool/import_guard.dart
  run_step "shared package pins" dart run tool/shared_sync.dart --check
  run_step "UI literal guard" dart run tool/ui_literal_guard.dart
}

level_automation() {
  run_step "E2E runner regressions" env PYTHONDONTWRITEBYTECODE=1 python3 tool/ci/test_pyramid_test.py
  run_step "screenshot import regressions" env PYTHONDONTWRITEBYTECODE=1 python3 tool/screenshots/capture_import_test.py
}

level_unit() {
  for dir in packages/*; do
    [[ -f "$dir/pubspec.yaml" && -d "$dir/test" ]] || continue
    run_step "unit $dir" bash -c "cd '$dir' && flutter test --exclude-tags=needs-native"
  done
  run_step "unit tool" dart test tool/test
  if [[ "$(host_device)" == windows ]]; then
    RESULTS+=("$(printf '%-34s %s' 'Python automation regressions' 'SKIP (requires macOS or Linux)')")
  else
    level_automation
  fi
}

level_widget() {
  run_step "widget apps/morsecq" bash -c "cd apps/morsecq && flutter test --exclude-tags=needs-native"
}

host_device() {
  case "$(uname -s)" in
    Darwin) echo macos ;; Linux) echo linux ;; MINGW*|MSYS*|CYGWIN*) echo windows ;;
    *) echo "" ;;
  esac
}

level_e2e() {
  local device="$DEVICE"
  [[ -z "$device" ]] && device="$(host_device)"
  [[ -z "$device" ]] && { echo "e2e: no device (use --device)" >&2; return 1; }
  run_step "e2e [$device]" bash tool/ci/run_integration_tests.sh -d "$device"
}

case "$LEVEL" in
  gates) level_gates ;;
  unit) level_unit ;;
  widget) level_widget ;;
  e2e) level_e2e ;;
  automation)
    [[ "$(host_device)" != windows ]] || { echo 'automation requires macOS or Linux' >&2; exit 64; }
    level_automation ;;
  all) level_gates; level_unit; level_widget; level_e2e ;;
esac

echo ""
echo "──────── test pyramid ($LEVEL) ────────"
printf '%s\n' "${RESULTS[@]}"
if [[ $FAILED -ne 0 ]]; then echo -e "${RED}FAILED${NC}"; exit 1; fi
echo -e "${GREEN}ALL PASSED${NC}"
