# ADR-151: Testing and AI governance

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 346-348
- Controlled changes: CHG-D13-01
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 346-348

> ### ADR-151 — Testing and AI governance
>
> Status: owner-approved design; implementation NOT_RUN. Context: Observability and governance. Decision: Use BOM-managed JUnit 6 under CHG-D13-01; verify runtime compatibility later. Require unit, contract, real PostgreSQL/Kafka integration, security and fault injection tests. AI coding assistant must explain classification, transaction, retry, security and tests; owner review before merge. Record additive changes and superseding ADRs; no silent edits to approved sources. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-71–74.
