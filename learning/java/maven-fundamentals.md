# Maven fundamentals

Non-authoritative notes from D0-24.

- **Lifecycle:** `package` builds the artifact, `verify` runs the quality gates, `install` copies to the local repository, `deploy` publishes remotely (disabled here).
- **`pluginManagement` versus `plugins`:** the first only sets versions and configuration; the second makes a goal run.
- **`dependencyManagement` versus `dependencies`:** the first decides versions; the second adds libraries.
- **Failsafe:** tests run at `integration-test` but fail the build at `verify`, so teardown still happens.
- **Wrapper:** the repository decides the Maven version and checks what it downloads.

What surprised us: CycloneDX skips silently when deployment is disabled, and a `-D` flag could satisfy a Java version rule that read a system property. Both were found because the checks had negative tests.
