# ADR-042: Independent service authorization

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 471-479
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 1
- Related ADRs: none stated in the source record
- Referenced by: D0-08, D0-10

## Source record

Verbatim: D0-07.md lines 471-479

> ### ADR-042 — Independent service authorization
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
> **Context and decision:** Validate tokens and ownership at service boundary; delegated user context for AI.
> **Alternative (retrospective comparison):** Trust gateway alone.
> **Rationale and consequences:** Defense in depth; token delegation design pending.
> **Implementation and validation:** Cross-customer and audience/scope denial tests.
> **Traceability:** D0-04; HLD-13.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
