# ADR-021: Polling transactional outbox

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 279-287
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 3
- Related ADRs: none stated in the source record
- Referenced by: D0-09, D0-10, D0-15, D0-17

## Source record

Verbatim: D0-07.md lines 279-287

> ### ADR-021 — Polling transactional outbox
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
> **Context and decision:** Atomically commit critical business data and outbox; poll and publish.
> **Alternative (retrospective comparison):** Direct dual write or CDC.
> **Rationale and consequences:** Durability; polling lag and duplicates.
> **Implementation and validation:** Crash between commit and publish; recover backlog.
> **Traceability:** D0-06; RES-09.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
