# ADR-157: Trace sampling and exemplar strategy

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 936-944
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 936-944

> ### ADR-157 — Trace sampling and exemplar strategy
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Full tracing exceeds local resource budget; error-only trace inference biased.
> - **Decision:** 100% targeted local, parent-based 10% root candidate production-style, tail and exemplars conditional; audit and SLI unaffected.
> - **Alternative not selected:** Always-on high volume or sampled trace counters as denominator.
> - **Consequences / controls:** Known partial trace coverage; test ratio, affinity, missing trace handling and overhead.
> - **Traceability:** D0-19 §§28–29; OBS-T38–39, T74.
