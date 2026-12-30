# ADR-121: HTTP caching, rate limiting and resilience

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1052-1059
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1052-1059

> ### ADR-121 — HTTP caching, rate limiting and resilience
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Optimize public browse without private leaks or cascading failures.
> - **Decision:** Eligible nonpersonalized catalog 60s starting cache; sensitive no-store; existing quotas + 429/Retry-After; bounded eligible retry/deadline and provider reconciliation.
> - **Alternatives considered:** Global caching, broad unlimited retries, uncoordinated quota rejected.
> - **Consequences:** Performance and isolation with verification; no stale authoritative checkout.
> - **Traceability / validation:** REST-39–40,48–49; REST-T37–40; D0-02/06/08/09. All implementation evidence NOT_RUN.
