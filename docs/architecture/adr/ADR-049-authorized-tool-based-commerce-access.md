# ADR-049: Authorized tool-based commerce access

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 535-543
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 5
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-11

## Source record

Verbatim: D0-07.md lines 535-543

> ### ADR-049 — Authorized tool-based commerce access
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5.
> **Context and decision:** AI uses authorized APIs, never direct commerce DB; enforce customer context.
> **Alternative (retrospective comparison):** Direct SQL or unrestricted tools.
> **Rationale and consequences:** Ownership and safety; tool latency.
> **Implementation and validation:** Cross-customer and unauthorized tool denial.
> **Traceability:** D0-06; RES-08.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
