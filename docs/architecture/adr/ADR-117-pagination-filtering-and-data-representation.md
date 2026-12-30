# ADR-117: Pagination, filtering and data representation

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1016-1023
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1016-1023

> ### ADR-117 — Pagination, filtering and data representation
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Collections must be bounded; preserve money/time precision across Java/JS.
> - **Decision:** Offset initially, selective cursor, page 20/max100, stable ordering, allowlists, opaque ID, decimal string/USD initially, UTC and documented null/enum.
> - **Alternatives considered:** Unbounded collection, generic query language and binary floating money rejected.
> - **Consequences:** Safe bounded access, explicit decimal parsing; cursor/query and business rounding proof required.
> - **Traceability / validation:** REST-21–30; REST-T17–24; D0-02/09/15. All implementation evidence NOT_RUN.
