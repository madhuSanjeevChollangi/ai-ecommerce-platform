# ADR-025: PostgreSQL primary database

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 316-324
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 316-324

> ### ADR-025 — PostgreSQL primary database
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Use PostgreSQL for transactional service data.
> **Alternative (retrospective comparison):** Alternative relational or document database.
> **Rationale and consequences:** ACID and SQL; operational maintenance.
> **Implementation and validation:** Transaction and recovery tests.
> **Traceability:** D0-01–D0-04 baseline narrative (family-level reference); no specific decision ID assigned.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
