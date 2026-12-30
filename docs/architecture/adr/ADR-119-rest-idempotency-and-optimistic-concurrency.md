# ADR-119: REST idempotency and optimistic concurrency

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1034-1041
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1034-1041

> ### ADR-119 — REST idempotency and optimistic concurrency
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Timeout/retries/concurrent edits can duplicate orders or lose cart updates.
> - **Decision:** UUID per client intent reused, actor+operation scoped key/fingerprint incl target/precondition, atomic claim/effect/ref/outbox; existing status replay; strong If-Match, atomic check, 412/428.
> - **Alternatives considered:** New key on retry, in-memory dedup, last-write-wins for protected edits rejected.
> - **Consequences:** Maintains one durable effect and explicit conflict; concurrency/crash/replay/retention proof.
> - **Traceability / validation:** REST-33–38; REST-T27–32; D0-03/09/10/15. All implementation evidence NOT_RUN.
