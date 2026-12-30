# ADR-173: Idempotency and Concurrency Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 651-658
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 651-658

> ### ADR-173 — Idempotency and Concurrency Testing
>
> - **Context:** Retries and races threaten stock/money and order uniqueness.
> - **Decision:** Stable logical intents, DB uniqueness/atomic effects, explicit barriers and independent transactions.
> - **Alternative rejected or deferred:** HTTP status-only checks or random sleeps.
> - **Consequences and trade-offs:** Repeatable race tests and durable state evidence; additional fixture complexity.
> - **Validation and relationships:** TEST-T25–T32; D0-09.
> - **Status:** Accepted design; NOT_RUN.
