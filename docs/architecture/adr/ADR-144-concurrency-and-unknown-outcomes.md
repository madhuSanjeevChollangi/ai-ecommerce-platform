# ADR-144: Concurrency and unknown outcomes

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 318-320
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 318-320

> ### ADR-144 — Concurrency and unknown outcomes
>
> Status: owner-approved design; implementation NOT_RUN. Context: Security and data integrity. Decision: Use atomic strong ETag/If-Match checks; 412 stale and 428 missing required precondition. Authenticate before replay; same scoped key and intent returns existing outcome; mismatch 409. Inspect durable operation state in a fresh transaction before retrying uncertain mutation. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-30–32.
