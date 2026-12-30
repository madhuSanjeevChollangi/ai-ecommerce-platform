# ADR-066: Idempotency retention, replay and cleanup

- Status: Accepted
- Recorded status: Accepted by owner; implementation not started; validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-09](../../baseline/D0-09.md), lines 513-515
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-27 (PostgreSQL foundation) and owning MVP
- Related ADRs: ADR-020
- Referenced by: D0-10, D0-11, D0-12, D0-13

## Source record

Verbatim: D0-09.md lines 513-515

> ### ADR-066 — Idempotency retention, replay and cleanup
>
> Decision: Accepted by owner; implementation not started; validation pending. Origin D0-09; DATA-42. Related ADR-020/021/022/030/055. Context: duplicate effects across retries and recovery. Alternative: Universal TTL or unlimited response storage. Selected approach and consequences: Record-specific retention, durable guards and safe cleanup; operational monitoring. Validation: IDT-13,25; implement with applicable MVP. Reconsider only on evidence or material requirement change through owner approval. History: initial acceptance in D0-09; no supersession of existing ADRs.
