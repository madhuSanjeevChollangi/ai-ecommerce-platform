# D0-24 evidence status (sanitized)

Detailed evidence is private. "Locally" means a Windows 11 host with Git Bash and Windows PowerShell.

| Scenarios | Status |
|---|---|
| T009 to T047, T049 to T060 | Passed locally |
| T048 | Blocked: Mockito runs and Testcontainers compiles; no container has been started |
| T061, T062 | Scanner and SBOM run locally; the gate passes locally with 6 findings reported in prohibited tooling |
| T063 | Passed locally: same host and toolchain only |
| T064 | Passed locally |
| T065 to T067, T070 to T072 | Passed locally as fixtures and static checks; hosted behaviour not yet observed |
| T068 | Not run: needs native Linux |
| T069 | Static check passed; hosted run not performed |
| T073 to T080 | Not run (Group D) |

## Security gate

- Application dependencies (representative Spring and Kafka fixture): Trivy reports no high or critical finding.
- Build plugins and their dependencies: no high or critical finding in authorized or unknown tooling. 6 high findings remain in tooling used only by the prohibited Site and Wrapper generation plugins: `jetty-http`, `jetty-security`, `jsoup`, `commons-beanutils`, `aircompressor` and `plexus-utils`. They are reported, not excluded.
- Prohibition is enforced on POMs, CI, scripts and executed goals. It cannot stop a command typed by hand.
- `cyclonedx-core-java` 11.0.1 is used under a provenance deviation (CHG-D24-33).
- Approved vulnerability exceptions: none.

## Known limitations

- Signatures were checked for the Wrapper and Maven distribution and the overridden libraries. The signing keys of `lz4-java` and `cyclonedx-core-java` could not be confirmed from a publisher source. Other artifacts rely on repository checksums.
- Native Linux has not been exercised yet.
- The PowerShell fixtures cover a representative subset.
