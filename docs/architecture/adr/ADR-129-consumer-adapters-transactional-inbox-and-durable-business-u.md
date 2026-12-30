# ADR-129: Consumer adapters, transactional Inbox and durable business uniqueness

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 968-976
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 968-976

> ### ADR-129 — Consumer adapters, transactional Inbox and durable business uniqueness
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** At-least-once delivery and repeated requests risk duplicate local effects.
> - **Decision:** Thin listener, record-based, Inbox+business update+Outbox in one DB transaction, durable effect constraints; ack after commit and conflict check.
> - **Alternatives not selected:** In-memory dedup, offset-before-commit, assuming producer idempotence sufficient.
> - **Consequences / controls:** Redelivery safe; DB schema/transaction tests and durable keys remain essential.
> - **Traceability:** §§27–28, 34–36; KAF-T21–28.
