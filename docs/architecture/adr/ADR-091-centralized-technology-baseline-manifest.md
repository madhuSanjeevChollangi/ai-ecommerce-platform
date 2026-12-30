# ADR-091: Centralized technology baseline manifest

- Status: Accepted
- Recorded status: Accepted recommendation; implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 949-955
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-13.md lines 949-955

> ### ADR-091 — Centralized technology baseline manifest
>
> - **Context:** Monorepo deployables may drift despite approved design.
> - **Decision:** Human-readable version manifest indexed to exact executable POM/npm/image/IaC locks and observed artifact evidence. Null unresolved inactive components block activation.
> - **Alternatives:** Informal README-only, per-service independent arbitrary versions.
> - **Consequences:** Traceable change/promotion, requires automated consistency checks, no secrets in manifest.
> - **Validation:** Clean build, dependency/digest/drift checks, TC13-03/06/26/45/46. **Status:** Accepted recommendation; implementation pending.
