# Repository validator. Read-only on the repository. Exit 0 = pass, 1 = findings, 2 = cannot run.
# Keep check IDs and behaviour in step with scripts/bash/validate-repository.sh. ASCII only.
[CmdletBinding()]
param([string]$Root, [switch]$SelfTest)
$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = Join-Path $PSScriptRoot '../..' }
$Root = (Get-Item -LiteralPath $Root -Force).FullName.TrimEnd('\', '/')
$utf8 = New-Object System.Text.UTF8Encoding($false)
$licenseHash = 'CFC7749B96F63BD31C3C42B5C471BF756814053E847C10F3EB003417BC523D30'

function Get-Candidates([string]$base) {
    if (Test-Path -LiteralPath (Join-Path $base '.git')) {
        $list = git -C $base -c core.quotepath=false ls-files -co --exclude-standard
        if ($LASTEXITCODE -ne 0) { throw 'git ls-files failed' }
        return @($list | Sort-Object -Unique | Where-Object { Test-Path -LiteralPath (Join-Path $base $_) -PathType Leaf })
    }
    return @(Get-ChildItem -LiteralPath $base -Recurse -Force -File |
        ForEach-Object { $_.FullName.Substring($base.Length + 1).Replace('\', '/') } |
        Where-Object { $_ -notmatch '(^|/)\.git/' })
}

function Invoke-Validation([string]$base) {
    $script:findings = New-Object System.Collections.Generic.List[string]
    function Fail([string]$id, [string]$msg) { $script:findings.Add("FAIL $id $msg") }
    function Full([string]$rel) { Join-Path $base $rel }
    function Lines([string]$rel) { [IO.File]::ReadAllLines((Full $rel), $utf8) }
    $files = Get-Candidates $base

    # C01 required files
    $required = @('README.md', 'AGENTS.md', 'CLAUDE.md', 'CONTRIBUTING.md', 'SECURITY.md', 'LICENSE', '.gitignore', '.gitattributes',
        '.editorconfig', '.env.example', '.github/CODEOWNERS', '.github/PULL_REQUEST_TEMPLATE.md', '.github/ISSUE_TEMPLATE/feature.md',
        '.github/ISSUE_TEMPLATE/bug.md', '.github/ISSUE_TEMPLATE/technical-task.md', '.github/workflows/repository-validation.yml',
        'docs/baseline/README.md', 'docs/baseline/baseline-manifest.sha256', 'docs/architecture/adr/README.md', 'docs/architecture/adr/ADR-TEMPLATE.md',
        'docs/requirements/README.md', 'docs/implementation/mvp-00/D0-23/IMPLEMENTATION.md', 'docs/implementation/mvp-00/D0-23/ACCEPTANCE-CRITERIA.md',
        'docs/implementation/mvp-00/D0-23/EVIDENCE.md', 'docs/security/README.md', 'docs/runbooks/README.md', 'docs/traceability/README.md',
        'docs/traceability/business-decision-register.md', 'docs/traceability/technical-validation-register.md',
        'docs/traceability/architecture-decision-traceability.md', 'docs/changes/README.md', 'learning/README.md',
        'scripts/bash/validate-repository.sh', 'scripts/powershell/Validate-Repository.ps1',
        '.gitleaks.toml', 'scripts/bash/scan-secrets.sh', 'scripts/policy/allowed-paths.txt', 'scripts/policy/expected-adr.txt',
        'pom.xml', 'build/parent/pom.xml', 'build/spring-parent/pom.xml', 'build/README.md', 'mvnw', 'mvnw.cmd', '.mvn/wrapper/maven-wrapper.properties',
        'scripts/bash/validate-maven-foundation.sh', 'scripts/powershell/Validate-MavenFoundation.ps1',
        '.trivyignore.yaml', 'scripts/bash/install-toolchain.sh', 'scripts/bash/check-required-results.sh', 'scripts/powershell/Test-SupplyChain.ps1', 'scripts/powershell/Test-PluginPolicy.ps1', 'docs/implementation/mvp-00/D0-24/IMPLEMENTATION.md', 'docs/implementation/mvp-00/D0-24/ACCEPTANCE-CRITERIA.md', 'docs/implementation/mvp-00/D0-24/EVIDENCE.md', 'docs/ai-context/MAVEN-BUILD-GUIDE.md', 'docs/runbooks/maven-build-troubleshooting.md', 'learning/java/maven-fundamentals.md', 'learning/java/maven-multi-module-builds.md', 'learning/interview-preparation/maven-interview-questions.md')
    $required += 'INDEX', 'PROJECT-OVERVIEW', 'ARCHITECTURE-CONSTRAINTS', 'TECHNOLOGY-BASELINE', 'SECURITY-BOUNDARIES', 'IMPLEMENTATION-WORKFLOW', 'SERVICE-INDEX', 'TASK-TEMPLATE' | ForEach-Object { "docs/ai-context/$_.md" }
    foreach ($r in $required) { if ($files -cnotcontains $r) { Fail C01 "missing required file: $r" } }

    # C02 public baseline manifest
    $expected = @(1..22 | ForEach-Object { 'docs/baseline/D0-{0:d2}.md' -f $_ })
    $manifest = 'docs/baseline/baseline-manifest.sha256'
    if (Test-Path -LiteralPath (Full $manifest)) {
        $seen = @{}
        foreach ($l in Lines $manifest) {
            if ($l -notmatch '^([0-9a-f]{64})  (docs/baseline/D0-\d\d\.md)$') { Fail C02 "bad manifest line"; continue }
            $h = $Matches[1]; $p = $Matches[2]
            if ($seen[$p]) { Fail C02 "duplicate manifest entry: $p" }; $seen[$p] = $true
            if (-not (Test-Path -LiteralPath (Full $p))) { Fail C02 "missing baseline file: $p" }
            elseif ((Get-FileHash -LiteralPath (Full $p)).Hash -ne $h) { Fail C02 "digest mismatch: $p" }
        }
        foreach ($p in $expected) { if (-not $seen[$p]) { Fail C02 "not in manifest: $p" } }
        if ($seen.Count -ne 22) { Fail C02 "manifest must list exactly 22 documents" }
    }
    foreach ($f in $files) { if ($f -like 'docs/baseline/*' -and (@($expected) + $manifest + 'docs/baseline/README.md') -cnotcontains $f) { Fail C02 "unapproved file in baseline folder: $f" } }

    # C03-C07 ADR register
    $adr = @($files | Where-Object { $_ -match '^docs/architecture/adr/ADR-\d{3}-[a-z0-9-]+\.md$' })
    foreach ($f in $files) { if ($f -like 'docs/architecture/adr/*' -and $adr -notcontains $f -and $f -notmatch '/(README|ADR-TEMPLATE)\.md$') { Fail C03 "unexpected file name: $f" } }
    $ids = @{}; $cache = @{}
    foreach ($f in $adr) {
        $id = [regex]::Match($f, 'ADR-\d{3}').Value
        if ($ids[$id]) { Fail C03 "duplicate identifier: $id" }
        $text = Lines $f
        $ids[$id] = @{ file = ($f -split '/')[-1]; status = ''; sup = ''; by = '' }
        if ($text[0] -notmatch "^# ${id}: ") { Fail C03 "heading does not match file name: $f" }
        for ($i = 0; $i -lt $text.Count; $i++) {
            $l = $text[$i]
            if ($l -match '^- Status: (.*)$') { $ids[$id].status = $Matches[1] }
            elseif ($l -match '^- Supersedes: (.*)$') { $ids[$id].sup = $Matches[1] }
            elseif ($l -match '^- Superseded by: (.*)$') { $ids[$id].by = $Matches[1] }
            elseif ($l -match '^Verbatim: (D0-\d\d)\.md lines (\d+)-(\d+)$') {
                $doc = $Matches[1]; $a = [int]$Matches[2]; $b = [int]$Matches[3]
                if (-not $cache[$doc]) { $p = "docs/baseline/$doc.md"; if (Test-Path -LiteralPath (Full $p)) { $cache[$doc] = Lines $p } else { $cache[$doc] = @() } }
                $src = $cache[$doc]
                for ($k = 0; $k -le $b - $a; $k++) {
                    $q = $text[$i + 2 + $k]
                    if ($null -eq $q -or $q -notmatch '^>' -or ($q -replace '^> ?', '') -cne $src[$a - 1 + $k]) { Fail C07 "quote differs from $doc line $($a + $k): $f"; break }
                }
            }
        }
    }
    $expect = @{}
    if (Test-Path -LiteralPath (Full 'scripts/policy/expected-adr.txt')) {
        foreach ($l in Lines 'scripts/policy/expected-adr.txt') { if ($l -match '^(ADR-\d{3}) (Accepted|Candidate)$') { $expect[$Matches[1]] = $Matches[2] } elseif ($l) { Fail C03 'bad line in expected ADR inventory' } }
    }
    if (-not $expect.Count) { Fail C03 'expected ADR inventory is missing or empty' }
    foreach ($id in $expect.Keys) { if (-not $ids[$id]) { Fail C03 "missing identifier: $id" } }
    foreach ($id in $ids.Keys) { if (-not $expect[$id]) { Fail C03 "identifier not in expected inventory: $id" } }
    foreach ($id in $ids.Keys) {
        $e = $ids[$id]
        $want = $expect[$id]
        if ($want -and $e.status -cne $want) { Fail C04 "$id status '$($e.status)', approved value is '$want'" }
        foreach ($pair in @(@($e.sup, 'by'), @($e.by, 'sup'))) {
            if ($pair[0] -eq 'none') { continue }
            if (-not $pair[0]) { Fail C05 "$id has an empty supersession field"; continue }
            foreach ($t in ($pair[0] -split ',\s*')) {
                if (-not $ids[$t] -or $t -eq $id -or ($ids[$t][$pair[1]] -split ',\s*') -notcontains $id) { Fail C05 "$id invalid supersession reference: $t" }
            }
        }
    }
    $index = 'docs/architecture/adr/README.md'
    if (Test-Path -LiteralPath (Full $index)) {
        $rows = @{}
        foreach ($l in Lines $index) {
            if ($l -match '^\| \[(ADR-\d{3})\]\(([^)]+)\) \| [^|]* \| (\w+) \|') {
                $id = $Matches[1]
                if ($rows[$id]) { Fail C06 "listed twice: $id" }; $rows[$id] = $true
                if (-not $ids[$id] -or $ids[$id].file -cne $Matches[2] -or $ids[$id].status -cne $Matches[3]) { Fail C06 "index row disagrees with file: $id" }
            }
        }
        foreach ($id in $ids.Keys) { if (-not $rows[$id]) { Fail C06 "not in index: $id" } }
    }

    # C08 relative links; C09 restricted files; C10 sensitive content; C11 scope; C13 line endings
    $secret = '(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}|sk_(live|test)_[A-Za-z0-9]{8,}|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{30,}|BEGIN [A-Z ]*PRIVATE KEY'
    $private = '(^|[^A-Za-z])[A-Za-z]:(\\|/[^/])|[Bb]ase[Ll]ine[_-][Pp]rivate|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
    foreach ($f in $files) {
        $name = ($f -split '/')[-1]
        if (('D0-23.md', 'D0-24.md', 'Approved_Project_Baseline.md', 'High_Level_Architecture.md', '.env', '.gitleaksignore', '.trivyignore', 'settings.local.json') -contains $name -or $name -match '\.(pem|key|pfx|p12|jks)$') { Fail C09 "restricted file: $f" }
        $foundationPom = ('pom.xml', 'build/parent/pom.xml', 'build/spring-parent/pom.xml') -ccontains $f # the only authorized POMs (D0-24)
        if (-not $foundationPom -and ($name -eq 'pom.xml' -or $name -eq 'package.json' -or $name -match '\.(java|ts|tsx)$' -or $f -match '^(services|platform|frontend)/')) { Fail C11 "implementation not yet authorized: $f" }
        $text = [IO.File]::ReadAllText((Full $f), $utf8)
        if ($text -cmatch $secret) { Fail C10 "secret-like pattern: $f" }
        $isBaseline = $f -cmatch '^docs/baseline/D0-\d\d\.md$'
        if (-not $isBaseline) {
            if ($f -ne '.gitignore' -and $f -notlike 'scripts/*' -and $text -cmatch "(?m)$private") { Fail C10 "private path, folder or email: $f" }
            if ($name -notmatch '\.(cmd|bat)$' -and $text.Contains("`r`n")) { Fail C13 "CRLF line ending: $f" }
            if ($f -like '*.md') {
                foreach ($m in [regex]::Matches($text, '\]\(([^)\s]+)\)')) {
                    $target = ($m.Groups[1].Value -split '#')[0]
                    if (-not $target -or $target -match '^(https?|mailto):') { continue }
                    if (-not (Test-Path -LiteralPath (Join-Path (Split-Path (Full $f)) $target))) { Fail C08 "broken link in ${f}: $target" }
                }
            }
        }
    }

    # C13 the Wrapper script must be executable once it is tracked
    if (Test-Path -LiteralPath (Join-Path $base '.git')) {
        $mode = git -C $base ls-files -s -- mvnw
        if ($mode -and "$mode" -notlike '100755 *') { Fail C13 'mvnw is tracked without the executable bit' }
    }

    # C12 license
    if ((Test-Path -LiteralPath (Full 'LICENSE')) -and (Get-FileHash -LiteralPath (Full 'LICENSE')).Hash -ne $licenseHash) { Fail C12 'LICENSE is not the official Apache-2.0 text' }

    # C14 workflow safety
    foreach ($f in $files) {
        if ($f -notlike '.github/workflows/*') { continue }
        $text = [IO.File]::ReadAllText((Full $f), $utf8)
        if ($text -notmatch '(?m)^permissions:\s*\n\s+contents: read\s*$') { Fail C14 "top-level read-only permissions missing: $f" }
        if ($text -match 'pull_request_target|:\s*write\b|write-all|\$\{\{\s*secrets') { Fail C14 "privileged trigger, permission or secret: $f" }
        foreach ($m in [regex]::Matches($text, '(?m)^\s*-?\s*uses:\s*(\S+)')) { if ($m.Groups[1].Value -notmatch '@[0-9a-f]{40}$') { Fail C14 "action not pinned by commit SHA: $f" } }
    }

    # C19 security exception file: empty, or only complete single-package entries. Expiry and approval
    # are enforced by scripts/powershell/Test-SupplyChain.ps1.
    if (Test-Path -LiteralPath (Full '.trivyignore.yaml')) {
        $yaml = @(Lines '.trivyignore.yaml' | Where-Object { $_ -notmatch '^\s*(#.*)?$' })
        $ok = $yaml.Count -eq 1 -and $yaml[0] -ceq 'vulnerabilities: []'
        if (-not $ok -and $yaml.Count -gt 1 -and $yaml[0] -ceq 'vulnerabilities:') {
            $patterns = '^  - id: ', '^    purls:$', '^      - "pkg:maven/[^/"]+/[^@"]+@[^"]+"$', '^    statement: ', '^    approved_by: owner$',
                '^    change: CHG-D\d\d-\d\d$', '^    approved_on: ', '^    expired_at: '
            $counts = @($patterns | ForEach-Object { $x = $_; @($yaml | Where-Object { $_ -cmatch $x }).Count })
            $ok = $counts[0] -gt 0 -and @($counts | Where-Object { $_ -ne $counts[0] }).Count -eq 0 -and
                ($yaml.Count - 1) -eq ($counts[0] * $patterns.Count) -and -not @($yaml | Where-Object { $_ -match '[*?]' }).Count
        }
        if (-not $ok) { Fail C19 'invalid or over-broad security exception file' }
    }

    # C15 repository boundaries
    foreach ($d in Get-ChildItem -LiteralPath $base -Recurse -Force -Filter '.git') { if ($d.FullName -ne (Join-Path $base '.git')) { Fail C15 'nested .git found' } }
    $up = Split-Path $base
    while ($up) { if (Test-Path -LiteralPath (Join-Path $up '.git')) { Fail C15 'repository is inside another repository'; break }; $up = Split-Path $up }

    # C16 approved path policy and case collisions
    $allow = @()
    if (Test-Path -LiteralPath (Full 'scripts/policy/allowed-paths.txt')) { $allow = @(Lines 'scripts/policy/allowed-paths.txt' | Where-Object { $_ }) }
    if (-not $allow.Count) { Fail C16 'path policy is missing or empty' }
    $lower = @{}
    foreach ($f in $files) {
        if (-not @($allow | Where-Object { $f -cmatch $_ }).Count) { Fail C16 "path not in approved policy: $f" }
        if ($lower[$f.ToLowerInvariant()]) { Fail C16 "case-only path collision: $f" }; $lower[$f.ToLowerInvariant()] = $true
    }

    # C17 controlled change references; C18 assistant entry point
    $register = if (Test-Path -LiteralPath (Full 'docs/changes/README.md')) { [IO.File]::ReadAllText((Full 'docs/changes/README.md'), $utf8) } else { '' }
    foreach ($f in $adr) {
        foreach ($l in Lines $f) {
            if ($l -notmatch '^- Controlled changes: ') { continue }
            foreach ($m in [regex]::Matches($l, 'CHG-D\d\d-\d\d')) { if (-not $register.Contains($m.Value)) { Fail C17 "$($m.Value) not in change register: $f" } }
        }
    }
    if ((Test-Path -LiteralPath (Full 'CLAUDE.md')) -and @(Lines 'CLAUDE.md') -cnotcontains '@AGENTS.md') { Fail C18 'CLAUDE.md does not import AGENTS.md' }

    return ,$script:findings.ToArray()
}

function Invoke-SelfTest {
    $run = Join-Path ([IO.Path]::GetTempPath()) ('repo-validate-' + [guid]::NewGuid().ToString('N'))
    $cases = [ordered]@{
        'valid copy'          = @('', { })
        'altered baseline'    = @('C02', { [IO.File]::AppendAllText((Join-Path $args[0] 'docs/baseline/D0-05.md'), "x`n") })
        'missing required'    = @('C01', { Remove-Item -LiteralPath (Join-Path $args[0] 'AGENTS.md') })
        'duplicate ADR'       = @('C03', { $f = Get-ChildItem (Join-Path $args[0] 'docs/architecture/adr') -Filter 'ADR-001-*'; Copy-Item $f.FullName (Join-Path $f.DirectoryName 'ADR-001-copy.md') })
        'missing ADR'         = @('C03', { Remove-Item (Get-ChildItem (Join-Path $args[0] 'docs/architecture/adr') -Filter 'ADR-050-*').FullName })
        'promoted candidate'  = @('C04', { Edit-Adr $args[0] 'ADR-089' '- Status: Candidate' '- Status: Accepted' })
        'bad supersession'    = @('C05', { Edit-Adr $args[0] 'ADR-010' '- Supersedes: none' '- Supersedes: ADR-999' })
        'conflicting source'  = @('C07', { Edit-Adr $args[0] 'ADR-001' '> **Context and decision:** Use Java 21' '> **Context and decision:** Use Java 17' })
        'broken link'         = @('C08', { [IO.File]::AppendAllText((Join-Path $args[0] 'README.md'), "[x](docs/none.md)`n") })
        'restricted file'     = @('C09', { [IO.File]::WriteAllText((Join-Path $args[0] 'D0-24.md'), "synthetic`n") })
        'private path'        = @('C10', { [IO.File]::AppendAllText((Join-Path $args[0] 'README.md'), ('X:' + [char]92 + "synthetic`n")) })
        'synthetic secret'    = @('C10', { [IO.File]::WriteAllText((Join-Path $args[0] 'note.txt'), ('AKIA' + ('Z' * 16) + "`n")) })
        'premature module'    = @('C11', { New-Item -ItemType Directory -Force -Path (Join-Path $args[0] 'services/x') | Out-Null; [IO.File]::WriteAllText((Join-Path $args[0] 'services/x/pom.xml'), "<project/>`n") })
        'unlisted POM'        = @('C11', { New-Item -ItemType Directory -Force -Path (Join-Path $args[0] 'build/other') | Out-Null; [IO.File]::WriteAllText((Join-Path $args[0] 'build/other/pom.xml'), "<project/>`n") })
        'Java source'         = @('C11', { [IO.File]::WriteAllText((Join-Path $args[0] 'build/parent/X.java'), "class X {}`n") })
        'service folder'      = @('C11', { New-Item -ItemType Directory -Force -Path (Join-Path $args[0] 'services/x') | Out-Null; [IO.File]::WriteAllText((Join-Path $args[0] 'services/x/README.md'), "# x`n") })
        'CRLF wrapper'        = @('C13', { [IO.File]::AppendAllText((Join-Path $args[0] 'mvnw'), "x`r`n") })
        'CRLF'                = @('C13', { [IO.File]::AppendAllText((Join-Path $args[0] 'README.md'), "x`r`n") })
        'unsafe workflow'     = @('C14', { [IO.File]::AppendAllText((Join-Path $args[0] '.github/workflows/repository-validation.yml'), "# pull_request_target`n") })
        'workflow secret'     = @('C14', { [IO.File]::AppendAllText((Join-Path $args[0] '.github/workflows/repository-validation.yml'), ('# $' + '{{ secrets.EXAMPLE }}' + "`n")) })
        'nested git'          = @('C15', { New-Item -ItemType Directory -Path (Join-Path $args[0] 'docs/.git') | Out-Null })
        'enclosing git'       = @('C15', { New-Item -ItemType Directory -Path (Join-Path (Split-Path $args[0]) '.git') | Out-Null })
        'unknown path'        = @('C16', { [IO.File]::WriteAllText((Join-Path $args[0] 'unexpected.yaml'), "a: 1`n") })
        'unknown change ref'  = @('C17', { Edit-Adr $args[0] 'ADR-010' '- Controlled changes: ' '- Controlled changes: CHG-D99-99 ' })
        'wildcard exception'  = @('C19', { [IO.File]::WriteAllText((Join-Path $args[0] '.trivyignore.yaml'), "vulnerabilities:`n  - id: CVE-2000-0001`n    purls:`n      - `"pkg:maven/*/*@*`"`n") })
        'exception without expiry' = @('C19', { [IO.File]::WriteAllText((Join-Path $args[0] '.trivyignore.yaml'), "vulnerabilities:`n  - id: CVE-2000-0001`n") })
        'no import'           = @('C18', { $p = Join-Path $args[0] 'CLAUDE.md'; [IO.File]::WriteAllText($p, [IO.File]::ReadAllText($p).Replace('@AGENTS.md', 'AGENTS.md')) })
    }
    function Edit-Adr($base, $id, $old, $new) {
        $f = (Get-ChildItem (Join-Path $base 'docs/architecture/adr') -Filter "$id-*").FullName
        $t = [IO.File]::ReadAllText($f, $utf8)
        if (-not $t.Contains($old)) { throw "fixture text not found in $id" }
        [IO.File]::WriteAllText($f, $t.Replace($old, $new), $utf8)
    }
    $files = Get-Candidates $Root
    $bad = 0; $n = 0
    try {
        foreach ($name in $cases.Keys) {
            $n++
            $copy = Join-Path $run "case$n/root"
            foreach ($f in $files) {
                $dst = Join-Path $copy $f
                [IO.Directory]::CreateDirectory((Split-Path $dst)) | Out-Null
                [IO.File]::Copy((Join-Path $Root $f), $dst)
            }
            & $cases[$name][1] $copy
            $want = $cases[$name][0]
            $got = Invoke-Validation $copy
            $ok = if ($want) { @($got | Where-Object { $_ -like "FAIL $want *" }).Count -gt 0 } else { $got.Count -eq 0 }
            if (-not $ok) { $bad++ }
            '{0} self-test: {1} (expect {2})' -f $(if ($ok) { 'PASS' } else { 'FAIL' }), $name, $(if ($want) { $want } else { 'no findings' })
        }
    } finally {
        if (Test-Path -LiteralPath $run) { Remove-Item -LiteralPath $run -Recurse -Force }
    }
    $script:selfTestFailures = $bad
}

try {
    if ($SelfTest) {
        Invoke-SelfTest
        "self-test failures: $script:selfTestFailures"
        if ($script:selfTestFailures) { exit 1 } else { exit 0 }
    }
    $result = Invoke-Validation $Root
    $result
    "checks C01-C19 complete; findings: $($result.Count)"
    if ($result.Count) { exit 1 } else { exit 0 }
} catch {
    "ERROR validator could not run: $($_.Exception.Message)"
    exit 2
}
