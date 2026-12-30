# ADR-137: Kafka integration testing, observability and AI implementation quality

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 1048-1056
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 1048-1056

> ### ADR-137 — Kafka integration testing, observability and AI implementation quality
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Mocks or generated code alone cannot prove offset/business correctness.
> - **Decision:** JUnit 6 CHG-D13-01, real Kafka+Postgres failures, contract/CI gates and scoped telemetry; mandatory self/owner review, technical utilities when justified.
> - **Alternatives not selected:** Mock-only tests, unaudited AI merges, broad shared domain library.
> - **Consequences / controls:** Required repeatable evidence, no fabricated pass; learning notes and operational runbooks.
> - **Traceability:** §§57, 59–64, 68; KAF-T01–60.
