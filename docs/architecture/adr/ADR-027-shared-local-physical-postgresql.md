# ADR-027: Shared local physical PostgreSQL

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 334-342
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 334-342

> ### ADR-027 — Shared local physical PostgreSQL
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Use one local instance with nine logical databases initially.
> **Alternative (retrospective comparison):** Nine physical instances.
> **Rationale and consequences:** Lower RAM use; common failure domain.
> **Implementation and validation:** Verify grants and document physical outage impact.
> **Traceability:** D0-04, D0-06; HLD-09, RES-20.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
