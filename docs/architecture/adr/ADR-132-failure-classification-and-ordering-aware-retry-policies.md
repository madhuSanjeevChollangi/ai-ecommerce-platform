# ADR-132: Failure classification and ordering-aware retry policies

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 998-1006
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 998-1006

> ### ADR-132 — Failure classification and ordering-aware retry policies
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Retries can amplify outages and reorder dependent effects.
> - **Decision:** Separate transient, permanent, business, security; approved D0-10 bounded blocking retry, retry topics when overtaking safe; bounded dependency budget.
> - **Alternatives not selected:** Infinite retry, retry all, unconditional retry-topic forwarding.
> - **Consequences / controls:** Faster isolation, explicit sequence guards; numerical candidates unchanged and benchmark gated.
> - **Traceability:** §§39–41; KAF-T41–45.
