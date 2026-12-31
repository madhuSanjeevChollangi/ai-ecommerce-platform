# D0-24 Maven project foundation (public task summary)

The authoritative specification is private. This summary records what was built.

## Status

| Stage | Content | State |
|---|---|---|
| Groups A and B | Verified JDK, Wrapper, root aggregator, both parents, disposable validation | Accepted by the owner |
| P6 | Security gate and cross-platform CI | Implemented; security gate passes locally; hosted result is recorded on the pull request |
| P7 | Decision records, change register, guides and learning notes | Written; under review |
| Group D | Fresh-clone verification and final acceptance | Not started |

D0-24 is not finally accepted.

## Delivered

- `pom.xml` (reactor only), [build parents](../../../../build/README.md) and the script-only Maven Wrapper.
- Validation: `scripts/bash/validate-maven-foundation.sh` and `scripts/powershell/Validate-MavenFoundation.ps1`.
- Security: `scripts/bash/install-toolchain.sh`, `scripts/powershell/Test-SupplyChain.ps1`, `scripts/powershell/Test-PluginPolicy.ps1` and `.trivyignore.yaml` (no exceptions).
- CI: the workflow runs Linux and Windows jobs; `repository-validation` requires both.

Usage is in the [Maven build guide](../../../ai-context/MAVEN-BUILD-GUIDE.md).

## Out of scope

Application services, shared libraries, frontend, containers, infrastructure, artifact publication and deployment.
