# ADR-184: Flaky-Test and Mutation Testing Governance

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 750-757
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 750-757

> ### ADR-184 — Flaky-Test and Mutation Testing Governance
>
> - **Context:** Retry passes and meaningless assertions conceal defects.
> - **Decision:** First failure retained, owned time-bound quarantine only noncritical, conditional selective PIT.
> - **Alternative rejected or deferred:** Unlimited rerun or global unmeasured mutation threshold.
> - **Consequences and trade-offs:** Truthful failure evidence and assertion quality; overhead and equivalent mutant review.
> - **Validation and relationships:** TEST-T08,T56; D0-15.
> - **Status:** Accepted design; NOT_RUN.
