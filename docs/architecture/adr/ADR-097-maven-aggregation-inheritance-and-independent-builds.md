# ADR-097: Maven aggregation, inheritance and independent builds

- Status: Accepted
- Recorded status: Accepted at review; implementation Not started; validation Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-14](../../baseline/D0-14.md), lines 464-471
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23 and D0-24
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-14.md lines 464-471

> ### ADR-097 — Maven aggregation, inheritance and independent builds
>
> - Status: Accepted at review; implementation Not started; validation Pending.
> - Context and decision: Root aggregator/parent, managed BOMs, child opt-in, independent releases.
> - Alternative: Separate parent project or fully independent builds.
> - Consequences: Consistent build; root changes broaden CI.
> - Traceability: REPO-07–09,13; applicable baseline sections in §2.
> - Verification: applicable REPO-T scenarios in §39.
