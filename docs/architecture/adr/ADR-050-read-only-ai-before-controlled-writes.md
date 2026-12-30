# ADR-050: Read-only AI before controlled writes

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5/6.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 544-552
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 5/6
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-11

## Source record

Verbatim: D0-07.md lines 544-552

> ### ADR-050 — Read-only AI before controlled writes
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5/6.
> **Context and decision:** MVP 5 read-only; MVP 6 confirmed permitted writes; no autonomous payment.
> **Alternative (retrospective comparison):** Unrestricted agent writes.
> **Rationale and consequences:** Reduced risk; confirmation friction.
> **Implementation and validation:** Write denial and confirmation/revalidation tests.
> **Traceability:** D0-01–D0-04 baseline narrative (family-level reference); no specific decision ID assigned.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
