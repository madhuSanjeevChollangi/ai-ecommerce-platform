# ADR-202: Configuration Architecture

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 754-761
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 754-761

> ### ADR-202 — Configuration Architecture
>
> - **Context:** Independent service operation and shared settings require distinct boundaries.
> - **Decision:** Hybrid centralized non-secret Config Server and local bootstrap with separate restricted credential retrieval.
> - **Alternative rejected/deferred:** Package all environment settings or centralize all secrets.
> - **Rationale and consequences:** Versioned config without request-time dependency; additional bootstrap/security tests.
> - **Related requirements and validation:** CFG-REQ-001–010; CFG-T001–008.
> - **Status:** Accepted design; implementation NOT_RUN.
