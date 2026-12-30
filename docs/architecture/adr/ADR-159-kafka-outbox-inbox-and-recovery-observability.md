# ADR-159: Kafka, Outbox, Inbox and recovery observability

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 956-964
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 956-964

> ### ADR-159 — Kafka, Outbox, Inbox and recovery observability
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Lag/ack may not mean effect committed; retries and poisoned messages need actionable visibility.
> - **Decision:** Track broker/client/lag age, Outbox age, Inbox duplicates/conflicts, DLT/quarantine/replay; preserve D0-17 retries, ordering/offset and retention.
> - **Alternative not selected:** Treat offset/DLT as completion, automatic replay or topic reset.
> - **Consequences / controls:** Reliable incident signals; durable effect and targeted audit still authority.
> - **Traceability:** D0-19 §§27,31; OBS-T32–36, T46.
