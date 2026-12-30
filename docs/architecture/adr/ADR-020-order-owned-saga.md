# ADR-020: Order-owned Saga

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 270-278
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 3
- Related ADRs: none stated in the source record
- Referenced by: D0-09, D0-10, D0-17

## Source record

Verbatim: D0-07.md lines 270-278

> ### ADR-020 — Order-owned Saga
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
> **Context and decision:** Order owns durable checkout workflow and recovery; domain services own local effects.
> **Alternative (retrospective comparison):** Choreography or separate orchestrator.
> **Rationale and consequences:** Explicit workflow; Order complexity.
> **Implementation and validation:** Restart mid-Saga and reconcile outcomes.
> **Traceability:** D0-03, D0-05, D0-06; D03-DEC-16, MSD-07, RES-12.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
