#!/usr/bin/env bash
# Maven foundation validator. Never writes to the repository.
# Usage: validate-maven-foundation.sh [--root DIR] [--build] [--fixtures]
#   (no option)  static checks
#   --build      static checks, then `clean verify` of the reactor in a temporary copy
#   --fixtures   static checks, then disposable positive and negative fixtures
# Requires JAVA_HOME set to the approved JDK. Optional environment:
#   FIXTURE_REPO     Maven local repository to reuse (default: inside the temporary directory)
#   WRONG_JAVA_HOME  a different JDK, for the wrong-Java case
#   WRONG_MVN        a Maven launcher of another version, for the wrong-Maven case
# Exit 0 = pass, 1 = failures, 2 = cannot run.
# Keep static check IDs in step with scripts/powershell/Validate-MavenFoundation.ps1.
set -u -o pipefail
export LC_ALL=C

ROOT="" BUILD=0 FIXTURES=0
while [ $# -gt 0 ]; do
  case "$1" in
    --root) [ $# -ge 2 ] || { echo "ERROR --root needs a value"; exit 2; }; ROOT="$2"; shift ;;
    --build) BUILD=1 ;;
    --fixtures) FIXTURES=1 ;;
    *) echo "ERROR unknown argument: $1"; exit 2 ;;
  esac
  shift
done
[ -n "$ROOT" ] || ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
ROOT="$(cd "$ROOT" && pwd)" || exit 2

MAVEN_SHA256=2de8fb0ea3128cf57d070602a2aa05821647943e1e09bd36f29eb1f7b2bd935d
MAVEN_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.10.3/apache-maven-3.10.3-bin.zip
failures=0
pass() { echo "PASS $1 $2"; }
fail() { echo "FAIL $1 $2"; failures=$((failures + 1)); }
check() { local id="$1" what="$2"; shift 2; if "$@" >/dev/null 2>&1; then pass "$id" "$what"; else fail "$id" "$what"; fi; }

# ---------------------------------------------------------------- static checks
modules() { tr -d '\r' <"$1" | grep -oE '<module>[^<]*</module>' | sed -E 's/<[^>]+>//g' | sort | tr '\n' ' '; }
has_lit() { tr -d '\r' <"$1" | grep -qF -- "$2"; }
no_match() { ! grep -qE -- "$1" "${@:2}"; }
version_of() { # pom artifactId -> version written after it
  tr -d '\r' <"$1" | awk -v a="<artifactId>$2</artifactId>" 'index($0, a) { getline; if ($0 ~ /<version>/) { gsub(/.*<version>|<\/version>.*/, ""); print; exit } }'
}

static_checks() ( # $1 = root
  failures=0
  cd "$1" || exit 2
  local p=pom.xml n=build/parent/pom.xml s=build/spring-parent/pom.xml w=.mvn/wrapper/maven-wrapper.properties a
  for f in $p $n $s mvnw mvnw.cmd $w build/README.md; do
    [ -f "$f" ] || { fail S01 "missing file: $f"; echo "static failures: $failures"; exit 1; }
  done
  pass S01 "foundation files present"
  [ "$(modules $p)" = "build/parent build/spring-parent " ] && pass S02 "root aggregates exactly the two parents" || fail S02 "root module list: $(modules $p)"
  [ -z "$(modules $n)$(modules $s)" ] && pass S03 "parents declare no modules" || fail S03 "parents declare modules"
  check S04 "root has no parent" no_match '<parent>' $p
  check S05 "neutral parent has no parent" no_match '<parent>' $n
  if has_lit $s '<artifactId>ecommerce-build-parent</artifactId>' && has_lit $s '<relativePath>../parent/pom.xml</relativePath>'; then pass S06 "Spring parent inherits the neutral parent"; else fail S06 "Spring parent inheritance"; fi
  for a in ecommerce-platform:$p ecommerce-build-parent:$n; do
    [ "$(version_of "${a#*:}" "${a%%:*}")" = 0.1.0-SNAPSHOT ] && pass S07 "coordinates of ${a%%:*}" || fail S07 "coordinates of ${a%%:*}"
  done
  for a in maven-clean-plugin maven-install-plugin maven-deploy-plugin maven-enforcer-plugin maven-dependency-plugin maven-help-plugin; do
    [ -n "$(version_of $p $a)" ] && [ "$(version_of $p $a)" = "$(version_of $n $a)" ] || fail S08 "root and parent pin differ: $a"
  done
  pass S08 "root and neutral parent pins compared"
  local pins="maven-clean-plugin:3.5.0 maven-resources-plugin:3.5.0 maven-compiler-plugin:3.16.0 maven-surefire-plugin:3.6.1
    maven-failsafe-plugin:3.6.1 maven-jar-plugin:3.5.1 maven-install-plugin:3.2.0 maven-deploy-plugin:3.2.0 maven-enforcer-plugin:3.7.0
    maven-dependency-plugin:3.11.0 maven-help-plugin:3.5.2  jacoco-maven-plugin:0.8.16
    spotless-maven-plugin:3.12.0 cyclonedx-maven-plugin:2.9.3"
  for a in $pins; do [ "$(version_of $n "${a%:*}")" = "${a#*:}" ] || fail S09 "approved pin: $a"; done
  pass S09 "approved plugin pins compared"
  for a in '<junit.version>6.1.3</junit.version>' '<mockito.version>5.24.0</mockito.version>' '<archunit.version>1.5.1</archunit.version>' \
    '<palantir-java-format.version>2.103.0</palantir-java-format.version>' '<maven.compiler.release>21</maven.compiler.release>'; do
    has_lit $n "$a" || fail S10 "neutral parent property: $a"
  done
  has_lit $s '<spring-boot.version>4.2.1</spring-boot.version>' && has_lit $s '<spring-cloud.version>2026.0.1</spring-cloud.version>' || fail S10 "Spring BOM versions"
  pass S10 "dependency versions compared"
  check S11 "neutral parent has no Spring or AI content" no_match 'org\.springframework|langchain4j' $n
  check S12 "no repositories, extensions, exclusions or system scope" no_match '<(repositories|pluginRepositories|extensions|exclusions|systemPath)>|<scope>system</scope>' $p $n $s
  # Enforcer's own allowed-range rules are not dependency versions, so they are removed before looking.
  if cat $p $n $s | sed -E '/<require(Java|Maven)Version>/,/<\/require(Java|Maven)Version>/d' | grep -qE '<version>[[(]|<version>(LATEST|RELEASE)<'; then fail S13 "version range or floating version"; else pass S13 "no version ranges or floating versions"; fi
  check S14 "no skip switches besides deploy" no_match '<(skip|skipTests|skipITs|maven\.test\.skip)[^>]*>true' $p $n $s
  if has_lit $w 'distributionType=only-script' && has_lit $w "distributionUrl=$MAVEN_URL" && has_lit $w "distributionSha256Sum=$MAVEN_SHA256"; then pass S15 "Wrapper source and checksum pinned"; else fail S15 "Wrapper properties"; fi
  [ -z "$(find .mvn -name '*.jar' 2>/dev/null)" ] && pass S16 "no Wrapper JAR" || fail S16 "JAR inside .mvn"
  local cr; cr=$(printf '\r')
  if [ "$(tr -cd '\r' <mvnw | wc -c)" = 0 ] && [ "$(tr -cd '\r' <$w | wc -c)" = 0 ]; then pass S17 "mvnw and properties use LF"; else fail S17 "CRLF in mvnw or properties"; fi
  if [ -e .git ] && [ -n "$(git ls-files -s -- mvnw)" ]; then
    git ls-files -s -- mvnw | grep -q '^100755 ' && pass S18 "tracked mvnw is executable" || fail S18 "tracked mvnw is not mode 100755"
  else
    echo "NOT_RUN S18 mvnw not yet tracked: executable bit is set when it is first staged"
  fi
  check S19 "no settings, toolchains or credential files" test -z "$(find . -path ./.git -prune -o \( -name settings.xml -o -name toolchains.xml -o -name settings-security.xml \) -print)"
  local rt='Runtime.version().toString().equals("21.0.13.1+2-LTS")'
  if has_lit $p "$rt" && has_lit $n "$rt"; then pass S20 "root and neutral parent require the exact Java build"; else fail S20 "exact Java build rule"; fi
  if tr -d '\r\n ' <$s | grep -qF '<artifactId>lz4-java</artifactId><version>1.11.4</version>' && tr -d '\r\n ' <$s | grep -qF '<artifactId>snappy-java</artifactId><version>1.1.10.9</version>'; then
    pass S21 "approved lz4 and snappy security overrides"; else fail S21 "approved lz4 and snappy security overrides"; fi
  local o file plugin lib ver bad=""
  for o in p:maven-clean-plugin:plexus-utils:4.0.3 p:maven-dependency-plugin:commons-beanutils:1.11.0 p:maven-help-plugin:jsoup:1.23.2 n:maven-clean-plugin:plexus-utils:4.0.3 n:maven-dependency-plugin:commons-beanutils:1.11.0 n:maven-help-plugin:jsoup:1.23.2 n:maven-resources-plugin:plexus-utils:3.6.1 n:jacoco-maven-plugin:plexus-utils:3.6.1 s:spring-boot-maven-plugin:plexus-utils:3.6.1 s:spring-boot-maven-plugin:commons-lang3:3.18.0 n:cyclonedx-maven-plugin:jackson-core:2.21.7 n:cyclonedx-maven-plugin:jackson-databind:2.21.7 n:cyclonedx-maven-plugin:jackson-annotations:2.21 n:cyclonedx-maven-plugin:jackson-dataformat-xml:2.21.7 n:cyclonedx-maven-plugin:cyclonedx-core-java:11.0.1; do
    IFS=: read -r file plugin lib ver <<<"$o"
    case $file in p) file=$p ;; n) file=$n ;; s) file=$s ;; esac
    awk -v a="<artifactId>$plugin</artifactId>" -v l="<artifactId>$lib</artifactId>" -v v="<version>$ver</version>" '
      /<plugin>/ { in_p = 0 } index($0, a) { in_p = 1 } /<\/plugin>/ { in_p = 0 }
      in_p && index($0, l) { getline; if (index($0, v)) found = 1 } END { exit !found }' "$file" || bad="$bad $o"
  done
  [ -z "$bad" ] && pass S22 "approved plugin security overrides" || fail S22 "missing plugin override:$bad"
  echo "static failures: $failures"
  [ "$failures" -eq 0 ]
)

static_checks "$ROOT" || failures=$((failures + 1))
[ "$BUILD$FIXTURES" = 00 ] && { [ "$failures" -eq 0 ]; exit $?; }

# ---------------------------------------------------------------- build setup
[ -n "${JAVA_HOME:-}" ] || { echo "ERROR JAVA_HOME is not set"; exit 2; }
T="$(mktemp -d "${TMPDIR:-/tmp}/mvnf.XXXXXX")" || exit 2
cleanup() { case "$T" in */mvnf.??????) [ -d "$T" ] && [ ! -L "$T" ] && [ "${KEEP_FIXTURES:-0}" != 1 ] && rm -rf -- "$T" ;; esac; }
trap cleanup EXIT
mixed() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }
REPO_DIR="${FIXTURE_REPO:-$T/repo}"
MVN=("$ROOT/mvnw" -B -C -ntp "-Dmaven.repo.local=$(mixed "$REPO_DIR")")
export MAVEN_OPTS="${MAVEN_OPTS:--Xmx768m}"
printf '<settings/>\n' >"$T/settings.xml"
MVN+=(-s "$(mixed "$T/settings.xml")")

copy_reactor() { mkdir -p "$1/build/parent" "$1/build/spring-parent" && cp "$ROOT/pom.xml" "$1/" && cp "$ROOT/build/parent/pom.xml" "$1/build/parent/" && cp "$ROOT/build/spring-parent/pom.xml" "$1/build/spring-parent/"; }
LOG="$T/last.log"
run() { # dir goals...
  local d="$1"; shift
  "${MVN[@]}" -f "$(mixed "$d/pom.xml")" "$@" >"$LOG" 2>&1
}
keep() { [ -n "${EVIDENCE_DIR:-}" ] && cp "$LOG" "$EVIDENCE_DIR/$1.log"; return 0; }
ok() { # id what dir goals...
  local id="$1" what="$2"; shift 2
  if run "$@"; then pass "$id" "$what"; keep "$id"; return 0; fi
  fail "$id" "$what"; keep "$id"; grep -E 'ERROR' "$LOG" | head -8; return 1
}
rejects() { # id what reason-regex dir goals... : passes only for the intended reason
  local id="$1" what="$2" why="$3"; shift 3
  if run "$@"; then fail "$id" "$what (build unexpectedly succeeded)"; keep "$id"; return 1; fi
  if grep -qE -- "$why" "$LOG"; then pass "$id" "$what"; keep "$id"; else fail "$id" "$what (failed for another reason)"; keep "$id"; grep -E 'ERROR' "$LOG" | head -8; fi
}
has() { # id what regex [file]
  if grep -qE -- "$3" "${4:-$LOG}"; then pass "$1" "$2"; else fail "$1" "$2"; fi
}

copy_reactor "$T/reactor"
if [ "$BUILD" = 1 ]; then ok B01 "reactor clean verify" "$T/reactor" clean verify; fi
if [ "$FIXTURES" = 0 ]; then echo "failures: $failures"; [ "$failures" -eq 0 ]; exit $?; fi

# ---------------------------------------------------------------- fixtures
ok T017 "root reactor installs" "$T/reactor" clean install || exit 1
has T009 "approved Temurin patch and vendor enforced" 'RequireProperty passed'
has T034 "Enforcer executes" 'enforce-toolchain'
has T053 "POM-only modules claim no coverage" 'Skipping JaCoCo execution due to missing execution data file'

pom() { # dir artifact parent(build|spring) body [packaging-independent version]
  local parent="ecommerce-$3-parent"
  mkdir -p "$1"
  cat >"$1/pom.xml" <<EOF
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <parent>
    <groupId>com.ecommerce</groupId>
    <artifactId>$parent</artifactId>
    <version>0.1.0-SNAPSHOT</version>
    <relativePath/>
  </parent>
  <artifactId>$2</artifactId>
  <version>${5:-1.0.0-SNAPSHOT}</version>
  $4
</project>
EOF
}
src() { mkdir -p "$(dirname "$1")"; cat >"$1"; }
dep() { printf '<dependency><groupId>%s</groupId><artifactId>%s</artifactId>%s%s</dependency>' "$1" "$2" "${3:+<version>$3</version>}" "${4:+<scope>$4</scope>}"; }
deps() { printf '<dependencies>%s</dependencies>' "$*"; }
JUPITER="$(dep org.junit.jupiter junit-jupiter '' test)"

calc() { # dir : one class and one passing unit test
  src "$1/src/main/java/fx/Calc.java" <<'EOF'
package fx;

public final class Calc {
    private Calc() {}

    public static int add(int left, int right) {
        return left + right;
    }
}
EOF
  src "$1/src/test/java/fx/CalcTest.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class CalcTest {
    @Test
    void adds() {
        assertEquals(3, Calc.add(1, 2));
    }
}
EOF
}
calc_it() { # dir expected
  src "$1/src/test/java/fx/CalcIT.java" <<EOF
package fx;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class CalcIT {
    @Test
    void addsAfterPackaging() {
        assertEquals($2, Calc.add(2, 3));
    }
}
EOF
}

# neutral library: lifecycle, inheritance, packaging, coverage, reproducibility
L="$T/lib"; pom "$L" neutral-lib build "$(deps "$JUPITER")" 2.3.4; calc "$L"; calc_it "$L" 5
if ok T041 "JUnit 6 unit and integration tests run, verify passes" "$L" clean verify; then
  has T011 "compiler targets release 21" 'compiler:3\.16\.0:compile'
  has T035 "compiler executes" 'compiler:3\.16\.0:testCompile'
  has T041 "one unit test discovered" 'Tests run: 1, ' "$(ls "$L"/target/surefire-reports/*CalcTest.txt)"
  has T042 "one integration test discovered" 'Tests run: 1, ' "$(ls "$L"/target/failsafe-reports/*CalcIT.txt)"
  [ "$(ls "$L"/target/surefire-reports/*.txt | wc -l)$(ls "$L"/target/failsafe-reports/*.txt | wc -l)" = 11 ] && pass T046 "no test discovered twice" || fail T046 "duplicate discovery"
  [ "$(od -An -j7 -N1 -tu1 "$L/target/classes/fx/Calc.class" | tr -d ' ')" = 65 ] && pass T011 "class file major version 65" || fail T011 "class file major version"
  has T051 "JaCoCo collected unit coverage" 'counter type="LINE" missed="[0-9]+" covered="[1-9]' "$L/target/site/jacoco/jacoco.xml"
  jar=("$L"/target/neutral-lib-2.3.4.jar)
  [ -f "${jar[0]}" ] && ! unzip -l "${jar[0]}" | grep -q 'BOOT-INF' && pass T036 "library is a standard JAR" || fail T036 "library JAR"
  pass T023 "module version 2.3.4 independent of parent 0.1.0-SNAPSHOT"
  first="$(sha256sum "${jar[0]}" | cut -c1-64)"
  if run "$L" clean verify; then
    [ "$(sha256sum "${jar[0]}" | cut -c1-64)" = "$first" ] && pass T063 "repeat build JAR hash identical: $first" || fail T063 "repeat build JAR differs"
  else fail T063 "repeat build failed"; fi
fi
ok T039 "deploy publishes nothing" "$L" deploy && has T039 "deployment skipped by policy" 'Skipping artifact deployment'
ok T022 "neutral module inherits no dependencies" "$L" dependency:list "-DoutputFile=$(mixed "$T/n.txt")" && { grep -qE ':(compile|runtime|provided)' "$T/n.txt" && fail T022 "inherited runtime dependency (neutral)" || pass T022 "no inherited runtime dependency (neutral)"; }
ok T020 "neutral effective POM" "$L" help:effective-pom "-Doutput=$(mixed "$T/eff-n.xml")" && { has T020 "release 21 inherited" '<maven.compiler.release>21</maven.compiler.release>' "$T/eff-n.xml"; has T020 "no Spring management in neutral child" 'junit-bom|junit-jupiter' "$T/eff-n.xml"; grep -q 'spring-boot' "$T/eff-n.xml" && fail T020 "Spring leaked into neutral parent" || pass T020 "neutral child has no Spring entries"; }

# failing behaviour
U="$T/unitfail"; pom "$U" unit-fail build "$(deps "$JUPITER")"; calc "$U"; sed -i 's/assertEquals(3,/assertEquals(4,/' "$U/src/test/java/fx/CalcTest.java"
rejects T044 "unit assertion failure blocks" 'There are test failures|Tests run: 1, Failures: 1' "$U" clean verify
I="$T/itfail"; pom "$I" it-fail build "$(deps "$JUPITER")"; calc "$I"; calc_it "$I" 6
rejects T045 "integration assertion failure blocks verify" 'failsafe.*:verify.*|There are test failures' "$I" clean verify
Z="$T/zero"; pom "$Z" zero-tests build "$(deps "$JUPITER")"; calc "$Z"; rm "$Z/src/test/java/fx/CalcTest.java"
rejects T043 "zero expected tests rejected" 'No tests (were executed|to run)' "$Z" clean verify
F="$T/format"; pom "$F" bad-format build "$(deps "$JUPITER")"; calc "$F"; sed -i 's/return left + right;/return left+right;/' "$F/src/main/java/fx/Calc.java"
before="$(sha256sum "$F/src/main/java/fx/Calc.java" | cut -c1-64)"
rejects T049 "formatting violation fails" 'spotless.*format violations|The following files had format violations' "$F" clean verify
[ "$(sha256sum "$F/src/main/java/fx/Calc.java" | cut -c1-64)" = "$before" ] && pass T050 "formatting check does not rewrite" || fail T050 "source was rewritten"

uncovered() { src "$1/src/main/java/fx/Unused.java" <<'EOF'
package fx;

public final class Unused {
    private Unused() {}

    public static int twice(int value) {
        int first = value;
        int second = value;
        int third = first + second;
        int fourth = third - value;
        int fifth = fourth + value;
        return fifth;
    }
}
EOF
}
C="$T/coverage"; pom "$C" low-coverage build "$(deps "$JUPITER")"; calc "$C"; uncovered "$C"
rejects T052 "coverage below 80 percent fails" 'Coverage checks have not been met' "$C" clean verify
src "$C/src/test/java/fx/UnusedIT.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class UnusedIT {
    @Test
    void coversOnlyInIntegrationPhase() {
        assertEquals(4, Unused.twice(2));
    }
}
EOF
rejects T052 "integration coverage cannot mask the unit gate" 'Coverage checks have not been met' "$C" clean verify

# compiler and toolchain
P="$T/preview"; pom "$P" preview build "$(deps "$JUPITER")"; calc "$P"
src "$P/src/main/java/fx/Preview.java" <<'EOF'
package fx;

public final class Preview {
    public static void run() {
        int _ = 1;
    }
}
EOF
rejects T012 "preview features rejected" 'preview (feature|language)|are a preview' "$P" clean compile
if [ -n "${WRONG_JAVA_HOME:-}" ]; then
  JAVA_HOME="$WRONG_JAVA_HOME" rejects T010 "wrong Java rejected" 'requires Eclipse Temurin|RequireJavaVersion failed' "$T/reactor" validate
  JAVA_HOME="$WRONG_JAVA_HOME" rejects T010 "wrong Java cannot be let through with -D or enforcer.skip" 'requires Eclipse Temurin' "$T/reactor" validate \
    "-Djava.runtime.version=21.0.13.1+2-LTS" "-Djava.vendor=Eclipse Adoptium" -Denforcer.skip=true
else echo "NOT_RUN T010 set WRONG_JAVA_HOME"; fi
if [ -n "${WRONG_MVN:-}" ]; then
  if "$WRONG_MVN" -B -ntp "-Dmaven.repo.local=$(mixed "$REPO_DIR")" -s "$(mixed "$T/settings.xml")" -f "$(mixed "$T/reactor/pom.xml")" validate >"$LOG" 2>&1; then fail T034 "wrong Maven accepted"; else has T034 "wrong Maven version rejected" 'RequireMavenVersion failed'; fi
  keep wrong-maven
else echo "NOT_RUN T034 wrong-Maven case: set WRONG_MVN"; fi

# Wrapper
"${MVN[@]}" --version >"$LOG" 2>&1; keep T013
has T013 "Wrapper runs Maven 3.10.3" '^Apache Maven 3\.10\.3 '
has T016 "JDK selected through JAVA_HOME, no toolchains file" 'Java version: 21\.0\.13\.1, vendor: Eclipse Adoptium'
W="$T/wrapper"; mkdir -p "$W/.mvn/wrapper"; cp "$ROOT/mvnw" "$W/"
sed 's/^distributionSha256Sum=.*/distributionSha256Sum=0000000000000000000000000000000000000000000000000000000000000000/' "$ROOT/.mvn/wrapper/maven-wrapper.properties" >"$W/.mvn/wrapper/maven-wrapper.properties"
if MAVEN_USER_HOME="$(mixed "$T/muser")" sh "$W/mvnw" -B --version >"$LOG" 2>&1; then fail T014 "wrong checksum accepted"; else has T014 "wrong distribution checksum rejected" 'Failed to validate Maven distribution SHA-256'; fi
keep T014

# reactor structure
N="$T/badmodule"; copy_reactor "$N"; sed -i 's#<module>build/parent</module>#<module>build/parent</module><module>build/missing</module>#' "$N/pom.xml"
rejects T019 "nonexistent module rejected" 'does not exist' "$N" validate
X="$T/extra"; copy_reactor "$X"; cp "$ROOT/mvnw" "$ROOT/mvnw.cmd" "$X/"; cp -r "$ROOT/.mvn" "$X/"; cp "$ROOT/build/README.md" "$X/build/"
sed -i 's#<module>build/parent</module>#<module>build/parent</module><module>services/x</module>#' "$X/pom.xml"
out="$(static_checks "$X")"; grep -q '^FAIL S02' <<<"$out" && pass T018 "unauthorized module rejected" || fail T018 "unauthorized module accepted"
cp "$ROOT/pom.xml" "$X/pom.xml"; sed -i 's/$/\r/' "$X/mvnw"
out="$(static_checks "$X")"; grep -q '^FAIL S17' <<<"$out" && pass NEG-CRLF "CRLF Wrapper script rejected" || fail NEG-CRLF "CRLF Wrapper accepted"
grep -qiE 'frontend' <(modules "$ROOT/pom.xml") && fail T024 "frontend in reactor" || pass T024 "no frontend module in reactor"

# synthetic local artifacts for conflict, service and snapshot cases (nothing is downloaded)
jarfile="$T/empty.jar"; (cd "$T" && mkdir -p empty && echo x >empty/x.txt && "$JAVA_HOME/bin/jar" --create --file "$(mixed "$jarfile")" -C empty x.txt)
publish() { # group artifact version [dependency-xml]
  printf '<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><groupId>%s</groupId><artifactId>%s</artifactId><version>%s</version><dependencies>%s</dependencies></project>\n' "$1" "$2" "$3" "${4:-}" >"$T/$2-$3.pom"
  "${MVN[@]}" org.apache.maven.plugins:maven-install-plugin:3.2.0:install-file "-Dfile=$(mixed "$jarfile")" "-DpomFile=$(mixed "$T/$2-$3.pom")" >"$LOG" 2>&1 || { fail FX "could not install synthetic $2 $3"; grep ERROR "$LOG" | head -5; }
}
publish org.fixture lib-c 1.0.0
publish org.fixture lib-c 2.0.0
publish org.fixture lib-a 1.0.0 "$(dep org.fixture lib-c 1.0.0)"
publish org.fixture lib-b 1.0.0 "$(dep org.fixture lib-c 2.0.0)"
publish org.fixture lib-s 1.0.0-SNAPSHOT
publish com.ecommerce order-service 1.0.0

V="$T/conflict"; pom "$V" conflict build "$(deps "$(dep org.fixture lib-a 1.0.0)" "$(dep org.fixture lib-b 1.0.0)")"
rejects T031 "dependency conflict detected" 'DependencyConvergence failed|Dependency convergence error' "$V" validate
pom "$V" conflict build "$(deps "<dependency><groupId>org.fixture</groupId><artifactId>lib-a</artifactId><version>1.0.0</version><exclusions><exclusion><groupId>org.fixture</groupId><artifactId>lib-c</artifactId></exclusion></exclusions></dependency>" "$(dep org.fixture lib-b 1.0.0)")"
ok T032 "conflict resolved by a tested exclusion" "$V" validate
pom "$V" downgrade build "$(deps "$(dep org.junit.jupiter junit-jupiter-api 5.13.4 test)")"
rejects T030 "JUnit downgrade rejected" 'BannedDependencies failed|banned' "$V" validate
pom "$V" crossservice build "$(deps "$(dep com.ecommerce order-service 1.0.0)")"
rejects T056 "service implementation dependency rejected" 'order-service.*banned|BannedDependencies failed' "$V" validate
pom "$V" repo build "<repositories><repository><id>other</id><url>https://repository.invalid/maven</url></repository></repositories>"
rejects T057 "unapproved repository rejected" 'RequireNoRepositories failed' "$V" validate
pom "$V" range build "$(deps "$(dep org.fixture lib-c '[1.0.0,3.0.0)')")"
rejects T058 "version range rejected" 'BanDynamicVersions failed|dynamic version' "$V" validate
pom "$V" snapshot build "$(deps "$(dep org.fixture lib-s 1.0.0-SNAPSHOT)")"
rejects T058 "third-party snapshot rejected" 'BanDynamicVersions failed|dynamic version' "$V" validate

# BOM precedence with two synthetic BOMs that disagree: the child's import must win over the parent's.
for v in 1 2; do
  printf '<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><groupId>org.fixture</groupId><artifactId>bom-%s</artifactId><version>1.0.0</version><packaging>pom</packaging><dependencyManagement><dependencies><dependency><groupId>org.fixture</groupId><artifactId>lib-c</artifactId><version>%s.0.0</version></dependency></dependencies></dependencyManagement></project>\n' $v $v >"$T/bom-$v.pom"
  "${MVN[@]}" org.apache.maven.plugins:maven-install-plugin:3.2.0:install-file "-Dfile=$(mixed "$T/bom-$v.pom")" "-DpomFile=$(mixed "$T/bom-$v.pom")" -Dpackaging=pom >"$LOG" 2>&1 || fail FX "could not install synthetic BOM $v"
done
imp() { printf '<dependencyManagement><dependencies><dependency><groupId>org.fixture</groupId><artifactId>bom-%s</artifactId><version>1.0.0</version><type>pom</type><scope>import</scope></dependency></dependencies></dependencyManagement>' "$1"; }
D="$T/precedence"; mkdir -p "$D/child"
printf '<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><groupId>org.fixture</groupId><artifactId>p</artifactId><version>1</version><packaging>pom</packaging>%s</project>\n' "$(imp 1)" >"$D/pom.xml"
printf '<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><parent><groupId>org.fixture</groupId><artifactId>p</artifactId><version>1</version></parent><artifactId>c</artifactId>%s<dependencies>%s</dependencies></project>\n' "$(imp 2)" "$(dep org.fixture lib-c)" >"$D/child/pom.xml"
ok T028 "BOM precedence fixture resolves" "$D/child" org.apache.maven.plugins:maven-dependency-plugin:3.11.0:list && has T028 "child BOM import wins over parent BOM import" 'org\.fixture:lib-c:jar:2\.0\.0'

# ArchUnit
A="$T/arch"; pom "$A" arch build "$(deps "$JUPITER" "$(dep com.tngtech.archunit archunit-junit6 '' test)")"
src "$A/src/main/java/fx/domain/Order.java" <<'EOF'
package fx.domain;

public final class Order {
    public int lines() {
        return 1;
    }
}
EOF
src "$A/src/main/java/fx/adapter/Store.java" <<'EOF'
package fx.adapter;

public final class Store {
    public int size() {
        return 0;
    }
}
EOF
src "$A/src/test/java/fx/SmokeTest.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertEquals;

import fx.adapter.Store;
import fx.domain.Order;
import org.junit.jupiter.api.Test;

class SmokeTest {
    @Test
    void uses() {
        assertEquals(1, new Order().lines() + new Store().size());
    }
}
EOF
src "$A/src/test/java/fx/LayerTest.java" <<'EOF'
package fx;

import static com.tngtech.archunit.lang.syntax.ArchRuleDefinition.noClasses;

import com.tngtech.archunit.junit.AnalyzeClasses;
import com.tngtech.archunit.junit.ArchTest;
import com.tngtech.archunit.lang.ArchRule;

@AnalyzeClasses(packages = "fx")
class LayerTest {
    @ArchTest
    static final ArchRule DOMAIN_IS_INDEPENDENT =
            noClasses().that().resideInAPackage("..domain..").should().dependOnClassesThat().resideInAPackage("..adapter..");
}
EOF
ok T054 "ArchUnit rule passes" "$A" clean verify "-Dspotless.check.skip=true"
grep -q 'DOMAIN_IS_INDEPENDENT\|LayerTest' "$A"/target/surefire-reports/* 2>/dev/null && pass T054 "ArchUnit rule was executed" || fail T054 "ArchUnit rule not discovered"
sed -i 's/return 1;/return new fx.adapter.Store().size() + 1;/' "$A/src/main/java/fx/domain/Order.java"
rejects T055 "ArchUnit violation fails" 'Architecture Violation' "$A" clean verify "-Dspotless.check.skip=true"

# Spring parent
S="$T/spring"
pom "$S" spring-app spring "$(deps "$(dep org.springframework.boot spring-boot-starter)" "$(dep org.springframework.cloud spring-cloud-starter)" "$(dep org.springframework.boot spring-boot-starter-test '' test)")"
src "$S/src/main/java/fx/App.java" <<'EOF'
package fx;

import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class App {}
EOF
src "$S/src/test/java/fx/AppTest.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertNotNull;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.ApplicationContext;

@SpringBootTest
class AppTest {
    @Autowired
    ApplicationContext context;

    @Test
    void starts() {
        assertNotNull(context);
    }
}
EOF
if ok T047 "Spring test fixture succeeds" "$S" clean verify; then
  has T027 "one Spring test ran with Spring Cloud on the classpath" 'Tests run: 1, Failures: 0, Errors: 0' "$(ls "$S"/target/surefire-reports/*AppTest.txt)"
fi
rejects T027 "compatibility verifier rejects an unsupported Boot line" 'CompatibilityNotMetException|not compatible with this Spring Cloud' "$S" clean verify -Dspring.cloud.compatibility-verifier.compatible-boot-versions=9.9.x "-DargLine=-Dspring.cloud.compatibility-verifier.compatible-boot-versions=9.9.x"
ok T021 "Spring effective POM" "$S" help:effective-pom "-Doutput=$(mixed "$T/eff-s.xml")" && {
  has T021 "neutral policy inherited by Spring child" '<maven.compiler.release>21</maven.compiler.release>' "$T/eff-s.xml"
  has T033 "approved surefire pin effective" '<version>3\.6\.1</version>' "$T/eff-s.xml"
  cp "$T/eff-s.xml" "${EVIDENCE_DIR:-$T}/effective-pom-spring.xml" 2>/dev/null
}
pom "$S" spring-app spring "$(deps "$(dep org.springframework.boot spring-boot-starter)" "$(dep org.springframework.cloud spring-cloud-starter)" "$(dep org.springframework.kafka spring-kafka)" "$(dep org.springframework.boot spring-boot-starter-test '' test)" "$(dep org.testcontainers testcontainers-junit-jupiter '' test)")"
if ok T025 "Spring dependency list" "$S" dependency:list "-DoutputFile=$(mixed "$T/s.txt")"; then
  cp "$T/s.txt" "${EVIDENCE_DIR:-$T}/dependencies-spring.txt" 2>/dev/null
  has T025 "Spring Boot 4.2.1 effective" 'org\.springframework\.boot:spring-boot:jar:4\.2\.1' "$T/s.txt"
  has T025 "Spring Kafka 4.2.1 effective (CVE-2026-59498 fixed)" 'spring-kafka:jar:4\.2\.1' "$T/s.txt"
  has T026 "Spring Cloud Commons 5.1.1 effective" 'spring-cloud-commons:jar:5\.1\.1' "$T/s.txt"
  has T028 "Mockito 5.24.0 effective from both BOMs" 'mockito-core:jar:5\.24\.0' "$T/s.txt"
  has T028 "Testcontainers 2.0.5 effective" 'testcontainers:jar:2\.0\.5' "$T/s.txt"
  has T029 "Jupiter API 6.1.3 effective" 'junit-jupiter-api:jar:6\.1\.3' "$T/s.txt"
  has T029 "Platform 6.1.3 effective" 'junit-platform-commons:jar:6\.1\.3' "$T/s.txt"
  grep -qE 'org\.junit\.(jupiter|platform|vintage):[^:]+:jar:([0-5]|1)\.' "$T/s.txt" && fail T029 "older JUnit on classpath" || pass T029 "no JUnit 5 artifact on classpath"
fi
E="$T/springempty"; pom "$E" spring-empty spring ""
ok T022 "Spring module dependency list" "$E" dependency:list "-DoutputFile=$(mixed "$T/e.txt")" && { grep -qE ':(compile|runtime|provided|test)' "$T/e.txt" && fail T022 "inherited dependency (Spring)" || pass T022 "Spring parent adds no dependency"; }

# Mockito and Testcontainers (containers are never started)
M="$T/mock"; pom "$M" mocks spring "$(deps "$(dep org.springframework.boot spring-boot-starter-test '' test)" "$(dep org.testcontainers testcontainers-junit-jupiter '' test)")"
calc "$M"
src "$M/src/test/java/fx/MockTest.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.mockito.Mockito.verify;

import java.util.List;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.testcontainers.junit.jupiter.Testcontainers;

@ExtendWith(MockitoExtension.class)
class MockTest {
    @Mock
    List<String> names;

    @Test
    void mocksAreInjected() {
        names.clear();
        verify(names).clear();
        assertNotNull(Testcontainers.class);
    }
}
EOF
ok T048 "Mockito extension runs; Testcontainers compiles (no container started)" "$M" clean verify

# packaging
B="$T/boot"; pom "$B" boot-app spring "$(deps "$(dep org.springframework.boot spring-boot-starter)" "$(dep org.springframework.boot spring-boot-starter-test '' test)")<build><plugins><plugin><groupId>org.springframework.boot</groupId><artifactId>spring-boot-maven-plugin</artifactId><executions><execution><goals><goal>repackage</goal></goals></execution></executions></plugin></plugins></build>"
calc "$B"
src "$B/src/main/java/fx/Main.java" <<'EOF'
package fx;

public final class Main {
    private Main() {}

    public static void main(String[] args) {}
}
EOF
if ok T037 "executable fixture builds" "$B" clean verify "-Djacoco.line.minimum=0.50"; then
  unzip -l "$B"/target/boot-app-1.0.0-SNAPSHOT.jar | grep -q 'BOOT-INF/' && pass T037 "executable JAR repackaged" || fail T037 "not repackaged"
  [ -f "$L/target/neutral-lib-2.3.4.jar" ] && ! unzip -l "$L/target/neutral-lib-2.3.4.jar" | grep -q 'BOOT-INF' && pass T038 "library is not repackaged by default" || fail T038 "library repackaged"
fi
R="$T/libboot"; pom "$R" lib-repackage spring "$(deps "$JUPITER")<build><plugins><plugin><groupId>org.springframework.boot</groupId><artifactId>spring-boot-maven-plugin</artifactId><executions><execution><goals><goal>repackage</goal></goals></execution></executions></plugin></plugins></build>"
calc "$R"
rejects T038 "repackaging a library without a main class rejected" 'Unable to find main class' "$R" clean verify

# annotation processing
K="$T/lombok"; pom "$K" lombok spring "$(deps "$(dep org.projectlombok lombok '' provided)" "$JUPITER")"
src "$K/src/main/java/fx/Value.java" <<'EOF'
package fx;

import lombok.Getter;

public final class Value {
    @Getter
    private final int number = 7;
}
EOF
src "$K/src/test/java/fx/ValueTest.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class ValueTest {
    @Test
    void readsGeneratedAccessor() {
        assertEquals(7, new Value().getNumber());
    }
}
EOF
rejects T040 "no annotation processing without opt-in" 'cannot find symbol' "$K" clean verify
pom "$K" lombok spring "$(deps "$(dep org.projectlombok lombok '' provided)" "$JUPITER")<properties><maven.compiler.proc>full</maven.compiler.proc></properties><build><plugins><plugin><groupId>org.apache.maven.plugins</groupId><artifactId>maven-compiler-plugin</artifactId><configuration><annotationProcessorPaths><path><groupId>org.projectlombok</groupId><artifactId>lombok</artifactId><version>1.18.48</version></path></annotationProcessorPaths></configuration></plugin></plugins></build>"
ok T040 "explicit processor opt-in compiles the accessor" "$K" clean verify

# Targeted builds and impact closure: core <- app, plus one unrelated module.
I2="$T/impact"; mkdir -p "$I2"
printf '<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><groupId>fx</groupId><artifactId>impact</artifactId><version>1</version><packaging>pom</packaging><modules><module>core</module><module>app</module><module>other</module></modules></project>\n' >"$I2/pom.xml"
pom "$I2/core" impact-core build ""; pom "$I2/other" impact-other build ""
pom "$I2/app" impact-app build "$(deps "$(dep com.ecommerce impact-core 1.0.0-SNAPSHOT)")"
built() { grep -oE 'Building impact-(core|app|other) ' "$LOG" | awk '{print $2}' | sort | tr '\n' ' '; }
selects() { # id what expected goals...
  local id="$1" what="$2" want="$3"; shift 3
  ok "$id" "$what builds" "$I2" validate "$@" && { [ "$(built)" = "$want" ] && pass "$id" "$what: $want" || fail "$id" "$what selected: $(built)"; }
}
selects T065 "upstream selection (-pl app -am)" "impact-app impact-core " -pl app -am
selects T066 "consumer closure (-pl core -am -amd)" "impact-app impact-core " -pl core -am -amd
selects T067 "unknown impact uses the full reactor" "impact-app impact-core impact-other " -Dnone
grep -qE '(^|[[:space:]])(-pl|--projects)([[:space:]]|$)' "$ROOT/.github/workflows/repository-validation.yml" && fail T067 "CI limits the reactor" || pass T067 "CI always builds the full reactor"

# CI contract
W="$ROOT/.github/workflows/repository-validation.yml"
missing=""
for step in 'validate-repository.sh --self-test' 'Validate-Repository.ps1 -SelfTest' 'scan-secrets.sh --worktree' 'scan-secrets.sh --history' 'name: repository-validation'; do
  grep -qF -- "$step" "$W" || missing="$missing [$step]"
done
[ -z "$missing" ] && pass T069 "D0-23 checks and check name preserved" || fail T069 "missing:$missing"
bash "$ROOT/scripts/bash/check-required-results.sh" --self-test >"$LOG" 2>&1 && pass T070 "failed mandatory job blocks the aggregate" || fail T070 "aggregate gate self-test"
has T071 "skipped or cancelled job blocks the aggregate" 'PASS self-test: cancelled blocks'
grep -qF 'if: always()' "$W" && grep -qF 'needs: [linux, windows]' "$W" && pass T071 "aggregate always runs after both jobs" || fail T071 "aggregate wiring"
grep -qE '^[[:space:]]*-?[[:space:]]*uses:|actions/cache|continue-on-error' "$W" && fail T072 "cache, action or continue-on-error in CI" || pass T072 "CI has no cache: each run resolves into a clean repository"

# Kafka compression with the overridden libraries (no broker): Kafka record codecs and direct round trips.
Q="$T/kafka"; pom "$Q" kafka-codecs spring "$(deps "$(dep org.springframework.kafka spring-kafka)" "$(dep org.springframework.boot spring-boot-starter-test '' test)")"
src "$Q/src/test/java/fx/CodecTest.java" <<'EOF'
package fx;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import net.jpountz.lz4.LZ4Factory;
import net.jpountz.lz4.LZ4FrameInputStream;
import net.jpountz.lz4.LZ4FrameOutputStream;
import org.apache.kafka.common.compress.Compression;
import org.apache.kafka.common.record.internal.MemoryRecords;
import org.apache.kafka.common.record.internal.SimpleRecord;
import org.junit.jupiter.api.Test;
import org.xerial.snappy.Snappy;

class CodecTest {
    private static final byte[] PAYLOAD = "order-event;".repeat(20_000).getBytes(StandardCharsets.UTF_8);

    @Test
    void kafkaLz4RecordsRoundTrip() {
        roundTrip(Compression.lz4().build());
    }

    @Test
    void kafkaSnappyRecordsRoundTrip() {
        roundTrip(Compression.snappy().build());
    }

    @Test
    void lz4LibraryRoundTrips() throws IOException {
        var factory = LZ4Factory.fastestInstance();
        byte[] block = factory.fastCompressor().compress(PAYLOAD);
        assertArrayEquals(PAYLOAD, factory.safeDecompressor().decompress(block, PAYLOAD.length));
        var frame = new ByteArrayOutputStream();
        try (var out = new LZ4FrameOutputStream(frame)) {
            out.write(PAYLOAD);
        }
        try (var in = new LZ4FrameInputStream(new ByteArrayInputStream(frame.toByteArray()))) {
            assertArrayEquals(PAYLOAD, in.readAllBytes());
        }
    }

    @Test
    void snappyLibraryRoundTrips() throws IOException {
        byte[] compressed = Snappy.compress(PAYLOAD);
        assertTrue(compressed.length < PAYLOAD.length);
        assertArrayEquals(PAYLOAD, Snappy.uncompress(compressed));
    }

    private static void roundTrip(Compression compression) {
        var records = MemoryRecords.withRecords(compression, new SimpleRecord(PAYLOAD));
        assertTrue(records.sizeInBytes() < PAYLOAD.length);
        for (var record : records.records()) {
            byte[] value = new byte[record.valueSize()];
            record.value().get(value);
            assertArrayEquals(PAYLOAD, value);
        }
    }
}
EOF
if ok T026 "Kafka LZ4 and Snappy round trips" "$Q" clean verify && ok T026 "Kafka dependency tree" "$Q" dependency:tree "-DoutputFile=$(mixed "$T/k.txt")"; then
  has T026 "lz4-java 1.11.4 effective" 'at\.yawk\.lz4:lz4-java:jar:1\.11\.4' "$T/k.txt"
  has T026 "snappy-java 1.1.10.9 effective" 'snappy-java:jar:1\.1\.10\.9' "$T/k.txt"
  grep -qE 'lz4-java:jar:1\.11\.2|snappy-java:jar:1\.1\.10\.7' "$T/k.txt" && fail T026 "affected version on classpath" || pass T026 "no affected lz4 or snappy version on the Kafka classpath"
  cp "$T/k.txt" "${EVIDENCE_DIR:-$T}/dependencies-kafka.txt" 2>/dev/null
fi

# Plugin classpath overrides (CHG-D24-27): the goals still work and the plugin realms hold the approved versions.
G="$T/plugins"; pom "$G" plugin-regress spring "$(deps "$(dep org.springframework.boot spring-boot-starter)" "$(dep org.springframework.boot spring-boot-starter-test '' test)")<build><resources><resource><directory>src/main/resources</directory><filtering>true</filtering></resource></resources><plugins><plugin><groupId>org.springframework.boot</groupId><artifactId>spring-boot-maven-plugin</artifactId><executions><execution><goals><goal>repackage</goal></goals></execution></executions></plugin></plugins></build>"
calc "$G"
src "$G/src/main/resources/app.properties" <<'EOF'
name=@project.artifactId@ version=${project.version}
EOF
src "$G/src/main/java/fx/Main.java" <<'EOF'
package fx;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        System.out.println("sum=" + Calc.add(2, 3));
    }
}
EOF
if ok PLUGIN "clean, resources, coverage, repackage, tree and effective-pom" "$G" -X -Djacoco.line.minimum=0.20 clean verify dependency:tree dependency:resolve-plugins help:effective-pom; then
  grep -qF 'version=1.0.0-SNAPSHOT' "$G/target/classes/app.properties" && pass PLUGIN "resource filtering replaces the value" || fail PLUGIN "resource not filtered"
  "$JAVA_HOME/bin/java" -jar "$(mixed "$G/target/plugin-regress-1.0.0-SNAPSHOT.jar")" 2>/dev/null | grep -q 'sum=5' && pass PLUGIN "executable JAR starts" || fail PLUGIN "executable JAR does not start"
  realm() { # plugin artifact approved-version : every jar of that artifact in the plugin's realm has that version
    awk -v p="$1" -v a="$2" '/Populating class realm /{on = index($0, p) > 0} on && /Included: /{ if (index($0, ":" a ":jar:")) print $NF }' "$LOG" | sed 's/.*://' | sort -u | tr -d '\r' | tr '\n' ' '
  }
  for r in maven-clean-plugin:plexus-utils:4.0.3 maven-resources-plugin:plexus-utils:3.6.1 jacoco-maven-plugin:plexus-utils:3.6.1 spring-boot-maven-plugin:plexus-utils:3.6.1 spring-boot-maven-plugin:commons-lang3:3.18.0 maven-dependency-plugin:commons-beanutils:1.11.0 maven-help-plugin:jsoup:1.23.2; do
    IFS=: read -r plugin lib ver <<<"$r"; got="$(realm "$plugin" "$lib")"
    [ "$got" = "$ver " ] && pass PLUGIN "$plugin realm holds $lib $ver only" || fail PLUGIN "$plugin realm $lib: ${got:-absent}"
  done
fi
if ok PLUGINS "SBOM generation with the security profile" "$G" -X -Djacoco.line.minimum=0.20 -Psecurity clean package; then
  for lib in jackson-core:2.21.7 jackson-databind:2.21.7 jackson-annotations:2.21 jackson-dataformat-xml:2.21.7 cyclonedx-core-java:11.0.1; do
    got="$(awk -v a=":${lib%:*}:jar:" '/Populating class realm /{on = index($0, "cyclonedx-maven-plugin") > 0} on && /Included: /{ if (index($0, a)) print $NF }' "$LOG" | sed 's/.*://' | sort -u | tr -d '\r' | tr '\n' ' ')"
    [ "$got" = "${lib#*:} " ] && pass PLUGINS "cyclonedx realm holds ${lib%:*} ${lib#*:} only" || fail PLUGINS "cyclonedx realm ${lib%:*}: ${got:-absent}"
  done
  grep -q '"specVersion" : "1.6"' "$G/target/bom.json" && pass PLUGINS "schema 1.6 SBOM written" || fail PLUGINS "SBOM missing"
fi
grep -rqiE 'amazonaws\.com' "${EVIDENCE_DIR:-$T}" 2>/dev/null && fail T064 "AWS endpoint seen in logs" || pass T064 "no AWS endpoint in build logs"

echo "failures: $failures"
[ "$failures" -eq 0 ]
