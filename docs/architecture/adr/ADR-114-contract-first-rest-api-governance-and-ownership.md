# ADR-114: Contract-first REST API governance and ownership

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 989-996
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 989-996

> ### ADR-114 — Contract-first REST API governance and ownership
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Independently deployed services require explicit consumer contracts.
> - **Decision:** Provider owns canonical versioned OpenAPI 3.1 family; review before implementation and verify runtime; controlled docs exposure.
> - **Alternatives considered:** Code-first as authority or central ownership rejected.
> - **Consequences:** Independent evolution and observable compatibility; exact tooling proof required.
> - **Traceability / validation:** REST-01–03,10,58–59; REST-T01/03/05–08/47–48; D0-04/13/14. All implementation evidence NOT_RUN.
