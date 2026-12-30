# ADR-030: Local ACID and eventual consistency

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 361-369
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 3
- Related ADRs: none stated in the source record
- Referenced by: D0-09, D0-10

## Source record

Verbatim: D0-07.md lines 361-369

> ### ADR-030 — Local ACID and eventual consistency
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
> **Context and decision:** Use local transactions and Saga/outbox across boundaries; avoid 2PC.
> **Alternative (retrospective comparison):** Distributed two-phase commit.
> **Rationale and consequences:** Availability and autonomy; temporary pending states.
> **Implementation and validation:** Verify invariants under crash and replay.
> **Traceability:** D0-06; RES-12.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
