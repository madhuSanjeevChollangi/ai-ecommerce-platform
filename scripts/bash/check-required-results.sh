#!/usr/bin/env bash
# Stable aggregate gate. Arguments are name=result pairs from the jobs the gate depends on.
# Passes only when every mandatory job is listed exactly as "success": failed, cancelled, skipped
# and missing results all block.
# Usage: check-required-results.sh linux=<result> windows=<result> | --self-test
set -u

gate() {
  local job pair found bad=0
  for job in linux windows; do
    found=""
    for pair in "$@"; do
      [ "${pair%%=*}" = "$job" ] && found="${pair#*=}"
    done
    echo "$job: ${found:-missing}"
    [ "$found" = success ] || bad=1
  done
  return $bad
}

self_test() {
  local bad=0
  expect() { # name wanted-status args...
    local name="$1" want="$2" got; shift 2
    gate "$@" >/dev/null; got=$?
    if [ "$got" = "$want" ]; then echo "PASS self-test: $name"; else echo "FAIL self-test: $name"; bad=$((bad + 1)); fi
  }
  expect "all succeed" 0 linux=success windows=success
  expect "failure blocks" 1 linux=failure windows=success
  expect "cancelled blocks" 1 linux=success windows=cancelled
  expect "skipped blocks" 1 linux=skipped windows=success
  expect "missing job blocks" 1 linux=success
  expect "empty result blocks" 1 linux= windows=success
  expect "no results block" 1
  echo "self-test failures: $bad"
  [ "$bad" -eq 0 ]
}

if [ "${1:-}" = --self-test ]; then self_test; else gate "$@"; fi
