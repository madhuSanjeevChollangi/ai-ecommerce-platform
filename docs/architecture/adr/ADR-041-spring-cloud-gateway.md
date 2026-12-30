# ADR-041: Spring Cloud Gateway

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 462-470
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-08, D0-10

## Source record

Verbatim: D0-07.md lines 462-470

> ### ADR-041 — Spring Cloud Gateway
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Route commerce APIs through gateway; controlled separate identity/provider callback routes.
> **Alternative (retrospective comparison):** Direct public service exposure.
> **Rationale and consequences:** Central routing; shared ingress failure domain.
> **Implementation and validation:** Route, rate limit and callback security tests.
> **Traceability:** D0-04; HLD-13.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
