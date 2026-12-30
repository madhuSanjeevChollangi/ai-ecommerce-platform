# ADR-147: Saga and payment

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 330-332
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 330-332

> ### ADR-147 — Saga and payment
>
> Status: owner-approved design; implementation NOT_RUN. Context: Kafka and distributed workflows. Decision: Persist workflow state and step identity; detect stale/gap events using D0-17. Only compensate when approved state and verified outcome allow; do not release stock blindly on payment timeout. Preserve operation, event, correlation, causation and saga identifiers as distinct roles. Persist provider intent before external call; reconcile unknown charge/refund using existing identity and verified provider evidence. 202 means durable acceptance, not completion; later GET 200 may represent business rejection or pending verification. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-48–52.
