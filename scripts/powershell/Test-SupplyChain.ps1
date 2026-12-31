<#
Supply-chain gate (D0-24): SBOM validation, Trivy scan of the application dependencies and an OSV scan of
everything else the build downloads (plugins and their dependencies). Fails closed.
Exit 0 = pass, 1 = blocking findings or failed self-test, 2 = could not run.

  -Trivy <path>      verified Trivy 0.77.0 binary (scripts/bash/install-toolchain.sh trivy <dir>)
  -SelfTest          exception-policy and scanner tests with synthetic fixtures only
  -EvidenceDir <dir> where reports are written

Sends only public Maven coordinates to api.osv.dev. Runs on Windows PowerShell 5.1 and PowerShell 7.
#>
param(
    [Parameter(Mandatory = $true)][string]$Trivy,
    [string]$EvidenceDir,
    [switch]$SelfTest
)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$Root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$IgnoreFile = Join-Path $Root '.trivyignore.yaml'
$Register = Join-Path $Root 'docs/changes/README.md'
$Blocking = @('CRITICAL', 'HIGH', 'UNKNOWN')
$OnWindows = [IO.Path]::DirectorySeparatorChar -eq '\'
$Work = Join-Path ([IO.Path]::GetTempPath()) ('supply-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))

function Stop-Gate($message) { Write-Host "ERROR $message"; exit 2 }
function Write-Text($path, $text) { [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding $false)) }

# ---------------------------------------------------------------- exception policy
# The file format is deliberately strict: anything not listed here is rejected.
function Read-Exceptions([string]$path, [datetime]$today) {
    $lines = @(Get-Content -LiteralPath $path | Where-Object { $_ -notmatch '^\s*(#.*)?$' })
    if (-not $lines.Count) { throw 'no vulnerabilities key' }
    if ($lines.Count -eq 1 -and $lines[0] -ceq 'vulnerabilities: []') { return }
    if ($lines[0] -cne 'vulnerabilities:') { throw "unexpected line: $($lines[0])" }
    $entries = @(); $entry = $null
    for ($i = 1; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line -cmatch '^  - id: (CVE-\d{4}-\d{4,}|GHSA(-[23456789cfghjmpqrvwx]{4}){3})$') {
            $entry = @{ id = $Matches[1] }; $entries += $entry
        } elseif ($entry -and $line -ceq '    purls:' -and ($i + 1) -lt $lines.Count -and $lines[$i + 1] -cmatch '^      - "(pkg:maven/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+@[A-Za-z0-9_.+-]+)"$') {
            if ($entry.ContainsKey('purl')) { throw "$($entry.id): purls listed twice" }
            $entry.purl = $Matches[1]; $i++
        } elseif ($entry -and $line -cmatch '^    (statement|approved_by|change|approved_on|expired_at): (\S.*)$') {
            if ($entry.ContainsKey($Matches[1])) { throw "$($entry.id): $($Matches[1]) listed twice" }
            $entry[$Matches[1]] = $Matches[2].Trim()
        } else { throw "unexpected line: $line" }
    }
    if (-not $entries.Count) { throw 'no entries' }
    $register = if (Test-Path -LiteralPath $Register) { Get-Content -LiteralPath $Register -Raw } else { '' }
    $seen = @{}
    foreach ($e in $entries) {
        foreach ($key in 'purl', 'statement', 'approved_by', 'change', 'approved_on', 'expired_at') {
            if (-not $e.ContainsKey($key)) { throw "$($e.id): $key is required" }
        }
        if ($e.approved_by -cne 'owner') { throw "$($e.id): not approved by the owner" }
        if ($e.change -cnotmatch '^CHG-D\d{2}-\d{2}$' -or -not $register.Contains($e.change)) { throw "$($e.id): change $($e.change) is not in the register" }
        $culture = [Globalization.CultureInfo]::InvariantCulture
        $on = [datetime]::ParseExact($e.approved_on, 'yyyy-MM-dd', $culture)
        $until = [datetime]::ParseExact($e.expired_at, 'yyyy-MM-dd', $culture)
        if ($on -gt $today) { throw "$($e.id): approval date is in the future" }
        if ($until -le $today) { throw "$($e.id): exception has expired" }
        if (($until - $on).TotalDays -gt 30) { throw "$($e.id): validity exceeds 30 days" }
        $k = "$($e.id) $($e.purl)"
        if ($seen.ContainsKey($k)) { throw "duplicate entry: $k" }
        $seen[$k] = $true
    }
    $entries
}

# ---------------------------------------------------------------- SBOM
function Get-SbomErrors([string]$path, [string[]]$required) {
    try { $raw = Get-Content -LiteralPath $path -Raw; $bom = $raw | ConvertFrom-Json } catch { return 'not readable JSON' }
    if ($bom.bomFormat -ne 'CycloneDX') { return 'not a CycloneDX document' }
    if ($bom.specVersion -ne '1.6') { "specVersion is $($bom.specVersion)" }
    $components = @($bom.components | Where-Object { $_ })
    if (-not $components.Count) { return 'no components' }
    if (@($components | Where-Object { -not $_.purl -or -not $_.version -or $_.purl -notlike 'pkg:maven/*' }).Count) { 'component without Maven purl or version' }
    if (@($bom.dependencies | Where-Object { $_ }).Count -lt $components.Count) { 'dependency relationships are incomplete' }
    foreach ($r in $required) { if (-not @($components | Where-Object { $_.purl -like "pkg:maven/$r*" }).Count) { "expected component missing: $r" } }
    foreach ($p in @([Environment]::GetFolderPath('UserProfile'), $Work)) {
        if ($p -and ($raw.Contains($p) -or $raw.Contains($p.Replace('\', '\\')))) { 'local path in SBOM' }
    }
}

function New-ControlBom([string]$path, [string[]]$coordinates) {
    $components = foreach ($c in $coordinates) {
        $g, $a, $v = $c.Split(':')
        "{`"type`":`"library`",`"bom-ref`":`"pkg:maven/$g/$a@$v`",`"group`":`"$g`",`"name`":`"$a`",`"version`":`"$v`",`"purl`":`"pkg:maven/$g/$a@$v`"}"
    }
    Write-Text $path "{`"bomFormat`":`"CycloneDX`",`"specVersion`":`"1.6`",`"version`":1,`"components`":[$($components -join ',')]}"
}

# ---------------------------------------------------------------- Trivy
# Fails for a missing, malformed, future-dated or stale database. Maximum age: 48 hours (CHG-D24-29).
function Read-DatabaseMetadata([string]$path, [datetime]$now) {
    if (-not (Test-Path -LiteralPath $path)) { throw 'metadata is missing' }
    $meta = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
    if ($meta.Version -ne 2) { throw "schema version '$($meta.Version)' is not supported" }
    if (-not $meta.UpdatedAt) { throw 'no update timestamp' }
    $updated = ([datetime]$meta.UpdatedAt).ToUniversalTime()
    if ($updated -gt $now.AddMinutes(5)) { throw "update timestamp is in the future: $($updated.ToString('o'))" }
    if (($now - $updated).TotalHours -gt 48) { throw "older than 48 hours: $($updated.ToString('o'))" }
    New-Object psobject -Property @{ Updated = $updated; UpdatedAt = $updated.ToString('o'); Version = $meta.Version }
}

function Initialize-Trivy {
    $script:Cache = Join-Path $Work 'trivy-cache'
    $ErrorActionPreference = 'Continue'
    & $Trivy image --download-db-only --cache-dir $Cache --no-progress --quiet
    if ($LASTEXITCODE -ne 0) { Stop-Gate 'vulnerability database download failed' }
    try { $script:Database = Read-DatabaseMetadata (Join-Path $Cache 'db/metadata.json') ([datetime]::UtcNow) }
    catch { Stop-Gate "vulnerability database is unusable: $($_.Exception.Message)" }
    $updated = $Database.Updated
    Write-Host "Trivy database updated $($updated.ToString('o'))"
}

# Returns exit code, findings and the number of packages Trivy actually read.
function Invoke-Trivy([string]$bom, [string]$ignore, [string]$report) {
    $ErrorActionPreference = 'Continue'
    if (Test-Path -LiteralPath $report) { Remove-Item -LiteralPath $report }
    $arguments = @('sbom', '--scanners', 'vuln', '--severity', 'HIGH,CRITICAL', '--exit-code', '10', '--list-all-pkgs', '--format', 'json',
        '--output', $report, '--cache-dir', $Cache, '--skip-db-update', '--offline-scan', '--quiet')
    if ($ignore) { $arguments += @('--ignorefile', $ignore) }
    & $Trivy @arguments $bom | Out-Null
    $code = $LASTEXITCODE
    $findings = @(); $packages = 0
    if (($code -eq 0 -or $code -eq 10) -and (Test-Path -LiteralPath $report)) {
        foreach ($r in @((Get-Content -LiteralPath $report -Raw | ConvertFrom-Json).Results | Where-Object { $_ })) {
            $packages += @($r.Packages | Where-Object { $_ }).Count
            $findings += @($r.Vulnerabilities | Where-Object { $_ })
        }
    }
    New-Object psobject -Property @{ Code = $code; Findings = $findings; Packages = $packages }
}

# ---------------------------------------------------------------- OSV
function Invoke-Osv([string]$uri, [string]$body) {
    for ($try = 1; ; $try++) {
        try {
            if ($body) { return Invoke-RestMethod -Method Post -Uri $uri -Body $body -ContentType 'application/json' -TimeoutSec 60 }
            return Invoke-RestMethod -Uri $uri -TimeoutSec 60
        } catch {
            if ($try -ge 4) { Stop-Gate "OSV request failed: $($_.Exception.Message)" }
            Start-Sleep -Seconds (3 * $try)
        }
    }
}

function Get-OsvFindings([string[]]$coordinates) {
    $cache = @{}
    for ($start = 0; $start -lt $coordinates.Count; $start += 500) {
        $batch = @($coordinates[$start..([Math]::Min($start + 499, $coordinates.Count - 1))])
        $queries = foreach ($c in $batch) {
            $g, $a, $v = $c.Split(':')
            if (-not $v) { Stop-Gate "unresolved coordinate: $c" }
            "{`"package`":{`"name`":`"${g}:$a`",`"ecosystem`":`"Maven`"},`"version`":`"$v`"}"
        }
        $results = @((Invoke-Osv 'https://api.osv.dev/v1/querybatch' "{`"queries`":[$($queries -join ',')]}").results)
        if ($results.Count -ne $batch.Count) { Stop-Gate 'OSV response does not match the query' }
        for ($i = 0; $i -lt $batch.Count; $i++) {
            if ($results[$i].next_page_token) { Stop-Gate "OSV result is truncated for $($batch[$i])" }
            $names = @{}
            foreach ($match in @($results[$i].vulns | Where-Object { $_ })) {
                if (-not $cache.ContainsKey($match.id)) { $cache[$match.id] = Invoke-Osv "https://api.osv.dev/v1/vulns/$($match.id)" }
                $advisory = $cache[$match.id]
                if ($advisory.withdrawn) { continue }
                $ids = @($advisory.id) + @($advisory.aliases | Where-Object { $_ })
                if (@($ids | Where-Object { $names.ContainsKey($_) }).Count) { continue } # same issue under another identifier
                foreach ($id in $ids) { $names[$id] = $true }
                $severity = "$($advisory.database_specific.severity)".ToUpperInvariant() -replace '^MODERATE$', 'MEDIUM'
                if ($severity -notin @('CRITICAL', 'HIGH', 'MEDIUM', 'LOW')) { $severity = 'UNKNOWN' }
                New-Object psobject -Property @{ Coordinate = $batch[$i]; Id = $advisory.id; Ids = $ids; Severity = $severity }
            }
        }
    }
}

function Test-Excepted($finding, $exceptions) {
    $g, $a, $v = $finding.Coordinate.Split(':')
    [bool]@($exceptions | Where-Object { $_ -and $finding.Ids -ccontains $_.id -and $_.purl -ceq "pkg:maven/$g/$a@$v" }).Count
}

function Select-Blocking($findings, $exceptions) {
    @($findings | Where-Object { $_ -and $Blocking -contains $_.Severity -and -not (Test-Excepted $_ $exceptions) })
}

# ---------------------------------------------------------------- self-test
function Invoke-SelfTest {
    $script:failures = 0
    function Expect($name, [bool]$ok) {
        if ($ok) { Write-Host "PASS self-test: $name" } else { Write-Host "FAIL self-test: $name"; $script:failures++ }
    }
    $today = [datetime]::UtcNow.Date
    $day = { param($n) $today.AddDays($n).ToString('yyyy-MM-dd') }
    $script:Register = Join-Path $Work 'register.md'
    Write-Text $Register 'CHG-D99-01'
    $log4j = 'pkg:maven/org.apache.logging.log4j/log4j-core@2.14.1'
    $entry = {
        param($change = 'CHG-D99-01', $on = (& $day 0), $until = (& $day 10), $by = 'owner', $purl = $log4j)
        "vulnerabilities:`n  - id: CVE-2021-44228`n    purls:`n      - `"$purl`"`n    statement: synthetic test entry`n    approved_by: $by`n    change: $change`n    approved_on: $on`n    expired_at: $until`n"
    }
    $parse = {
        param($text)
        $file = Join-Path $Work 'ignore.yaml'; Write-Text $file $text
        try { $null = Read-Exceptions $file $today; $true } catch { $false }
    }
    Expect 'empty list accepted' (& $parse "# comment`nvulnerabilities: []`n")
    Expect 'narrow time-limited entry accepted' (& $parse (& $entry))
    Expect 'expired entry rejected' (-not (& $parse (& $entry -on (& $day -20) -until (& $day -1))))
    Expect 'validity over 30 days rejected' (-not (& $parse (& $entry -until (& $day 31))))
    Expect 'future approval rejected' (-not (& $parse (& $entry -on (& $day 2))))
    Expect 'unapproved entry rejected' (-not (& $parse (& $entry -by 'assistant')))
    Expect 'unregistered change rejected' (-not (& $parse (& $entry -change 'CHG-D99-99')))
    Expect 'wildcard package rejected' (-not (& $parse (& $entry -purl 'pkg:maven/org.apache.logging.log4j/*@2.14.1')))
    Expect 'versionless package rejected' (-not (& $parse (& $entry -purl 'pkg:maven/org.apache.logging.log4j/log4j-core')))
    Expect 'entry without package rejected' (-not (& $parse "vulnerabilities:`n  - id: CVE-2021-44228`n"))
    Expect 'other exception sections rejected' (-not (& $parse "vulnerabilities: []`nmisconfigurations:`n  - id: X`n"))
    Expect 'malformed file rejected' (-not (& $parse 'vulnerabilities: [ {id:'))

    Initialize-Trivy
    $report = Join-Path $Work 'report.json'
    $bom = Join-Path $Work 'control.json'
    New-ControlBom $bom @('org.apache.logging.log4j:log4j-core:2.14.1', 'org.ops4j.pax.logging:pax-logging-log4j2:1.11.9')
    $ignore = Join-Path $Work 'trivy-ignore.yaml'
    $has = { param($r, $pkg) [bool]@($r.Findings | Where-Object { $_.VulnerabilityID -eq 'CVE-2021-44228' -and $_.PkgIdentifier.PURL -like "*$pkg@*" }).Count }
    Write-Text $ignore "vulnerabilities: []`n"
    $r = Invoke-Trivy $bom $ignore $report
    Expect 'positive control fails the scan' ($r.Code -eq 10 -and $r.Packages -eq 2 -and (& $has $r 'log4j-core') -and (& $has $r 'pax-logging-log4j2'))
    Write-Text $ignore (& $entry)
    $r = Invoke-Trivy $bom $ignore $report
    Expect 'exact exception suppresses only its package' ($r.Code -eq 10 -and -not (& $has $r 'log4j-core') -and (& $has $r 'pax-logging-log4j2'))
    Write-Text $ignore (& $entry -on (& $day -20) -until (& $day -2))
    Expect 'scanner ignores an expired exception' (& $has (Invoke-Trivy $bom $ignore $report) 'log4j-core')
    Write-Text $ignore (& $entry -purl 'pkg:maven/org.apache.logging.log4j/log4j-core@2.14.0')
    Expect 'exception for another version does not apply' (& $has (Invoke-Trivy $bom $ignore $report) 'log4j-core')
    Write-Text $ignore 'vulnerabilities: [ {id:'
    $r = Invoke-Trivy $bom $ignore $report
    Expect 'scanner fails on a malformed exception file' ($r.Code -ne 0 -and $r.Code -ne 10)
    Write-Text (Join-Path $Work 'broken.json') '{"bomFormat":'
    $r = Invoke-Trivy (Join-Path $Work 'broken.json') $null $report
    Expect 'scanner failure is not a clean result' ($r.Code -ne 0 -and $r.Code -ne 10)

    New-ControlBom (Join-Path $Work 'empty.json') @()
    Expect 'empty SBOM rejected' (@(Get-SbomErrors (Join-Path $Work 'empty.json') @()).Count -gt 0)
    Expect 'malformed SBOM rejected' (@(Get-SbomErrors (Join-Path $Work 'broken.json') @()).Count -gt 0)

    $finding = { param($sev, $c = 'g:a:1') New-Object psobject -Property @{ Coordinate = $c; Id = 'CVE-2000-0001'; Ids = @('CVE-2000-0001'); Severity = $sev } }
    $exception = @(@{ id = 'CVE-2000-0001'; purl = 'pkg:maven/g/a@1' })
    Expect 'high and unknown severity block' (@(Select-Blocking @((& $finding 'HIGH'), (& $finding 'UNKNOWN'), (& $finding 'CRITICAL')) @()).Count -eq 3)
    Expect 'medium and low do not block' (@(Select-Blocking @((& $finding 'MEDIUM'), (& $finding 'LOW')) @()).Count -eq 0)
    Expect 'exact plugin exception applies only to its version' (@(Select-Blocking @((& $finding 'HIGH'), (& $finding 'HIGH' 'g:a:2')) $exception).Count -eq 1)
    Expect 'shared with an authorized plugin stays authorized' ((Get-ToolClass @('maven-site-plugin', 'maven-jar-plugin') $false) -eq 'authorized')
    Expect 'used by the application stays authorized' ((Get-ToolClass @('maven-site-plugin') $true) -eq 'authorized')
    Expect 'only prohibited plugins is prohibited' ((Get-ToolClass @('maven-site-plugin', 'maven-wrapper-plugin') $false) -eq 'prohibited')
    Expect 'unlisted plugin is unknown' ((Get-ToolClass @('maven-site-plugin', 'exec-maven-plugin') $false) -eq 'unknown')
    Expect 'unattributed artifact is unknown' ((Get-ToolClass @() $false) -eq 'unknown')
    $now = [datetime]::UtcNow
    $metadata = {
        param($text)
        $file = Join-Path $Work 'metadata.json'; Write-Text $file $text
        try { $null = Read-DatabaseMetadata $file $now; $true } catch { $false }
    }
    $stamp = { param($hours) "{`"Version`":2,`"UpdatedAt`":`"$($now.AddHours($hours).ToString('o'))`"}" }
    Expect 'current database accepted' (& $metadata (& $stamp -47))
    Expect 'database older than 48 hours rejected' (-not (& $metadata (& $stamp -49)))
    Expect 'future database timestamp rejected' (-not (& $metadata (& $stamp 2)))
    Expect 'invalid database timestamp rejected' (-not (& $metadata '{"Version":2,"UpdatedAt":"soon"}'))
    Expect 'missing database timestamp rejected' (-not (& $metadata '{"Version":2}'))
    Expect 'unsupported database schema rejected' (-not (& $metadata '{"Version":1,"UpdatedAt":"2000-01-01T00:00:00Z"}'))
    Expect 'malformed metadata rejected' (-not (& $metadata '{'))
    Expect 'missing metadata rejected' (-not $(try { $null = Read-DatabaseMetadata (Join-Path $Work 'none.json') $now; $true } catch { $false }))
    # A download that cannot reach the registry must fail rather than fall back to a stale copy.
    $empty = Join-Path $Work 'no-network-cache'
    $saved = $env:HTTPS_PROXY
    $env:HTTPS_PROXY = 'http://127.0.0.1:9'
    $code = & { $ErrorActionPreference = 'Continue'; & $Trivy image --download-db-only --cache-dir $empty --no-progress --quiet | Out-Null; $LASTEXITCODE }
    $env:HTTPS_PROXY = $saved
    Expect 'database refresh failure without network is reported' ($code -ne 0)
    $live = @(Get-OsvFindings @('org.apache.logging.log4j:log4j-core:2.14.1'))
    Expect 'OSV positive control' ([bool]@($live | Where-Object { $_.Ids -contains 'CVE-2021-44228' -and $_.Severity -eq 'CRITICAL' }).Count)

    Write-Host "self-test failures: $script:failures"
    if ($script:failures) { return 1 }
    return 0
}

# ---------------------------------------------------------------- representative application
function Invoke-Maven([string]$dir, [string]$log, [string[]]$goals) {
    $ErrorActionPreference = 'Continue'
    $arguments = @('-B', '-C', '-ntp', '-X', "-Dmaven.repo.local=$(Join-Path $Work 'repo')", '-f', (Join-Path $dir 'pom.xml')) + $goals
    if ($OnWindows) { & (Join-Path $Root 'mvnw.cmd') @arguments > $log } else { & sh (Join-Path $Root 'mvnw') @arguments > $log }
    if ($LASTEXITCODE -ne 0) {
        Get-Content -LiteralPath $log | Where-Object { $_ -match '^\[ERROR\]' } | Select-Object -First 15 | ForEach-Object { Write-Host $_ }
        Stop-Gate "Maven failed: $($goals -join ' ')"
    }
}

# Authorized and prohibited plugin lists are shared with the execution policy.
$policy = [Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot 'Test-PluginPolicy.ps1'), [ref]$null, [ref]$null)
foreach ($a in $policy.EndBlock.Statements | Where-Object { $_ -is [Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -in '$Authorized', '$Prohibited' }) {
    . ([scriptblock]::Create($a.Extent.Text))
}

function New-Fixture {
    $reactor = Join-Path $Work 'reactor'; $app = Join-Path $Work 'app'
    $null = New-Item -ItemType Directory -Force -Path $reactor, (Join-Path $app 'src/main/java/fx'), (Join-Path $app 'src/test/java/fx')
    Copy-Item -LiteralPath (Join-Path $Root 'pom.xml') -Destination $reactor
    Copy-Item -LiteralPath (Join-Path $Root 'build') -Destination $reactor -Recurse
    Write-Text (Join-Path $app 'pom.xml') @'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <parent><groupId>com.ecommerce</groupId><artifactId>ecommerce-spring-parent</artifactId><version>0.1.0-SNAPSHOT</version></parent>
  <artifactId>representative-app</artifactId>
  <version>1.0.0-SNAPSHOT</version>
  <dependencies>
    <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter</artifactId></dependency>
    <dependency><groupId>org.springframework.cloud</groupId><artifactId>spring-cloud-starter</artifactId></dependency>
    <dependency><groupId>org.springframework.kafka</groupId><artifactId>spring-kafka</artifactId></dependency>
    <dependency><groupId>org.springframework.boot</groupId><artifactId>spring-boot-starter-test</artifactId><scope>test</scope></dependency>
  </dependencies>
  <build><plugins><!-- Declared only so that it is resolved and scanned; no goal is bound. -->
    <plugin><groupId>org.apache.maven.plugins</groupId><artifactId>maven-wrapper-plugin</artifactId><version>3.3.4</version></plugin>
    <plugin><groupId>org.springframework.boot</groupId><artifactId>spring-boot-maven-plugin</artifactId>
    <executions><execution><goals><goal>repackage</goal></goals></execution></executions></plugin></plugins></build>
</project>
'@
    Write-Text (Join-Path $app 'src/main/java/fx/Main.java') "package fx;`n`npublic final class Main {`n    private Main() {}`n`n    static int add(int left, int right) {`n        return left + right;`n    }`n`n    public static void main(String[] args) {`n        add(2, 3);`n    }`n}`n"
    Write-Text (Join-Path $app 'src/test/java/fx/MainTest.java') "package fx;`n`nimport static org.junit.jupiter.api.Assertions.assertEquals;`n`nimport org.junit.jupiter.api.Test;`n`nclass MainTest {`n    @Test`n    void adds() {`n        assertEquals(5, Main.add(2, 3));`n        Main.main(new String[0]);`n    }`n}`n"
}

# Which plugins resolved each artifact (dependency:resolve-plugins) and which the application uses (dependency:tree).
function Get-Owners([string[]]$logs) {
    $owners = @{}; $application = @{}
    foreach ($log in $logs) {
        $plugin = $null
        foreach ($line in [IO.File]::ReadLines($log)) {
            if ($line -match '^\[INFO\]    ([^\s:]+):([^\s:]+):(?:jar|maven-plugin):(?:[^\s:]+:)?([^\s:]+)\s*$') {
                $plugin = $Matches[2]; $key = "$($Matches[1]):$($Matches[2]):$($Matches[3])"
            } elseif ($plugin -and $line -match '^\[INFO\]       ([^\s:]+):([^\s:]+):[\w-]+:(?:[^\s:]+:)?([^\s:]+)\s*$') {
                $key = "$($Matches[1]):$($Matches[2]):$($Matches[3])"
            } else {
                if ($line -match '^\[INFO\] [|+\\ -]*[+\\]- ([^\s:]+):([^\s:]+):[\w-]+:(?:[^\s:]+:)?([^\s:]+):(compile|runtime|test|provided|system)') {
                    $application["$($Matches[1]):$($Matches[2]):$($Matches[3])"] = $true
                }
                $plugin = $null; continue
            }
            if (-not $owners.ContainsKey($key)) { $owners[$key] = @{} }
            $owners[$key][$plugin] = $true
        }
    }
    @{ Plugins = $owners; Application = $application }
}

# Fail closed: only an artifact used by nothing except prohibited plugins is non-blocking.
function Get-ToolClass([string[]]$plugins, [bool]$usedByApplication) {
    $names = @($plugins | Where-Object { $_ })
    if ($usedByApplication -or @($names | Where-Object { $Authorized.Values -contains $_ }).Count) { return 'authorized' }
    if (-not $names.Count -or @($names | Where-Object { $Prohibited.Values -notcontains $_ }).Count) { return 'unknown' }
    'prohibited'
}

# Which plugin class realm loaded each artifact, from Maven debug output.
function Get-Realms([string[]]$logs) {
    $realms = @{}
    foreach ($log in $logs) {
        $current = $null
        foreach ($line in [IO.File]::ReadLines($log)) {
            if ($line.StartsWith('[DEBUG] Populating class realm ')) { $current = $line.Substring(31) -replace '^plugin>', '' -replace '^org\.apache\.maven\.plugins:', '' }
            elseif ($current -and $line -match '^\[DEBUG\]\s+Included: ([^:]+):([^:]+):jar:(?:[^:]+:)?([^:\s]+)\s*$') {
                $k = "$($Matches[1]):$($Matches[2]):$($Matches[3])"
                if (-not $realms.ContainsKey($k)) { $realms[$k] = @{} }
                $realms[$k][$current] = $true
            } elseif (-not $line.StartsWith('[DEBUG]')) { $current = $null }
        }
    }
    $realms
}

function Invoke-Gate {
    try { $exceptions = @(Read-Exceptions $IgnoreFile ([datetime]::UtcNow.Date)) } catch { Write-Host "ERROR exception file rejected: $($_.Exception.Message)"; return 2 }
    Write-Host "approved exceptions: $($exceptions.Count)"
    foreach ($e in $exceptions) { Write-Host "  $($e.id) $($e.purl) until $($e.expired_at) ($($e.change))" }

    New-Fixture
    $reactor = Join-Path $Work 'reactor'; $app = Join-Path $Work 'app'
    $logs = @('reactor.log', 'app.log' | ForEach-Object { Join-Path $Work $_ })
    Invoke-Maven $reactor $logs[0] @('clean', 'install', 'dependency:resolve-plugins')
    Invoke-Maven $app $logs[1] @('-Psecurity', 'clean', 'verify', 'help:effective-pom', 'dependency:tree', 'spotless:check', 'dependency:resolve-plugins')

    $bom = Join-Path $app 'target/bom.json'
    if (-not (Test-Path -LiteralPath $bom)) { Stop-Gate 'no SBOM was generated' }
    $errors = @(Get-SbomErrors $bom @('at.yawk.lz4/lz4-java@1.11.4', 'org.xerial.snappy/snappy-java@1.1.10.9', 'org.springframework.kafka/spring-kafka@4.2.1'))
    if ($errors.Count) { Stop-Gate "invalid SBOM: $($errors -join '; ')" }
    $components = @((Get-Content -LiteralPath $bom -Raw | ConvertFrom-Json).components)
    Write-Host "SBOM components: $($components.Count)"
    Copy-Item -LiteralPath $bom -Destination (Join-Path $EvidenceDir 'bom.json')

    # Application dependencies: Trivy.
    Initialize-Trivy
    $report = Join-Path $Work 'report.json'
    $control = Join-Path $Work 'control.json'
    New-ControlBom $control @('org.apache.logging.log4j:log4j-core:2.14.1')
    if ((Invoke-Trivy $control $null $report).Code -ne 10) { Stop-Gate 'positive control did not fail the Trivy scan' }
    $scan = Invoke-Trivy $bom $IgnoreFile (Join-Path $EvidenceDir 'trivy-report.json')
    if ($scan.Code -ne 0 -and $scan.Code -ne 10) { Stop-Gate "Trivy failed with exit $($scan.Code)" }
    if ($scan.Packages -lt $components.Count) { Stop-Gate "Trivy read $($scan.Packages) of $($components.Count) components" }
    Write-Host "Trivy: $($scan.Packages) packages, $($scan.Findings.Count) unexcepted high or critical findings"
    foreach ($f in $scan.Findings) { Write-Host "  $($f.Severity) $($f.VulnerabilityID) $($f.PkgName) $($f.InstalledVersion) fixed: $($f.FixedVersion)" }

    # Everything else the build downloaded: OSV.
    $repo = Join-Path $Work 'repo'
    $coordinates = @(Get-ChildItem -LiteralPath $repo -Recurse -Filter '*.jar' | ForEach-Object {
            $parts = $_.DirectoryName.Substring($repo.Length + 1) -split '[\\/]'
            if ($parts.Count -ge 3) { '{0}:{1}:{2}' -f ($parts[0..($parts.Count - 3)] -join '.'), $parts[-2], $parts[-1] }
        } | Where-Object { $_ -notlike 'com.ecommerce:*' } | Sort-Object -Unique)
    if ($coordinates.Count -lt $components.Count) { Stop-Gate 'plugin inventory is incomplete' }
    $realms = Get-Realms $logs
    if (-not $realms.Count) { Stop-Gate 'no plugin realms found in the Maven output' }
    $owned = Get-Owners $logs
    if (-not $owned.Plugins.Count -or -not $owned.Application.Count) { Stop-Gate 'plugin or application resolution was not found in the Maven output' }
    $class = @{}
    foreach ($c in $coordinates) {
        $names = @($owned.Plugins[$c].Keys) + @($realms[$c].Keys | ForEach-Object { $_ -split ':' | Where-Object { $_ -match '-plugin$' } })
        $class[$c] = Get-ToolClass $names ([bool]$owned.Application[$c])
    }
    $inApp = @{}; foreach ($c in $components) { $inApp["$($c.group):$($c.name):$($c.version)"] = $true }
    $scope = { param($c) if ($inApp[$c]) { 'application' } elseif ($realms.ContainsKey($c)) { 'plugin-realm' } else { 'resolved-only' } }
    Write-Text (Join-Path $EvidenceDir 'build-inventory.tsv') (($coordinates | ForEach-Object { "$_`t$($class[$_])`t$(& $scope $_)`t$(@($realms[$_].Keys | Sort-Object) -join ',')" }) -join "`n")
    $findings = @(Get-OsvFindings $coordinates)
    Write-Text (Join-Path $EvidenceDir 'osv-findings.tsv') (($findings | ForEach-Object { "$($_.Severity)`t$($_.Id)`t$($_.Coordinate)`t$($class[$_.Coordinate])`t$(& $scope $_.Coordinate)`t$(@($realms[$_.Coordinate].Keys | Sort-Object) -join ',')`t$(Test-Excepted $_ $exceptions)" }) -join "`n")
    foreach ($f in $findings) { if ($class[$f.Coordinate] -eq 'prohibited') { $f | Add-Member NoteProperty Prohibited $true } }
    $serious = @(Select-Blocking $findings $exceptions)
    $blockers = @($serious | Where-Object { -not $_.Prohibited })
    $retained = @($serious | Where-Object { $_.Prohibited })
    Write-Host "prohibited-tool findings, high or critical, reported and not blocking: $($retained.Count)"
    foreach ($f in $retained) { Write-Host "  $($f.Severity) $($f.Id) $($f.Coordinate) [$(@($owned.Plugins[$f.Coordinate].Keys) -join ',')]" }
    # The classification holds only if no prohibited plugin ran.
    & (Join-Path $PSScriptRoot 'Test-PluginPolicy.ps1') -Log $logs
    if ($LASTEXITCODE -ne 0) { Stop-Gate 'plugin execution policy was violated' }
    Write-Host "OSV: $($coordinates.Count) artifacts, $($findings.Count) advisory matches, $($blockers.Count) blocking"
    foreach ($f in ($blockers | Sort-Object Coordinate, Id)) { Write-Host "  $($f.Severity) $($f.Id) $($f.Coordinate) [$(& $scope $f.Coordinate)] $(@($realms[$f.Coordinate].Keys | Sort-Object) -join ',')" }

    $version = (& $Trivy --version | Where-Object { $_ -match '^Version:' }) -replace '^Version:\s*', ''
    Write-Text (Join-Path $EvidenceDir 'scan-meta.txt') "scanned_at=$([datetime]::UtcNow.ToString('o'))`ntrivy=$version`ntrivy_db_updated=$($Database.UpdatedAt)`ncomponents=$($components.Count)`nbuild_artifacts=$($coordinates.Count)`napproved_exceptions=$($exceptions.Count)`ntrivy_findings=$($scan.Findings.Count)`nosv_blocking=$($blockers.Count)`n"
    if ($scan.Findings.Count -or $blockers.Count) { Write-Host 'GATE FAILED: unexcepted blocking findings'; return 1 }
    Write-Host 'GATE PASSED'
    return 0
}

if (-not (Test-Path -LiteralPath $Trivy)) { Stop-Gate "Trivy not found: $Trivy" }
if ((& $Trivy --version | Select-Object -First 3) -notcontains 'Version: 0.77.0') { Stop-Gate 'Trivy 0.77.0 is required' }
$null = New-Item -ItemType Directory -Path $Work
if (-not $EvidenceDir) { $EvidenceDir = Join-Path $Work 'evidence' }
$null = New-Item -ItemType Directory -Force -Path $EvidenceDir
$EvidenceDir = (Resolve-Path -LiteralPath $EvidenceDir).Path
try {
    if ($SelfTest) { $result = Invoke-SelfTest } else { $result = Invoke-Gate }
} catch {
    Write-Host "ERROR $($_.Exception.Message) (line $($_.InvocationInfo.ScriptLineNumber))"
    $result = 2
} finally {
    Remove-Item -LiteralPath $Work -Recurse -Force -ErrorAction SilentlyContinue
}
exit $result
