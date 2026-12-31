# Plugin execution policy (CHG-D24-32). Plugins are authorized, prohibited or unknown.
# Rejects prohibited or unknown plugin declarations in any POM, prohibited invocations in CI workflows
# and scripts, and prohibited or unknown goals in Maven logs. It cannot stop someone typing a command by hand.
param([string[]]$Log, [string]$LogDirectory, [switch]$SelfTest, [string]$Root)
$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path }

# Goal prefix -> artifactId.
$Authorized = @{
    clean = 'maven-clean-plugin'; resources = 'maven-resources-plugin'; compiler = 'maven-compiler-plugin'
    surefire = 'maven-surefire-plugin'; failsafe = 'maven-failsafe-plugin'; jar = 'maven-jar-plugin'
    install = 'maven-install-plugin'; deploy = 'maven-deploy-plugin'; enforcer = 'maven-enforcer-plugin'
    dependency = 'maven-dependency-plugin'; help = 'maven-help-plugin'; spotless = 'spotless-maven-plugin'
    jacoco = 'jacoco-maven-plugin'; 'spring-boot' = 'spring-boot-maven-plugin'; cyclonedx = 'cyclonedx-maven-plugin'
}
$Prohibited = @{ site = 'maven-site-plugin'; wrapper = 'maven-wrapper-plugin' }

function Get-PomViolations([string]$directory) {
    foreach ($pom in Get-ChildItem -LiteralPath $directory -Recurse -Filter 'pom.xml' | Where-Object { $_.FullName -notmatch '[\\/]target[\\/]' }) {
        $xml = New-Object Xml.XmlDocument; $xml.Load($pom.FullName)
        foreach ($node in $xml.SelectNodes("//*[local-name()='plugin']/*[local-name()='artifactId']")) {
            $name = $node.InnerText.Trim()
            if ($Prohibited.Values -contains $name) { "$($pom.FullName): prohibited plugin declared: $name" }
            elseif ($Authorized.Values -notcontains $name) { "$($pom.FullName): unknown plugin declared: $name" }
        }
        if ($xml.SelectNodes("//*[local-name()='reporting']").Count) { "$($pom.FullName): reporting configuration runs through the site lifecycle" }
    }
}

function Get-EntryPointViolations([string]$directory) {
    $patterns = @(
        'org\.apache\.maven\.plugins:maven-(site|wrapper)-plugin(:[^\s:''"]+)?:[a-z]',
        '(?<![\w.-])(site|wrapper):[a-z][a-z-]+',
        '(mvnw(\.cmd)?|(?<![\w-])mvn|MVN\[@\]\}"?)\s[^#|;&]*(?<=\s)(pre-site|site|post-site|site-deploy)(?![\w:.-])',
        '[''"](pre-site|site|post-site|site-deploy)[''"]'
    )
    $files = @(foreach ($d in '.github/workflows', 'scripts') {
            $p = Join-Path $directory $d
            if (Test-Path -LiteralPath $p) { Get-ChildItem -LiteralPath $p -Recurse -File | Where-Object { $_.Extension -in '.yml', '.yaml', '.sh', '.ps1' } }
        }) | Where-Object { $_.Name -ne 'Test-PluginPolicy.ps1' }
    foreach ($file in $files) {
        $number = 0
        foreach ($line in [IO.File]::ReadAllLines($file.FullName)) {
            $number++
            if ($patterns | Where-Object { $line -cmatch $_ }) { "$($file.Name):$number prohibited invocation" }
        }
    }
}

# Executed goals as Maven prints them, including direct, profile and inherited executions.
function Get-LogViolations([string]$path, [bool]$requireGoals) {
    $goals = 0
    foreach ($line in [IO.File]::ReadLines($path)) {
        if ($line -notmatch '^\[INFO\] --- ([\w.-]+):[^:\s]+:([\w-]+)') { continue }
        $goals++
        $prefix = $Matches[1] -replace '^maven-(.+)-plugin$', '$1' -replace '-maven-plugin$', ''
        if (-not $Authorized.ContainsKey($prefix)) { "$(Split-Path $path -Leaf): goal is not authorized: $($Matches[1]):$($Matches[2])" }
    }
    if ($requireGoals -and -not $goals) { "$(Split-Path $path -Leaf): no executed goal found, nothing was audited" }
}

if ($SelfTest) {
    $work = Join-Path ([IO.Path]::GetTempPath()) ("plugin-policy-" + [guid]::NewGuid().ToString('N'))
    $script:failures = 0
    function Expect([string]$name, [bool]$ok) { if ($ok) { Write-Host "PASS self-test: $name" } else { Write-Host "FAIL self-test: $name"; $script:failures++ } }
    function Case([string]$relative, [string]$text) {
        $dir = Join-Path $work ([guid]::NewGuid().ToString('N'))
        $file = Join-Path $dir $relative
        $null = New-Item -ItemType Directory -Force -Path (Split-Path $file)
        [IO.File]::WriteAllText($file, $text)
        @{ Dir = $dir; File = $file }
    }
    function Plugin([string]$name) { "<plugin><artifactId>$name</artifactId></plugin>" }
    try {
        $poms = @{
            'direct declaration' = "<project><build><plugins>$(Plugin maven-site-plugin)</plugins></build></project>"
            'profile declaration' = "<project><profiles><profile><build><plugins>$(Plugin maven-wrapper-plugin)</plugins></build></profile></profiles></project>"
            'inherited management' = "<project><build><pluginManagement><plugins>$(Plugin maven-site-plugin)</plugins></pluginManagement></build></project>"
            'unknown plugin' = "<project><build><plugins>$(Plugin exec-maven-plugin)</plugins></build></project>"
            'reporting block' = '<project><reporting/></project>'
        }
        foreach ($name in $poms.Keys) { Expect "POM rejected: $name" (@(Get-PomViolations (Case 'module/pom.xml' $poms[$name]).Dir).Count -gt 0) }
        Expect 'authorized POM accepted' (-not @(Get-PomViolations (Case 'pom.xml' "<project><build><plugins>$(Plugin maven-jar-plugin)</plugins></build></project>").Dir).Count)
        foreach ($command in './mvnw site', 'mvn -B clean site-deploy', './mvnw site:site', './mvnw -N wrapper:wrapper', './mvnw org.apache.maven.plugins:maven-site-plugin:3.22.0:help', './mvnw.cmd -f other/pom.xml -Px site', "Invoke-Maven `$d `$l @('clean', 'site')") {
            Expect "entry point rejected: $command" (@(Get-EntryPointViolations (Case 'scripts/x.sh' $command).Dir).Count -gt 0)
        }
        Expect 'ordinary entry point accepted' (-not @(Get-EntryPointViolations (Case '.github/workflows/x.yml' "run: ./mvnw -B clean verify`n# the site plugin is never run").Dir).Count)
        foreach ($goal in 'site:3.22.0:site (default-cli)', 'wrapper:3.3.4:wrapper (x)', 'exec:3.0.0:exec (p)', 'maven-site-plugin:3.22.0:help (default-cli)') {
            Expect "log rejected: $goal" (@(Get-LogViolations (Case 'a.log' "[INFO] --- $goal @ m ---").File $true).Count -gt 0)
        }
        Expect 'authorized log accepted' (-not @(Get-LogViolations (Case 'a.log' '[INFO] --- spring-boot:4.2.1:repackage (default) @ m ---').File $true).Count)
        Expect 'log without goals rejected when required' (@(Get-LogViolations (Case 'a.log' '[INFO] BUILD SUCCESS').File $true).Count -eq 1)
    } finally { Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue }
    Write-Host "self-test failures: $script:failures"
    exit [int]($script:failures -gt 0)
}

$violations = @()
if ($Log) { $violations += $Log | ForEach-Object { Get-LogViolations $_ $true } }
elseif ($LogDirectory) {
    $logs = @(Get-ChildItem -LiteralPath $LogDirectory -Filter '*.log')
    if (-not $logs.Count) { $violations += 'no Maven log to audit' }
    $violations += $logs | ForEach-Object { Get-LogViolations $_.FullName $false }
} else { $violations += @(Get-PomViolations $Root) + @(Get-EntryPointViolations $Root) }
$violations = @($violations | Where-Object { $_ })
$violations | ForEach-Object { Write-Host "FAIL plugin policy: $_" }
if ($violations.Count) { exit 1 }
Write-Host 'PASS plugin policy'
exit 0
