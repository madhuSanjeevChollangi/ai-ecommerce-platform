# ADR-004: Practical Hexagonal Architecture

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 124-132
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-15

## Source record

Verbatim: D0-07.md lines 124-132

> ### ADR-004 — Practical Hexagonal Architecture
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Separate domain and application ports from infrastructure adapters.
> **Alternative (retrospective comparison):** Layered architecture without ports.
> **Rationale and consequences:** Testability; avoid excessive abstraction.
> **Implementation and validation:** ArchUnit and unit tests enforce boundaries.
> **Traceability:** D0-04; HLD-01.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
