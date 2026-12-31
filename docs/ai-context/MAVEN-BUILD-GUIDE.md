# Maven build guide

Summary only; [ADR-232 to ADR-247](../architecture/adr/README.md) and the [build parents](../../build/README.md) are the references.

## Layout

| File | Role |
|---|---|
| `pom.xml` | Reactor: which modules build together. It is not a parent for modules |
| `build/parent/pom.xml` | Framework-neutral policy, inherited by libraries and the AI application |
| `build/spring-parent/pom.xml` | Adds the Spring Boot and Spring Cloud BOMs for Spring services |

A service declares `ecommerce-spring-parent` as its parent with a relative path to `build/spring-parent`. Parents add no dependency; each module declares what it uses.

## Setup

Use Eclipse Temurin 21.0.13.1+2 and set `JAVA_HOME` in your own session. Do not install Maven: use the Wrapper.

```sh
bash scripts/bash/install-toolchain.sh temurin <empty-directory>   # prints the verified JAVA_HOME
./mvnw --version
./mvnw clean verify
```

On Windows use `.\mvnw.cmd`.

## Conventions

| Topic | Rule |
|---|---|
| Unit tests | `*Test`, run by Surefire; a module with code needs at least one |
| Integration tests | `*IT`, run by Failsafe at `verify`; tag `infrastructure` and use `-Pintegration` when real backing services are needed |
| Coverage | JaCoCo, at least 80% lines from unit tests only |
| Format | Spotless with Palantir format; `spotless:apply` is for local use |
| Architecture | ArchUnit rules are ordinary tests |
| Versions | From the parents and BOMs. A child BOM import wins over the parent's |
| Lombok | Opt in per module with an annotation processor path; processing is off by default |

Managing a version (`dependencyManagement`) does not add a dependency. Plugin dependencies are separate: application version management never changes what a plugin loads.

## Targeted builds

`-pl <module> -am` builds a module and what it needs; `-amd` adds its consumers. CI always builds everything.

## Security

```sh
bash scripts/bash/install-toolchain.sh trivy <empty-directory>   # needs gh and GH_TOKEN
pwsh -File scripts/powershell/Test-SupplyChain.ps1 -Trivy <trivy-binary> -SelfTest
pwsh -File scripts/powershell/Test-SupplyChain.ps1 -Trivy <trivy-binary> -EvidenceDir <directory>
```

- `-Psecurity` writes a CycloneDX SBOM to `target/bom.json`. It lists application dependencies, not build plugins.
- Plugin classpath fixes are `<dependencies>` inside the plugin's `pluginManagement` entry (CHG-D24-27, CHG-D24-28). They never change application dependencies. Check the override is still needed when a plugin version changes.
- `dependency:resolve-plugins` also downloads the default dependencies of plugins that never run, so the OSV inventory can list them.
- A checksum shows a download is intact. It does not show who published it; that needs a signature checked against a key the publisher announces.
- The Trivy database must be at most 48 hours old and not future-dated.
- Plugins are authorized, prohibited (`maven-site-plugin`, `maven-wrapper-plugin`) or unknown. Findings in tooling used only by prohibited plugins are listed but do not block. Everything else at high or above blocks.
- `Test-PluginPolicy.ps1` rejects prohibited or unknown plugins in POMs, CI, scripts and Maven logs. It cannot stop a command typed by hand: do not run `site` or `wrapper` goals.
- Regenerating the Wrapper is separate maintenance that needs owner approval. Review the generation plugin's advisories first, run it in a disposable copy, and review the diff.
- Trivy scans that SBOM. An OSV query covers everything else the build downloads.
- High, critical and unrated findings fail. Unfixed findings fail too.
- An exception in `.trivyignore.yaml` needs the exact advisory, one package with its version, a reason, `approved_by: owner`, a registered change, and an expiry no more than 30 days after approval. Nobody but the owner approves one.

## Continuous integration

`linux` runs repository checks, secret scans, the full fixtures and the security gate. `windows` runs the Wrapper and representative fixtures. `repository-validation` passes only if both succeed.
