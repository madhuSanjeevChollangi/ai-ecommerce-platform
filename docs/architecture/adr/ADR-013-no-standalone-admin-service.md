# ADR-013: No standalone Admin Service

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 206-214
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 1
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 206-214

> ### ADR-013 — No standalone Admin Service
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 1.
> **Context and decision:** Admin frontend calls authorized domain APIs.
> **Alternative (retrospective comparison):** Central admin service.
> **Rationale and consequences:** Domain authorization stays local; UI spans services.
> **Implementation and validation:** Reject unauthorized admin operations.
> **Traceability:** D0-03, D0-05; D03-DEC-17, MSD-08.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
