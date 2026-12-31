# Maven build troubleshooting

Never switch a check off to get a green build.

| Symptom | Cause and action |
|---|---|
| "Build requires Eclipse Temurin 21.0.13.1+2" | `JAVA_HOME` points to another JDK. Set it to the approved one for this session and check `./mvnw --version` |
| Maven version rule fails | A system Maven was used. Run the Wrapper |
| Wrapper checksum error | Stop. Do not edit the checksum; compare the download with the official release |
| `DependencyConvergence` fails | Run `dependency:tree`, then manage one version or add a justified exclusion with a test |
| `BannedDependencies` fails | A service artifact or an old JUnit was declared. Share contracts, not service code |
| "No tests were executed" | Add the test or check the `*Test` name |
| Coverage check fails | Add unit tests; integration tests do not count |
| Spotless violations | Run `spotless:apply` locally and review the diff |
| SBOM missing | Use `-Psecurity` and run at least `package` |
| Security gate exit 2 | The scan did not run (database, network or invalid SBOM). This is not a clean result |
| Security gate exit 1 | Findings. Fix the version, or ask the owner for a time-limited exception |
| `mvnw: Permission denied` | The executable bit is missing in Git: `git update-index --chmod=+x mvnw` |

Record the exact command and version output, without local paths, tokens or settings files.
