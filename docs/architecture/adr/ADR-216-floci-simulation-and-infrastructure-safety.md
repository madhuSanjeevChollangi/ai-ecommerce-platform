# ADR-216: Floci Simulation and Infrastructure Safety

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 880-887
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 880-887

> ### ADR-216 — Floci Simulation and Infrastructure Safety
>
> - **Context:** SDK default credentials/endpoints risk real AWS contact.
> - **Decision:** Explicit local endpoints, region and synthetic credentials, network deny, capability matrix; protected state/Helm metadata.
> - **Alternative rejected/deferred:** Use ambient AWS profile or assume emulator parity.
> - **Rationale and consequences:** $0 real AWS boundary; verify actual negative network enforcement.
> - **Related requirements and validation:** CFG-REQ-054–056; CFG-T057–064.
> - **Status:** Accepted design; implementation NOT_RUN.
