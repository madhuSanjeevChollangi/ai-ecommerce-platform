# ADR-204: Config Server Backend and Versioning

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 772-779
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 772-779

> ### ADR-204 — Config Server Backend and Versioning
>
> - **Context:** Latest branch or implicit fallback can yield inconsistent replicas.
> - **Decision:** Git primary, immutable label, explicit native isolated mode.
> - **Alternative rejected/deferred:** Mutable default main or automatic native fallback.
> - **Rationale and consequences:** Reproducible config; validate label/checkout and search order.
> - **Related requirements and validation:** CFG-REQ-003/006/008; CFG-T005–006/014.
> - **Status:** Accepted design; implementation NOT_RUN.
