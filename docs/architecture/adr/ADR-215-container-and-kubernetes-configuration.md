# ADR-215: Container and Kubernetes Configuration

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 871-878
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 871-878

> ### ADR-215 — Container and Kubernetes Configuration
>
> - **Context:** Environment variables and base64 are not secrecy guarantees.
> - **Decision:** Protected delivery, service identities/RBAC, ConfigMap non-secret, CSI conditional.
> - **Alternative rejected/deferred:** Mount universal secret or assume automatic reload/encryption.
> - **Rationale and consequences:** Scoped delivery; verify actual protection/refresh and local networking.
> - **Related requirements and validation:** CFG-REQ-049–053; CFG-T049–056.
> - **Status:** Accepted design; implementation NOT_RUN.
