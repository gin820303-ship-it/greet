#!/usr/bin/env bash
# test_greet.sh — basic tests for greet.sh
set -euo pipefail

# Resolve paths relative to this test file so it runs from any directory.
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
greet="${here}/../greet.sh"

failures=0

assert_eq() {
  local desc="$1" expected="$2" actual="$3"
  if [ "$expected" = "$actual" ]; then
    echo "ok   - ${desc}"
  else
    echo "FAIL - ${desc}"
    echo "       expected: ${expected}"
    echo "       actual:   ${actual}"
    failures=$((failures + 1))
  fi
}

assert_eq "no argument greets world" "Hello, world!" "$(bash "$greet")"
assert_eq "argument is used as name" "Hello, Claude!" "$(bash "$greet" Claude)"

if [ "$failures" -eq 0 ]; then
  echo "All tests passed."
else
  echo "${failures} test(s) failed."
  exit 1
fi
