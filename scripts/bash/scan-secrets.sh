#!/usr/bin/env bash
# Secret scan with the pinned Gitleaks release. Exit 0 clean, 1 findings, 2 could not run.
# Set GITLEAKS to the verified binary if it is not on PATH. Output is always redacted.
# Modes: --worktree (default) --staged --history --self-test --coverage
set -u -o pipefail
VERSION=8.30.1
mode="${1:---worktree}"
die() { echo "ERROR secret scan could not run: $1"; exit 2; }
case "$mode" in --worktree|--staged|--history|--self-test|--coverage) ;; *) die "unknown mode" ;; esac

ROOT="$(cd "$(dirname "$0")/../.." && pwd)" || die "root"
GL="${GITLEAKS:-gitleaks}"
command -v "$GL" >/dev/null 2>&1 || die "gitleaks $VERSION not found"
[ "$("$GL" version 2>/dev/null)" = "$VERSION" ] || die "gitleaks version is not $VERSION"
[ -f "$ROOT/.gitleaks.toml" ] || die ".gitleaks.toml missing"
[ ! -e "$ROOT/.gitleaksignore" ] || die ".gitleaksignore is not permitted"
tmp="$(mktemp -d "${TMPDIR:-/tmp}/secret-scan.XXXXXXXX")" || die "temporary directory"
trap 'cd /; rm -rf -- "$tmp"' EXIT
mkdir "$tmp/tree" "$tmp/cwd"

scan() { # gitleaks sub-command and target; returns 0 clean, 1 findings
  (cd "$tmp/cwd" && "$GL" "$@" --config "$ROOT/.gitleaks.toml" --redact=100 --no-banner --no-color \
    --ignore-gitleaks-allow --gitleaks-ignore-path "$tmp/cwd" --exit-code 10 \
    --report-format json --report-path "$tmp/report.json") >"$tmp/log" 2>&1
  local rc=$?
  grep -E 'scanned|leaks found|no leaks|ERR|WRN' "$tmp/log" | sed 's/^[0-9:APM]* //'
  case $rc in
    0) ! grep -qE '(^| )ERR ' "$tmp/log" || die "scanner reported errors"; return 0 ;;
    10) return 1 ;;
    *) die "scanner exit $rc" ;;
  esac
}

report() { # redacted rule, file and line only
  grep -E '"(RuleID|File|StartLine)":' "$tmp/report.json" | tr -d '\r' | sed 's|"File": ".*/tree/|"File": "|; s/^ */  /'
}

candidates() { # copy tracked and unignored files, byte for byte
  (cd "$ROOT" && git -c core.quotepath=false ls-files -co --exclude-standard | sort -u |
    while IFS= read -r f; do [ -f "$f" ] && printf '%s\n' "$f"; done) >"$tmp/list" || die "cannot list files"
  [ -s "$tmp/list" ] || die "no candidate files"
  (cd "$ROOT" && tar -cf - -T "$tmp/list") | (cd "$tmp/tree" && tar -xf -) || die "copy failed"
  [ "$(find "$tmp/tree" -type f | wc -l)" -eq "$(wc -l <"$tmp/list")" ] || die "copy is incomplete"
  echo "scope: $(wc -l <"$tmp/list") files, $(find "$tmp/tree" -type f -exec cat {} + | wc -c) bytes"
}

copy_config() { [ ! -f "$tmp/tree/.gitleaks.toml" ] || cp "$tmp/tree/.gitleaks.toml" "$tmp/tree/scanner-config-copy.txt"; }

synthetic() { printf 'token = "ghp_%s"\n' "$(LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 36)"; }

# The generic rule skips values containing a stop word, so build them from characters that cannot spell one.
generic() { LC_ALL=C tr -dc 'QXZJVKWqxzjvkw0-9' </dev/urandom | head -c 32; }

case "$mode" in
  --worktree)
    candidates
    copy_config
    scan dir "$tmp/tree" || { report; exit 1; }
    ;;
  --staged)
    cd "$ROOT" || die "root"
    git ls-files -s >"$tmp/index" || die "cannot read index"
    [ -s "$tmp/index" ] || die "nothing is staged"
    git -c core.autocrlf=false checkout-index -a --prefix="$tmp/tree/" || die "cannot export index"
    cut -f2- "$tmp/index" >"$tmp/list"
    (cd "$tmp/tree" && git hash-object --no-filters --stdin-paths <"$tmp/list") >"$tmp/got" || die "cannot hash export"
    cmp -s <(awk '{print $2}' "$tmp/index") "$tmp/got" || die "export differs from index blobs"
    echo "scope: $(wc -l <"$tmp/list") staged blobs, byte-identical to the index"
    result=0
    copy_config
    scan dir "$tmp/tree" || { report; result=1; }
    scan git "$ROOT" --staged || { report; result=1; }
    exit $result
    ;;
  --history)
    cd "$ROOT" || die "root"
    git rev-parse -q --verify HEAD >/dev/null || die "no history to scan"
    [ "$(git rev-parse --is-shallow-repository)" = false ] || die "history is shallow"
    echo "scope: $(git rev-list --all --count) commits"
    scan git "$ROOT" --log-opts=--all || { report; exit 1; }
    ;;
  --self-test)
    bad=0
    mkdir "$tmp/clean" "$tmp/dirty"
    echo 'nothing sensitive here' >"$tmp/clean/a.txt"
    synthetic >"$tmp/dirty/a.txt"
    if scan dir "$tmp/clean" >/dev/null; then echo "PASS self-test: clean fixture"; else echo "FAIL self-test: clean fixture"; bad=1; fi
    if scan dir "$tmp/dirty" >/dev/null; then echo "FAIL self-test: synthetic secret not detected"; bad=1
    else echo "PASS self-test: synthetic secret detected"; grep -q 'ghp_[A-Za-z0-9]' "$tmp/report.json" "$tmp/log" && { echo "FAIL self-test: value not redacted"; bad=1; } || echo "PASS self-test: value redacted"; fi
    mkdir -p "$tmp/allow/docs/baseline"
    printf 'api_key = "%s"\n' "$(generic)" >"$tmp/allow/docs/baseline/D0-16.md"
    if scan dir "$tmp/allow" >/dev/null; then echo "FAIL self-test: allowlist hides a new secret"; bad=1; else echo "PASS self-test: allowlisted file still detects a new secret"; fi
    for n in 464 559 697; do # a secret sharing a line with an excepted value must still be reported
      mkdir -p "$tmp/line$n/docs/baseline"
      printf '%s api_key = "%s"\n' "$(sed -n "${n}p" "$ROOT/docs/baseline/D0-16.md")" "$(generic)" >"$tmp/line$n/docs/baseline/D0-16.md"
      if scan dir "$tmp/line$n" >/dev/null; then echo "FAIL self-test: exception hides a secret on line $n"; bad=1; else echo "PASS self-test: secret on excepted line $n detected"; fi
    done
    GITLEAKS="$tmp/missing-scanner" bash "$0" --worktree >/dev/null 2>&1; rc=$?
    if [ $rc -eq 2 ]; then echo "PASS self-test: missing scanner fails (exit 2)"; else echo "FAIL self-test: missing scanner exit $rc"; bad=1; fi
    exit $bad
    ;;
  --coverage) # prove no candidate is silently skipped: every file gets a synthetic secret
    candidates
    line="$(synthetic)"
    while IFS= read -r f; do printf '\n%s\n' "$line" >>"$tmp/tree/$f"; done <"$tmp/list"
    copy_config
    scan dir "$tmp/tree" && die "synthetic secrets were not detected"
    grep '"File":' "$tmp/report.json" | sed 's/\\\\/\//g; s/^.*"File": "//; s/",\?\r\?$//; s|^.*/tree/||; s|^scanner-config-copy\.txt$|.gitleaks.toml|' | sort -u >"$tmp/hit"
    missed="$(comm -23 <(sort "$tmp/list") "$tmp/hit")"
    echo "covered: $(wc -l <"$tmp/hit") of $(wc -l <"$tmp/list") files"
    [ -z "$missed" ] || { echo "not covered:"; echo "$missed"; exit 1; }
    exit 0
    ;;
esac
echo "no findings"
