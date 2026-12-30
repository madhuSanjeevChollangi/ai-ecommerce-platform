# ADR-023: Dead letter topics and controlled replay

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 297-305
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 3
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-17

## Source record

Verbatim: D0-07.md lines 297-305

> ### ADR-023 — Dead letter topics and controlled replay
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
> **Context and decision:** Bound retries; isolate poison messages and authorize replay.
> **Alternative (retrospective comparison):** Infinite retries or silent discard.
> **Rationale and consequences:** Protect consumers; operational recovery needed.
> **Implementation and validation:** Poison message and controlled replay tests.
> **Traceability:** D0-06; RES-11.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
