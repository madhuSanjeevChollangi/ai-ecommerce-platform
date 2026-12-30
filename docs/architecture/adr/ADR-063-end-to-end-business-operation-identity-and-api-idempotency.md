# ADR-063: End-to-end business operation identity and API idempotency

- Status: Accepted
- Recorded status: Accepted by owner; implementation not started; validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-09](../../baseline/D0-09.md), lines 501-503
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-27 (PostgreSQL foundation) and owning MVP
- Related ADRs: ADR-020
- Referenced by: D0-10, D0-11, D0-12, D0-13

## Source record

Verbatim: D0-09.md lines 501-503

> ### ADR-063 — End-to-end business operation identity and API idempotency
>
> Decision: Accepted by owner; implementation not started; validation pending. Origin D0-09; DATA-29–34. Related ADR-020/021/022/030/055. Context: duplicate effects across retries and recovery. Alternative: Correlation ID or UI-only protection. Selected approach and consequences: Scoped stable key, hash, atomic claim; extra persistence and bounded retry contract. Validation: IDT-01–06; implement with applicable MVP. Reconsider only on evidence or material requirement change through owner approval. History: initial acceptance in D0-09; no supersession of existing ADRs.
