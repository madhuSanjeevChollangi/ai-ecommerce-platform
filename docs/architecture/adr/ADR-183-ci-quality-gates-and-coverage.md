# ADR-183: CI Quality Gates and Coverage

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 741-748
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 741-748

> ### ADR-183 — CI Quality Gates and Coverage
>
> - **Context:** High confidence requires tiered risk coverage, not blanket expensive test runs.
> - **Decision:** Six test profiles, 80% unit floor and 90% critical target, security/contract/safety gate and owner review.
> - **Alternative rejected or deferred:** One unbounded full suite per edit or coverage-only gating.
> - **Consequences and trade-offs:** Faster feedback; track selection, skipped scopes and scheduled evidence.
> - **Validation and relationships:** TEST-T08,T15,T60,T65,T80; D0-02/15.
> - **Status:** Accepted design; NOT_RUN.
