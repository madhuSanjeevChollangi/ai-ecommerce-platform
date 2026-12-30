# ADR-022: At-least-once delivery and idempotency

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 288-296
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 3
- Related ADRs: none stated in the source record
- Referenced by: D0-09, D0-10, D0-17

## Source record

Verbatim: D0-07.md lines 288-296

> ### ADR-022 — At-least-once delivery and idempotency
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
> **Context and decision:** Use durable deduplication and safe idempotent writes; do not assume exactly-once business effects.
> **Alternative (retrospective comparison):** At-most-once or global transactions.
> **Rationale and consequences:** Safe replay; retention and storage overhead.
> **Implementation and validation:** Replay duplicate events and requests.
> **Traceability:** D0-06; RES-05, RES-10.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
