# ADR-128: Producer adapters and transactional Outbox implementation

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 958-966
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 958-966

> ### ADR-128 — Producer adapters and transactional Outbox implementation
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Dual writes can lose messages and network ack uncertainty yields repeat publication.
> - **Decision:** Output ports and service-owned KafkaTemplate adapters; atomic local Outbox, bounded claim/lease/fence, publish after commit, mark after ack; stable event ID/key.
> - **Alternatives not selected:** Direct send in use case, DB+Kafka dual write, global transactions.
> - **Consequences / controls:** Eventual publish with possible duplicates; consumers must deduplicate; relay recovery tests.
> - **Traceability:** §§21–26; KAF-T11–20.
