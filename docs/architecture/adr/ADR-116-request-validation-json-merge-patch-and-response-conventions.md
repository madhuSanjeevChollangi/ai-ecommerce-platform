# ADR-116: Request validation, JSON Merge Patch and response conventions

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1007-1014
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1007-1014

> ### ADR-116 — Request validation, JSON Merge Patch and response conventions
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** External inputs untrusted; universal binding risks mass assignment.
> - **Decision:** Explicit media/headers/DTO validation, 1 MiB ordinary JSON starting bound, strict write/patch allowlist, atomic patch, direct resources and collection envelopes, standard statuses.
> - **Alternatives considered:** Universal success wrapper, unrestricted DTO/entity merge, PUT-only rejected.
> - **Consequences:** Explicit validation and response shape; input limits and null handling must be tested; error schema D0-18.
> - **Traceability / validation:** REST-11–20; REST-T09–16; D0-08/15. All implementation evidence NOT_RUN.
