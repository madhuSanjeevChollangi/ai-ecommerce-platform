# ADR-040: OAuth2/OIDC and PKCE

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 453-461
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 1
- Related ADRs: none stated in the source record
- Referenced by: D0-08, D0-10

## Source record

Verbatim: D0-07.md lines 453-461

> ### ADR-040 — OAuth2/OIDC and PKCE
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
> **Context and decision:** React SPA uses authorization code with PKCE; avoid persistent browser access token storage.
> **Alternative (retrospective comparison):** Implicit flow or custom password login.
> **Rationale and consequences:** Standards-based auth; token lifecycle complexity.
> **Implementation and validation:** D0-08 token and browser security tests.
> **Traceability:** D0-04; HLD-08.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
