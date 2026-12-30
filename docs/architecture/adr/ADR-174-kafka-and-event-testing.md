# ADR-174: Kafka and Event Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 660-667
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 660-667

> ### ADR-174 — Kafka and Event Testing
>
> - **Context:** At-least-once delivery, ordering and crash windows cross system boundaries.
> - **Decision:** Real Kafka, schema compatibility, Inbox/Outbox, D0-17 retry/offset/DLT/replay guarantees.
> - **Alternative rejected or deferred:** Mock-only broker or claim global exactly-once.
> - **Consequences and trade-offs:** Realistic failure evidence; carefully manage broker state and recovery.
> - **Validation and relationships:** TEST-T33–T40; D0-10/17.
> - **Status:** Accepted design; NOT_RUN.
