# ADR-209: Configuration Failure Isolation

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 817-824
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 817-824

> ### ADR-209 — Configuration Failure Isolation
>
> - **Context:** Config outage must not restart all healthy services.
> - **Decision:** Validated loaded config remains where safe; bounded 4 attempts/30s candidate for mandatory startup; fail closed.
> - **Alternative rejected/deferred:** Unbounded retry or default stale startup.
> - **Rationale and consequences:** Availability isolation; aggregate budget and probes need proof.
> - **Related requirements and validation:** CFG-REQ-044–045; CFG-T025–029.
> - **Status:** Accepted design; implementation NOT_RUN.
