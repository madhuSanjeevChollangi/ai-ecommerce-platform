# ADR-115: Resource modeling, HTTP semantics and API versioning

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 998-1005
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 998-1005

> ### ADR-115 — Resource modeling, HTTP semantics and API versioning
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Stable intuitive resource APIs and business actions must preserve domain constraints.
> - **Decision:** Plural kebab-case, justified singleton/action subresource, safe methods, major version for breaking changes; provider-first compatible rollout.
> - **Alternatives considered:** RPC-only, strict CRUD regardless of workflow, same-version breaking changes rejected.
> - **Consequences:** Readable contracts; model lifecycle carefully; avoid duplicate effect across versions.
> - **Traceability / validation:** REST-04–09; REST-T02/04/05/08; D0-01/03/04. All implementation evidence NOT_RUN.
