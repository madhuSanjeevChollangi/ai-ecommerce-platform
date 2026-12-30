# ADR-054: Operation-level failure isolation

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 581-589
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-11

## Source record

Verbatim: D0-07.md lines 581-589

> ### ADR-054 — Operation-level failure isolation
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Classify dependencies by operation; explicit degradation, no fabricated facts; measure business SLIs.
> **Alternative (retrospective comparison):** Uniform service-wide availability classification.
> **Rationale and consequences:** Preserve unaffected functions; more detailed policies.
> **Implementation and validation:** Failure matrix and SLI tests.
> **Traceability:** D0-06; RES-01, RES-08, RES-19, RES-20.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
