#!/usr/bin/env bash
# Repository validator. Read-only on the repository. Exit 0 = pass, 1 = findings, 2 = cannot run.
# Keep check IDs and behaviour in step with scripts/powershell/Validate-Repository.ps1.
set -u -o pipefail
export LC_ALL=C

SELFTEST=0
ROOT=""
while [ $# -gt 0 ]; do
  case "$1" in
    --self-test) SELFTEST=1 ;;
    --root) [ $# -ge 2 ] || { echo "ERROR --root needs a value"; exit 2; }; ROOT="$2"; shift ;;
    *) echo "ERROR unknown argument: $1"; exit 2 ;;
  esac
  shift
done
[ -n "$ROOT" ] || ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
ROOT="$(cd "$ROOT" && pwd)" || exit 2
for tool in awk grep sha256sum find tar mktemp; do
  command -v "$tool" >/dev/null 2>&1 || { echo "ERROR missing tool: $tool"; exit 2; }
done

LICENSE_HASH=cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30

list_files() { # run inside the root
  if [ -e .git ]; then
    git -c core.quotepath=false ls-files -co --exclude-standard | sort -u | while IFS= read -r f; do [ -f "$f" ] && printf '%s\n' "$f"; done
  else
    find . -type d -name .git -prune -o -type f -print | sed 's|^\./||' | sort
  fi
}

validate() ( # $1 = root; prints findings
  cd "$1" || exit 2
  list="$(list_files)" || { echo "ERROR cannot list files"; exit 2; }
  mapfile -t files <<<"$list"
  has() { grep -qxF -- "$1" <<<"$list"; }
  fail() { echo "FAIL $1 $2"; }

  # C01 required files
  required="README.md AGENTS.md CLAUDE.md CONTRIBUTING.md SECURITY.md LICENSE .gitignore .gitattributes .editorconfig .env.example
.github/CODEOWNERS .github/PULL_REQUEST_TEMPLATE.md .github/ISSUE_TEMPLATE/feature.md .github/ISSUE_TEMPLATE/bug.md
.github/ISSUE_TEMPLATE/technical-task.md .github/workflows/repository-validation.yml docs/baseline/README.md
docs/baseline/baseline-manifest.sha256 docs/architecture/adr/README.md docs/architecture/adr/ADR-TEMPLATE.md docs/requirements/README.md
docs/implementation/mvp-00/D0-23/IMPLEMENTATION.md docs/implementation/mvp-00/D0-23/ACCEPTANCE-CRITERIA.md
docs/implementation/mvp-00/D0-23/EVIDENCE.md docs/security/README.md docs/runbooks/README.md docs/traceability/README.md
docs/traceability/business-decision-register.md docs/traceability/technical-validation-register.md
docs/traceability/architecture-decision-traceability.md docs/changes/README.md learning/README.md
scripts/bash/validate-repository.sh scripts/powershell/Validate-Repository.ps1
.gitleaks.toml scripts/bash/scan-secrets.sh scripts/policy/allowed-paths.txt scripts/policy/expected-adr.txt
pom.xml build/parent/pom.xml build/spring-parent/pom.xml build/README.md mvnw mvnw.cmd .mvn/wrapper/maven-wrapper.properties
scripts/bash/validate-maven-foundation.sh scripts/powershell/Validate-MavenFoundation.ps1
.trivyignore.yaml scripts/bash/install-toolchain.sh scripts/bash/check-required-results.sh scripts/powershell/Test-SupplyChain.ps1 scripts/powershell/Test-PluginPolicy.ps1 docs/implementation/mvp-00/D0-24/IMPLEMENTATION.md docs/implementation/mvp-00/D0-24/ACCEPTANCE-CRITERIA.md docs/implementation/mvp-00/D0-24/EVIDENCE.md docs/ai-context/MAVEN-BUILD-GUIDE.md docs/runbooks/maven-build-troubleshooting.md learning/java/maven-fundamentals.md learning/java/maven-multi-module-builds.md learning/interview-preparation/maven-interview-questions.md"
  for n in INDEX PROJECT-OVERVIEW ARCHITECTURE-CONSTRAINTS TECHNOLOGY-BASELINE SECURITY-BOUNDARIES IMPLEMENTATION-WORKFLOW SERVICE-INDEX TASK-TEMPLATE; do
    required="$required docs/ai-context/$n.md"
  done
  for r in $required; do has "$r" || fail C01 "missing required file: $r"; done

  # C02 public baseline manifest
  manifest=docs/baseline/baseline-manifest.sha256
  if [ -f "$manifest" ]; then
    [ "$(grep -cE '^[0-9a-f]{64}  docs/baseline/D0-[0-9]{2}\.md$' "$manifest")" = 22 ] && [ "$(grep -c '' "$manifest")" = 22 ] || fail C02 "manifest must list exactly 22 documents"
    for i in $(seq -w 1 22); do
      [ "$(grep -c "  docs/baseline/D0-$i\.md\$" "$manifest")" = 1 ] || fail C02 "not listed exactly once: D0-$i"
    done
    sha256sum -c "$manifest" 2>/dev/null | grep -v ': OK$' | sed 's/^/FAIL C02 digest mismatch: /'
  fi
  for f in "${files[@]}"; do
    case "$f" in
      docs/baseline/D0-0[1-9].md|docs/baseline/D0-1[0-9].md|docs/baseline/D0-2[0-2].md|docs/baseline/README.md|"$manifest") ;;
      docs/baseline/*) fail C02 "unapproved file in baseline folder: $f" ;;
    esac
  done

  # C03-C07 ADR register
  adr=()
  for f in "${files[@]}"; do
    if [[ $f =~ ^docs/architecture/adr/ADR-[0-9]{3}-[a-z0-9-]+\.md$ ]]; then adr+=("$f")
    elif [[ $f == docs/architecture/adr/* && $f != */README.md && $f != */ADR-TEMPLATE.md ]]; then fail C03 "unexpected file name: $f"
    fi
  done
  index=docs/architecture/adr/README.md
  policy=scripts/policy/expected-adr.txt
  [ -s "$policy" ] || fail C03 "expected ADR inventory is missing or empty"
  if [ ${#adr[@]} -eq 0 ]; then fail C03 "no ADR files"; else
  awk -v index_file="$index" -v policy_file="$policy" '
    function fail(c, m) { print "FAIL " c " " m }
    function load(doc,   p, l, n) { p = "docs/baseline/" doc ".md"; n = 0
      while ((getline l < p) > 0) { sub(/\r$/, "", l); if (n == 0) sub(/^\357\273\277/, "", l); src[doc, ++n] = l }
      close(p); loaded[doc] = 1 }
    FNR == 1 { match(FILENAME, /ADR-[0-9][0-9][0-9]/); id = substr(FILENAME, RSTART, RLENGTH); pos = 0; quoting = 0
      if (id in file) fail("C03", "duplicate identifier: " id)
      n = split(FILENAME, part, "/"); file[id] = part[n]; status[id] = ""; sup[id] = ""; by[id] = ""
      if (index($0, "# " id ": ") != 1) fail("C03", "heading does not match file name: " FILENAME) }
    { sub(/\r$/, "") }
    quoting { pos++
      if (pos >= 2) { q = $0; ok = (substr(q, 1, 1) == ">"); sub(/^> ?/, "", q)
        if (!ok || q != src[doc, line]) { fail("C07", "quote differs from " doc " line " line ": " FILENAME); quoting = 0 }
        else if (++line > last) quoting = 0 }
      next }
    /^- Status: / { status[id] = substr($0, 11) }
    /^- Supersedes: / { sup[id] = substr($0, 15) }
    /^- Superseded by: / { by[id] = substr($0, 18) }
    /^Verbatim: D0-[0-9][0-9]\.md lines [0-9]+-[0-9]+$/ { doc = substr($2, 1, 5); split($4, r, "-"); line = r[1] + 0; last = r[2] + 0
      if (!(doc in loaded)) load(doc); quoting = 1; pos = 0 }
    function has_ref(list, want,   a, k, n) { n = split(list, a, /, */); for (k = 1; k <= n; k++) if (a[k] == want) return 1; return 0 }
    function refs(id, list, other,   a, k, n, t) { if (list == "none") return
      if (list == "") { fail("C05", id " has an empty supersession field"); return }
      n = split(list, a, /, */)
      for (k = 1; k <= n; k++) { t = a[k]
        if (!(t in file) || t == id || !has_ref(other == "by" ? by[t] : sup[t], id)) fail("C05", id " invalid supersession reference: " t) } }
    END {
      while ((getline l < policy_file) > 0) { sub(/\r$/, "", l); if (l == "") continue
        if (l !~ /^ADR-[0-9][0-9][0-9] (Accepted|Candidate)$/) { fail("C03", "bad line in expected ADR inventory"); continue }
        split(l, e, " "); expect[e[1]] = e[2] }
      for (t in expect) if (!(t in file)) fail("C03", "missing identifier: " t)
      for (t in file) {
        if (!(t in expect)) fail("C03", "identifier not in expected inventory: " t)
        else if (status[t] != expect[t]) fail("C04", t " status \047" status[t] "\047, approved value is \047" expect[t] "\047")
        refs(t, sup[t], "by"); refs(t, by[t], "sup") }
      while ((getline l < index_file) > 0) {
        if (l !~ /^\| \[ADR-[0-9][0-9][0-9]\]\(/) continue
        split(l, col, " [|] "); match(l, /ADR-[0-9][0-9][0-9]/); t = substr(l, RSTART, RLENGTH)
        target = col[1]; sub(/^.*\]\(/, "", target); sub(/\).*$/, "", target)
        if (t in row) fail("C06", "listed twice: " t); row[t] = 1
        if (!(t in file) || file[t] != target || status[t] != col[3]) fail("C06", "index row disagrees with file: " t) }
      for (t in file) if (!(t in row)) fail("C06", "not in index: " t)
    }' "${adr[@]}"
  fi

  # C08 relative links
  md=(); text=(); own=(); private_scope=()
  for f in "${files[@]}"; do
    name="${f##*/}"
    case "$name" in D0-23.md|D0-24.md|Approved_Project_Baseline.md|High_Level_Architecture.md|.env|.gitleaksignore|.trivyignore|settings.local.json|*.pem|*.key|*.pfx|*.p12|*.jks) fail C09 "restricted file: $f" ;; esac
    case "$f" in pom.xml|build/parent/pom.xml|build/spring-parent/pom.xml) ;; # the only authorized POMs (D0-24)
      *) case "$name" in pom.xml|package.json|*.java|*.ts|*.tsx) fail C11 "implementation not yet authorized: $f" ;;
        *) case "$f" in services/*|platform/*|frontend/*) fail C11 "implementation not yet authorized: $f" ;; esac ;; esac ;; esac
    text+=("$f")
    [[ $f =~ ^docs/baseline/D0-[0-9]{2}\.md$ ]] && continue
    case "$name" in *.cmd|*.bat) ;; *) own+=("$f") ;; esac
    [[ $f == .gitignore || $f == scripts/* ]] || private_scope+=("$f")
    [[ $f == *.md ]] && md+=("$f")
  done
  if [ ${#md[@]} -gt 0 ]; then
    while IFS=$'\t' read -r f target; do
      dir="${f%/*}"; [ "$dir" = "$f" ] && dir=.
      [ -e "$dir/$target" ] || fail C08 "broken link in $f: $target"
    done < <(awk '{ s = $0
      while (match(s, /\]\([^) \t\r]+\)/)) { t = substr(s, RSTART + 2, RLENGTH - 3); s = substr(s, RSTART + RLENGTH)
        sub(/#.*/, "", t); if (t != "" && t !~ /^(https?|mailto):/) print FILENAME "\t" t } }' "${md[@]}")
  fi

  # C10 sensitive content
  secret='(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}|sk_(live|test)_[A-Za-z0-9]{8,}|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{30,}|BEGIN [A-Z ]*PRIVATE KEY'
  private='(^|[^A-Za-z])[A-Za-z]:(\\|/[^/])|[Bb]ase[Ll]ine[_-][Pp]rivate|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
  grep -lE -- "$secret" "${text[@]}" /dev/null | sed 's/^/FAIL C10 secret-like pattern: /'
  grep -lE -- "$private" "${private_scope[@]}" /dev/null | sed 's/^/FAIL C10 private path, folder or email: /'

  # C11 handled above; C12 license
  if [ -f LICENSE ] && [ "$(sha256sum LICENSE | cut -c1-64)" != "$LICENSE_HASH" ]; then fail C12 "LICENSE is not the official Apache-2.0 text"; fi

  # C13 line endings
  grep -lU $'\r$' "${own[@]}" /dev/null | sed 's/^/FAIL C13 CRLF line ending: /'
  # The Wrapper script must be executable once it is tracked.
  if [ -e .git ] && git ls-files -s -- mvnw | grep -qv '^100755 '; then fail C13 "mvnw is tracked without the executable bit"; fi

  # C14 workflow safety
  for f in "${files[@]}"; do
    [[ $f == .github/workflows/* ]] || continue
    awk '{ sub(/\r$/, "") } prev == "permissions:" && /^[ \t]+contents: read[ \t]*$/ { found = 1 } { prev = $0 } END { exit !found }' "$f" || fail C14 "top-level read-only permissions missing: $f"
    grep -qE 'pull_request_target|:[[:space:]]*write([^A-Za-z]|$)|write-all|\$\{\{[[:space:]]*secrets' "$f" && fail C14 "privileged trigger, permission or secret: $f"
    grep -E '^[[:space:]]*-?[[:space:]]*uses:' "$f" | grep -qvE '@[0-9a-f]{40}[[:space:]]*(#.*)?$' && fail C14 "action not pinned by commit SHA: $f"
  done

  # C16 approved path policy and case collisions
  paths=scripts/policy/allowed-paths.txt
  if [ -s "$paths" ]; then
    grep -vE -f <(grep -v '^$' "$paths" | tr -d '\r') <<<"$list" | sed 's/^/FAIL C16 path not in approved policy: /'
  else
    fail C16 "path policy is missing or empty"
  fi
  tr 'A-Z' 'a-z' <<<"$list" | sort | uniq -d | sed 's/^/FAIL C16 case-only path collision: /'

  # C17 controlled change references; C18 assistant entry point
  if [ ${#adr[@]} -gt 0 ]; then
    for id in $(grep -h '^- Controlled changes: ' "${adr[@]}" | grep -oE 'CHG-D[0-9]{2}-[0-9]{2}' | sort -u); do
      grep -q -- "$id" docs/changes/README.md 2>/dev/null || fail C17 "$id not in change register"
    done
  fi
  [ ! -f CLAUDE.md ] || grep -qE '^@AGENTS\.md[[:space:]]*$' CLAUDE.md || fail C18 "CLAUDE.md does not import AGENTS.md"

  # C19 security exception file: empty, or only complete single-package entries. Expiry and approval
  # are enforced by scripts/powershell/Test-SupplyChain.ps1 scripts/powershell/Test-PluginPolicy.ps1.
  if [ -f .trivyignore.yaml ]; then
    awk '{ sub(/\r$/, "") } /^[ \t]*(#.*)?$/ { next }
      { n++ }
      n == 1 { first = $0; next }
      /[*?]/ { bad = 1 }
      /^  - id: / { id++; next }
      /^    purls:$/ { p++; next }
      /^      - "pkg:maven\/[^\/"]+\/[^@"]+@[^"]+"$/ { u++; next }
      /^    statement: / { s++; next }
      /^    approved_by: owner$/ { a++; next }
      /^    change: CHG-D[0-9][0-9]-[0-9][0-9]$/ { c++; next }
      /^    approved_on: / { o++; next }
      /^    expired_at: / { e++; next }
      { bad = 1 }
      END { if (n == 1 && first == "vulnerabilities: []") exit 0
        exit !(first == "vulnerabilities:" && !bad && id && p == id && u == id && s == id && a == id && c == id && o == id && e == id) }' .trivyignore.yaml ||
      fail C19 "invalid or over-broad security exception file"
  fi

  # C15 repository boundaries
  find . -mindepth 2 -name .git -print | grep -q . && fail C15 "nested .git found"
  up="${PWD%/*}"
  while [ -n "$up" ]; do
    [ -e "$up/.git" ] && { fail C15 "repository is inside another repository"; break; }
    up="${up%/*}"
  done
  true
)

edit_adr() { # root id old new
  local f
  f=("$1"/docs/architecture/adr/"$2"-*.md)
  grep -qF -- "$3" "${f[0]}" || { echo "ERROR fixture text not found in $2"; return 2; }
  OLD="$3" NEW="$4" awk '{ i = index($0, ENVIRON["OLD"]); if (i) $0 = substr($0, 1, i - 1) ENVIRON["NEW"] substr($0, i + length(ENVIRON["OLD"])); print }' "${f[0]}" >"${f[0]}.new" && mv "${f[0]}.new" "${f[0]}"
}

self_test() {
  local run names bad=0 n=0 name want copy out list
  run="$(mktemp -d "${TMPDIR:-/tmp}/repo-validate.XXXXXXXX")" || return 2
  # shellcheck disable=SC2064
  trap "rm -rf -- '$run'" EXIT
  list="$run/files"
  (cd "$ROOT" && list_files) >"$list" || return 2
  names=("valid copy:" "altered baseline:C02" "missing required:C01" "duplicate ADR:C03" "missing ADR:C03" "promoted candidate:C04"
    "bad supersession:C05" "conflicting source:C07" "broken link:C08" "restricted file:C09" "private path:C10" "synthetic secret:C10"
    "premature module:C11" "unlisted POM:C11" "Java source:C11" "service folder:C11" "CRLF:C13" "CRLF wrapper:C13" "unsafe workflow:C14" "workflow secret:C14" "nested git:C15" "enclosing git:C15"
    "unknown path:C16" "unknown change ref:C17" "no import:C18" "wildcard exception:C19" "exception without expiry:C19")
  for entry in "${names[@]}"; do
    name="${entry%:*}"; want="${entry##*:}"; n=$((n + 1)); copy="$run/case$n/root"
    mkdir -p "$copy" && (cd "$ROOT" && tar -cf - -T "$list") | (cd "$copy" && tar -xf -) || return 2
    case "$name" in
      "altered baseline") echo x >>"$copy/docs/baseline/D0-05.md" ;;
      "missing required") rm -- "$copy/AGENTS.md" ;;
      "duplicate ADR") f=("$copy"/docs/architecture/adr/ADR-001-*.md); cp -- "${f[0]}" "$copy/docs/architecture/adr/ADR-001-copy.md" ;;
      "missing ADR") rm -- "$copy"/docs/architecture/adr/ADR-050-*.md ;;
      "promoted candidate") edit_adr "$copy" ADR-089 '- Status: Candidate' '- Status: Accepted' || return 2 ;;
      "bad supersession") edit_adr "$copy" ADR-010 '- Supersedes: none' '- Supersedes: ADR-999' || return 2 ;;
      "conflicting source") edit_adr "$copy" ADR-001 '> **Context and decision:** Use Java 21' '> **Context and decision:** Use Java 17' || return 2 ;;
      "broken link") echo '[x](docs/none.md)' >>"$copy/README.md" ;;
      "restricted file") echo synthetic >"$copy/D0-24.md" ;;
      "private path") printf 'X:%ssynthetic\n' "\\" >>"$copy/README.md" ;;
      "synthetic secret") printf 'AKIA%s\n' ZZZZZZZZZZZZZZZZ >"$copy/note.txt" ;;
      "premature module") mkdir -p "$copy/services/x" && echo '<project/>' >"$copy/services/x/pom.xml" ;;
      "unlisted POM") mkdir -p "$copy/build/other" && echo '<project/>' >"$copy/build/other/pom.xml" ;;
      "Java source") echo 'class X {}' >"$copy/build/parent/X.java" ;;
      "service folder") mkdir -p "$copy/services/x" && echo '# x' >"$copy/services/x/README.md" ;;
      "CRLF wrapper") printf 'x\r\n' >>"$copy/mvnw" ;;
      "CRLF") printf 'x\r\n' >>"$copy/README.md" ;;
      "workflow secret") echo '# ${{ secrets.EXAMPLE }}' >>"$copy/.github/workflows/repository-validation.yml" ;;
      "unsafe workflow") echo '# pull_request_target' >>"$copy/.github/workflows/repository-validation.yml" ;;
      "wildcard exception") printf 'vulnerabilities:\n  - id: CVE-2000-0001\n    purls:\n      - "pkg:maven/*/*@*"\n' >"$copy/.trivyignore.yaml" ;;
      "exception without expiry") printf 'vulnerabilities:\n  - id: CVE-2000-0001\n' >"$copy/.trivyignore.yaml" ;;
      "nested git") mkdir "$copy/docs/.git" ;;
      "enclosing git") mkdir "$run/case$n/.git" ;;
      "unknown path") echo 'a: 1' >"$copy/unexpected.yaml" ;;
      "unknown change ref") edit_adr "$copy" ADR-010 '- Controlled changes: ' '- Controlled changes: CHG-D99-99 ' || return 2 ;;
      "no import") sed 's/^@AGENTS\.md/AGENTS.md/' "$copy/CLAUDE.md" >"$copy/CLAUDE.tmp" && mv "$copy/CLAUDE.tmp" "$copy/CLAUDE.md" ;;
    esac
    out="$(validate "$copy")"
    if { [ -n "$want" ] && grep -q "^FAIL $want " <<<"$out"; } || { [ -z "$want" ] && [ -z "$out" ]; }; then
      echo "PASS self-test: $name (expect ${want:-no findings})"
    else
      echo "FAIL self-test: $name (expect ${want:-no findings})"; [ -n "$out" ] && head -5 <<<"$out"; bad=$((bad + 1))
    fi
    rm -rf -- "$run/case$n"
  done
  echo "self-test failures: $bad"
  [ "$bad" -eq 0 ]
}

if [ "$SELFTEST" = 1 ]; then self_test; exit $?; fi
out="$(validate "$ROOT")"; status=$?
[ -n "$out" ] && printf '%s\n' "$out"
if [ $status -ne 0 ] || grep -q '^ERROR' <<<"$out"; then echo "ERROR validator could not run"; exit 2; fi
count=$(grep -c '^FAIL' <<<"$out")
echo "checks C01-C19 complete; findings: $count"
[ "$count" -eq 0 ]
