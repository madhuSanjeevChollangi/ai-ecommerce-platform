# ADR-218: Configuration Observability and Drift

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 898-905
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 898-905

> ### ADR-218 — Configuration Observability and Drift
>
> - **Context:** Revision alone doesn't identify effective config; diagnostics can leak.
> - **Decision:** Sanitized provenance, access/rotation audit, limited Actuator; no raw values.
> - **Alternative rejected/deferred:** Public env dump or hash raw secrets.
> - **Rationale and consequences:** Traceable config without sensitive observability; verify redaction.
> - **Related requirements and validation:** CFG-REQ-039/047/062–063; CFG-T073–076.
> - **Status:** Accepted design; implementation NOT_RUN.
