# ADR-120: API security, visibility and service communication

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1043-1050
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1043-1050

> ### ADR-120 — API security, visibility and service communication
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Gateway alone and private network cannot enforce owner authorization.
> - **Decision:** Controlled namespaces, independent JWT/ownership, target scoped service/delegated tokens, explicit HTTP Interfaces and DNS, CORS and webhook signature.
> - **Alternatives considered:** Universal token, internal public exposure, shared provider classes rejected.
> - **Consequences:** Bounded service autonomy; auth exchange, network/route and provider signature tests.
> - **Traceability / validation:** REST-03,41–46,50–51; REST-T07/33–36/40; D0-04/08/12. All implementation evidence NOT_RUN.
