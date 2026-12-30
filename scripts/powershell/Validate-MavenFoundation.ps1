# Maven foundation validator for Windows. Never writes to the repository.
# Usage: Validate-MavenFoundation.ps1 [-Root DIR] [-Build] [-Fixtures]
#   (no switch)  static checks
#   -Build       static checks, then 'clean verify' of the reactor in a temporary copy
#   -Fixtures    static checks, then representative positive and portability-sensitive negative fixtures
# The full fixture set is in scripts/bash/validate-maven-foundation.sh. Keep static check IDs in step.
# Requires JAVA_HOME set to the approved JDK. Optional: FIXTURE_REPO, WRONG_JAVA_HOME. ASCII only.
# Exit 0 = pass, 1 = failures, 2 = cannot run.
[CmdletBinding()]
param([string]$Root, [switch]$Build, [switch]$Fixtures)
$ErrorActionPreference = 'Stop'
if (-not $Root) { $Root = Join-Path $PSScriptRoot '../..' }
$Root = (Get-Item -LiteralPath $Root -Force).FullName.TrimEnd('\', '/')
$utf8 = New-Object System.Text.UTF8Encoding($false)
$mavenSha256 = '2de8fb0ea3128cf57d070602a2aa05821647943e1e09bd36f29eb1f7b2bd935d'
$mavenUrl = 'https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.10.3/apache-maven-3.10.3-bin.zip'
$script:failures = 0
function Pass([string]$id, [string]$msg) { Write-Output "PASS $id $msg" }
function Fail([string]$id, [string]$msg) { Write-Output "FAIL $id $msg"; $script:failures++ }
function Check([string]$id, [string]$msg, [bool]$ok) { if ($ok) { Pass $id $msg } else { Fail $id $msg } }

function Invoke-StaticChecks([string]$base) {
    function Full([string]$rel) { Join-Path $base $rel }
    function Text([string]$rel) { [IO.File]::ReadAllText((Full $rel), $utf8).Replace("`r", '') }
    function Modules([string]$t) { (@([regex]::Matches($t, '<module>([^<]*)</module>') | ForEach-Object { $_.Groups[1].Value } | Sort-Object) -join ' ') }
    function VersionOf([string]$t, [string]$artifact) { [regex]::Match($t, "<artifactId>$([regex]::Escape($artifact))</artifactId>\n\s*<version>([^<]*)</version>").Groups[1].Value }

    $pp = 'pom.xml'; $np = 'build/parent/pom.xml'; $sp = 'build/spring-parent/pom.xml'; $wp = '.mvn/wrapper/maven-wrapper.properties'
    $missing = @($pp, $np, $sp, 'mvnw', 'mvnw.cmd', $wp, 'build/README.md' | Where-Object { -not (Test-Path -LiteralPath (Full $_) -PathType Leaf) })
    if ($missing.Count) { Fail S01 "missing: $($missing -join ', ')"; return }
    Pass S01 'foundation files present'
    $p = Text $pp; $n = Text $np; $s = Text $sp; $w = Text $wp
    Check S02 'root aggregates exactly the two parents' ((Modules $p) -ceq 'build/parent build/spring-parent')
    Check S03 'parents declare no modules' (-not ((Modules $n) + (Modules $s)))
    Check S04 'root has no parent' (-not $p.Contains('<parent>'))
    Check S05 'neutral parent has no parent' (-not $n.Contains('<parent>'))
    Check S06 'Spring parent inherits the neutral parent' ($s.Contains('<artifactId>ecommerce-build-parent</artifactId>') -and $s.Contains('<relativePath>../parent/pom.xml</relativePath>'))
    Check S07 'coordinates' ((VersionOf $p 'ecommerce-platform') -eq '0.1.0-SNAPSHOT' -and (VersionOf $n 'ecommerce-build-parent') -eq '0.1.0-SNAPSHOT')
    $shared = 'maven-clean-plugin', 'maven-install-plugin', 'maven-deploy-plugin', 'maven-enforcer-plugin', 'maven-dependency-plugin', 'maven-help-plugin'
    Check S08 'root and neutral parent pins agree' (-not @($shared | Where-Object { -not (VersionOf $p $_) -or (VersionOf $p $_) -ne (VersionOf $n $_) }).Count)
    $pins = @{ 'maven-clean-plugin' = '3.5.0'; 'maven-resources-plugin' = '3.5.0'; 'maven-compiler-plugin' = '3.16.0'; 'maven-surefire-plugin' = '3.6.1'
        'maven-failsafe-plugin' = '3.6.1'; 'maven-jar-plugin' = '3.5.1'; 'maven-install-plugin' = '3.2.0'; 'maven-deploy-plugin' = '3.2.0'
        'maven-enforcer-plugin' = '3.7.0'; 'maven-dependency-plugin' = '3.11.0'; 'maven-help-plugin' = '3.5.2'
        'jacoco-maven-plugin' = '0.8.16'; 'spotless-maven-plugin' = '3.12.0'; 'cyclonedx-maven-plugin' = '2.9.3' }
    $wrong = @($pins.Keys | Where-Object { (VersionOf $n $_) -ne $pins[$_] })
    Check S09 "approved plugin pins $($wrong -join ' ')" (-not $wrong.Count)
    $props = '<junit.version>6.1.3</junit.version>', '<mockito.version>5.24.0</mockito.version>', '<archunit.version>1.5.1</archunit.version>',
        '<palantir-java-format.version>2.103.0</palantir-java-format.version>', '<maven.compiler.release>21</maven.compiler.release>'
    Check S10 'approved dependency versions' (-not @($props | Where-Object { -not $n.Contains($_) }).Count -and $s.Contains('<spring-boot.version>4.2.1</spring-boot.version>') -and $s.Contains('<spring-cloud.version>2026.0.1</spring-cloud.version>'))
    Check S11 'neutral parent has no Spring or AI content' ($n -cnotmatch 'org\.springframework|langchain4j')
    $all = "$p`n$n`n$s"
    Check S12 'no repositories, extensions, exclusions or system scope' ($all -cnotmatch '<(repositories|pluginRepositories|extensions|exclusions|systemPath)>|<scope>system</scope>')
    # Enforcer's own allowed-range rules are not dependency versions, so they are removed before looking.
    $noRules = [regex]::Replace($all, '(?s)<require(Java|Maven)Version>.*?</require(Java|Maven)Version>', '')
    Check S13 'no version ranges or floating versions' ($noRules -cnotmatch '<version>[\[(]|<version>(LATEST|RELEASE)<')
    Check S14 'no skip switches besides deploy' ($all -cnotmatch '<(skip|skipTests|skipITs|maven\.test\.skip)[^>]*>true')
    Check S15 'Wrapper source and checksum pinned' ($w.Contains('distributionType=only-script') -and $w.Contains("distributionUrl=$mavenUrl") -and $w.Contains("distributionSha256Sum=$mavenSha256"))
    Check S16 'no Wrapper JAR' (-not @(Get-ChildItem -LiteralPath (Full '.mvn') -Recurse -Force -Filter '*.jar').Count)
    Check S17 'mvnw and properties use LF' (-not ([IO.File]::ReadAllText((Full 'mvnw'), $utf8).Contains("`r")) -and -not ([IO.File]::ReadAllText((Full $wp), $utf8).Contains("`r")))
    $mode = if (Test-Path -LiteralPath (Full '.git')) { git -C $base ls-files -s -- mvnw } else { $null }
    if ($mode) { Check S18 'tracked mvnw is executable' ("$mode" -like '100755 *') } else { Write-Output 'NOT_RUN S18 mvnw not yet tracked: executable bit is set when it is first staged' }
    $settings = @(Get-ChildItem -LiteralPath $base -Recurse -Force -File | Where-Object { $_.Name -in 'settings.xml', 'toolchains.xml', 'settings-security.xml' -and $_.FullName -notlike '*\.git\*' })
    Check S19 'no settings, toolchains or credential files' (-not $settings.Count)
    $runtime = 'Runtime.version().toString().equals("21.0.13.1+2-LTS")'
    Check S20 'root and neutral parent require the exact Java build' ($p.Contains($runtime) -and $n.Contains($runtime))
    $flat = $s -replace '\s', ''
    Check S21 'approved lz4 and snappy security overrides' ($flat.Contains('<artifactId>lz4-java</artifactId><version>1.11.4</version>') -and $flat.Contains('<artifactId>snappy-java</artifactId><version>1.1.10.9</version>'))
    $xml = @{ p = $p; n = $n; s = $s }
    $missing = @('p:maven-clean-plugin:plexus-utils:4.0.3', 'p:maven-dependency-plugin:commons-beanutils:1.11.0', 'p:maven-help-plugin:jsoup:1.23.2', 'n:maven-clean-plugin:plexus-utils:4.0.3', 'n:maven-dependency-plugin:commons-beanutils:1.11.0', 'n:maven-help-plugin:jsoup:1.23.2', 'n:maven-resources-plugin:plexus-utils:3.6.1', 'n:jacoco-maven-plugin:plexus-utils:3.6.1', 's:spring-boot-maven-plugin:plexus-utils:3.6.1', 's:spring-boot-maven-plugin:commons-lang3:3.18.0', 'n:cyclonedx-maven-plugin:cyclonedx-core-java:11.0.1', 'n:cyclonedx-maven-plugin:jackson-core:2.21.7', 'n:cyclonedx-maven-plugin:jackson-databind:2.21.7', 'n:cyclonedx-maven-plugin:jackson-annotations:2.21', 'n:cyclonedx-maven-plugin:jackson-dataformat-xml:2.21.7' | Where-Object {
            $file, $plugin, $lib, $ver = $_.Split(':')
            $pattern = "(?s)<artifactId>$([regex]::Escape($plugin))</artifactId>(?:(?!</plugin>).)*?<artifactId>$([regex]::Escape($lib))</artifactId>\s*<version>$([regex]::Escape($ver))</version>"
            $xml[$file] -notmatch $pattern
        })
    Check S22 'approved plugin security overrides' (-not $missing.Count)
}

Invoke-StaticChecks $Root
if (-not ($Build -or $Fixtures)) { Write-Output "failures: $script:failures"; exit [int]($script:failures -gt 0) }

if (-not $env:JAVA_HOME) { Write-Output 'ERROR JAVA_HOME is not set'; exit 2 }
$T = Join-Path ([IO.Path]::GetTempPath()) ('mvnf-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
$null = New-Item -ItemType Directory -Path $T
try {
    $repo = if ($env:FIXTURE_REPO) { $env:FIXTURE_REPO } else { Join-Path $T 'repo' }
    if (-not $env:MAVEN_OPTS) { $env:MAVEN_OPTS = '-Xmx768m' }
    [IO.File]::WriteAllText("$T\settings.xml", "<settings/>`n", $utf8)
    $mvnw = Join-Path $Root 'mvnw.cmd'
    $script:log = ''
    function Invoke-Maven([string]$dir, [string[]]$goals) {
        $previous = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
        try { $script:log = (& $mvnw -B -C -ntp "-Dmaven.repo.local=$repo" -s "$T\settings.xml" -f "$dir\pom.xml" @goals 2>&1 | ForEach-Object { "$_" }) -join "`n" }
        finally { $ErrorActionPreference = $previous }
        return ($LASTEXITCODE -eq 0)
    }
    function Expect-Success([string]$id, [string]$msg, [string]$dir, [string[]]$goals) {
        if (Invoke-Maven $dir $goals) { Pass $id $msg; return }
        Fail $id $msg; $script:log -split "`n" | Where-Object { $_ -match 'ERROR' } | Select-Object -First 8
    }
    # A negative case passes only when the build fails for the intended reason.
    function Expect-Failure([string]$id, [string]$msg, [string]$why, [string]$dir, [string[]]$goals) {
        if (Invoke-Maven $dir $goals) { Fail $id "$msg (build unexpectedly succeeded)" }
        elseif ($script:log -match $why) { Pass $id $msg }
        else { Fail $id "$msg (failed for another reason)"; $script:log -split "`n" | Where-Object { $_ -match 'ERROR' } | Select-Object -First 8 }
    }
    function Put([string]$path, [string]$content) {
        $null = New-Item -ItemType Directory -Force -Path (Split-Path $path)
        [IO.File]::WriteAllText($path, $content.Replace("`r", '') + "`n", $utf8)
    }
    function Copy-Reactor([string]$to) {
        foreach ($f in 'pom.xml', 'build/parent/pom.xml', 'build/spring-parent/pom.xml') {
            $dst = Join-Path $to $f; $null = New-Item -ItemType Directory -Force -Path (Split-Path $dst); Copy-Item -LiteralPath (Join-Path $Root $f) -Destination $dst
        }
    }

    Copy-Reactor "$T\reactor"
    if ($Build) { Expect-Success B01 'reactor clean verify' "$T\reactor" @('clean', 'verify') }
    if ($Fixtures) {
        Expect-Success T017 'root reactor installs' "$T\reactor" @('clean', 'install')
        function New-Fixture([string]$dir, [string]$artifact, [string]$parent, [string]$body) {
            Put "$dir\pom.xml" "<project xmlns=`"http://maven.apache.org/POM/4.0.0`"><modelVersion>4.0.0</modelVersion><parent><groupId>com.ecommerce</groupId><artifactId>ecommerce-$parent-parent</artifactId><version>0.1.0-SNAPSHOT</version><relativePath/></parent><artifactId>$artifact</artifactId>$body</project>"
            Put "$dir\src\main\java\fx\Calc.java" @'
package fx;

public final class Calc {
    private Calc() {}

    public static int add(int left, int right) {
        return left + right;
    }
}
'@
            Put "$dir\src\test\java\fx\CalcTest.java" @'
package fx;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class CalcTest {
    @Test
    void adds() {
        assertEquals(3, Calc.add(1, 2));
    }
}
'@
        }
        $jupiter = '<dependencies><dependency><groupId>org.junit.jupiter</groupId><artifactId>junit-jupiter</artifactId><scope>test</scope></dependency></dependencies>'
        $lib = "$T\lib"; New-Fixture $lib 'neutral-lib' 'build' $jupiter
        Expect-Success T041 'neutral module: JUnit 6 test, coverage and format pass' $lib @('clean', 'verify')
        Check T036 'standard JAR produced' (Test-Path -LiteralPath "$lib\target\neutral-lib-0.1.0-SNAPSHOT.jar")
        $report = Get-ChildItem "$lib\target\surefire-reports" -Filter '*CalcTest.txt' -ErrorAction SilentlyContinue
        Check T041 'one unit test discovered' ([bool]($report -and (Get-Content -Raw $report.FullName) -match 'Tests run: 1, '))
        $spring = "$T\spring"; New-Fixture $spring 'spring-lib' 'spring' $jupiter
        Expect-Success T021 'Spring module inherits neutral policy and verifies' $spring @('clean', 'verify')
        $calc = "$lib\src\main\java\fx\Calc.java"; $good = [IO.File]::ReadAllText($calc)
        [IO.File]::WriteAllText($calc, $good.Replace('return left + right;', 'return left+right;'), $utf8)
        $before = (Get-FileHash -LiteralPath $calc).Hash
        Expect-Failure T049 'formatting violation fails' 'format violations' $lib @('clean', 'verify')
        Check T050 'formatting check does not rewrite' ((Get-FileHash -LiteralPath $calc).Hash -eq $before)
        [IO.File]::WriteAllText($calc, $good.Replace("`n", "`r`n"), $utf8)
        Expect-Failure NEG-CRLF 'CRLF Java source fails the format check' 'format violations' $lib @('clean', 'verify')
        [IO.File]::WriteAllText($calc, $good.Replace('return left + right;', 'return left - right;'), $utf8)
        Expect-Failure T044 'unit assertion failure blocks' 'There are test failures|Failures: 1' $lib @('clean', 'verify')
        [IO.File]::WriteAllText($calc, $good, $utf8)
        if ($env:WRONG_JAVA_HOME) {
            $approved = $env:JAVA_HOME; $env:JAVA_HOME = $env:WRONG_JAVA_HOME
            try {
                Expect-Failure T010 'wrong Java rejected' 'requires Eclipse Temurin|RequireJavaVersion failed' "$T\reactor" @('validate')
                Expect-Failure T010 'wrong Java cannot be let through with -D or enforcer.skip' 'requires Eclipse Temurin' "$T\reactor" @('validate', '-Djava.runtime.version=21.0.13.1+2-LTS', '-Djava.vendor=Eclipse Adoptium', '-Denforcer.skip=true')
            } finally { $env:JAVA_HOME = $approved }
        } else { Write-Output 'NOT_RUN T010 set WRONG_JAVA_HOME' }
        $extra = "$T\extra"; Copy-Reactor $extra
        foreach ($f in 'mvnw', 'mvnw.cmd', '.mvn/wrapper/maven-wrapper.properties', 'build/README.md') {
            $dst = Join-Path $extra $f; $null = New-Item -ItemType Directory -Force -Path (Split-Path $dst); Copy-Item -LiteralPath (Join-Path $Root $f) -Destination $dst
        }
        [IO.File]::WriteAllText("$extra\pom.xml", [IO.File]::ReadAllText("$extra\pom.xml").Replace('<module>build/parent</module>', '<module>build/parent</module><module>services/x</module>'), $utf8)
        $before = $script:failures; $out = @(Invoke-StaticChecks $extra); $script:failures = $before
        Check T018 'unauthorized module rejected' ([bool]($out -match '^FAIL S02'))
    }
} finally {
    if ((Split-Path $T -Leaf) -like 'mvnf-*' -and -not ((Get-Item -LiteralPath $T).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Remove-Item -LiteralPath $T -Recurse -Force -ErrorAction SilentlyContinue
    }
}
Write-Output "failures: $script:failures"
exit [int]($script:failures -gt 0)
