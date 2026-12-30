# ADR-160: Business workflow and payment reconciliation monitoring

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 966-974
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 966-974

> ### ADR-160 — Business workflow and payment reconciliation monitoring
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Healthy HTTP and pods can mask stalled Saga and ambiguous financial outcomes.
> - **Decision:** Service-owned durable derived counts/ages, verified payment outcome versus unknown, invariant alert and authorized recovery.
> - **Alternative not selected:** In-memory counters/trace infer business truth or blindly compensate.
> - **Consequences / controls:** Eventual consistency visible, no duplicated effect; DB/projection freshness required.
> - **Traceability:** D0-19 §§30,33–34,56–57; OBS-T41–46, T62.
