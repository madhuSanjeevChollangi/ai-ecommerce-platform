# D0-24 evidence status (sanitized)

Detailed evidence is private. "Locally" means a Windows 11 host with Git Bash and Windows PowerShell. "Hosted" means the pull request checks.

| Scenarios | Status |
|---|---|
| T009 to T047, T049 to T060 | Passed locally |
| T048 | Blocked: Mockito runs and Testcontainers compiles; no container has been started |
| T061, T062 | Scanner and SBOM run locally; the gate passes locally with 6 findings reported in prohibited tooling |
| T063 | Passed locally and on hosted Linux: same host and toolchain within each run |
| T064 | Passed locally and on hosted Linux |
| T065 to T067, T069 to T072 | Passed as fixtures and static checks, locally and on hosted Linux |
| T068 | Passed on hosted Linux |
| T073 to T080 | Not run (Group D) |

## Security gate

- Application dependencies (representative Spring and Kafka fixture): Trivy reports no high or critical finding.
- Build plugins and their dependencies: no high or critical finding in authorized or unknown tooling. 6 high findings remain in tooling used only by the prohibited Site and Wrapper generation plugins: `jetty-http`, `jetty-security`, `jsoup`, `commons-beanutils`, `aircompressor` and `plexus-utils`. They are reported, not excluded.
- Prohibition is enforced on POMs, CI, scripts and executed goals. It cannot stop a command typed by hand.
- `cyclonedx-core-java` 11.0.1 is used under a provenance deviation (CHG-D24-33).
- Approved vulnerability exceptions: none.

## Known limitations

- Signatures were checked for the Wrapper and Maven distribution and the overridden libraries. The signing keys of `lz4-java` and `cyclonedx-core-java` could not be confirmed from a publisher source. Other artifacts rely on repository checksums.
- Hosted runs: `ubuntu-24.04` and `windows-2025`; all three checks passed on the pull request. Results are attached to its checks.
- The PowerShell fixtures cover a representative subset.
