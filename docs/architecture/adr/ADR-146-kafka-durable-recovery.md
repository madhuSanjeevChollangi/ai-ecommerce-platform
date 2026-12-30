# ADR-146: Kafka durable recovery

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 326-328
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 326-328

> ### ADR-146 — Kafka durable recovery
>
> Status: owner-approved design; implementation NOT_RUN. Context: Kafka and distributed workflows. Decision: Preserve D0-17 transient, permanent, business and security classifications. Three additional blocking retries, 250/500/1000 ms nominal with jitter; main/retry/DLT 7/7/14 days, inbox minimum 30 days, published outbox 7 days. Persist approved rejection and outbox event; no technical retry for insufficient stock. Commit inbox/effect/outbox atomically before offset acknowledgement; confirmed recovery transfer required before advancing failed record. Quarantine malformed/security payloads safely; authorized audited targeted replay preserves original operation identity. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-43–47.
