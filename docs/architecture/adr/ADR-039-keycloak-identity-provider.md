# ADR-039: Keycloak identity provider

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 444-452
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 1
- Related ADRs: none stated in the source record
- Referenced by: D0-08, D0-10

## Source record

Verbatim: D0-07.md lines 444-452

> ### ADR-039 — Keycloak identity provider
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
> **Context and decision:** Use Keycloak-managed login, no custom authentication service.
> **Alternative (retrospective comparison):** Custom authentication or hosted identity.
> **Rationale and consequences:** Avoid credential handling; platform dependency.
> **Implementation and validation:** OIDC login and lifecycle tests.
> **Traceability:** D0-04, D0-05; HLD-07, MSD-03.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
