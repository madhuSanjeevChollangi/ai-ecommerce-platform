# ADR-130: Consumer groups, partitioning, concurrency and ordering

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 978-986
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 978-986

> ### ADR-130 — Consumer groups, partitioning, concurrency and ordering
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Group identity or key changes can alter delivery and ordering guarantees.
> - **Decision:** Preserve D0-10 groups and keys; stable logical subscriptions, evidence-based scale, guarded stale/gap behavior and partition expansion.
> - **Alternatives not selected:** Arbitrary keys, new group per deployment, unbounded batch concurrency.
> - **Consequences / controls:** Ordering within partition only; state and sequencing checks, approved migration.
> - **Traceability:** §§29–33; KAF-T29–34.
