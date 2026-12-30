# ADR-034: Floci EKS and optional Kind

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 398-406
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0/7
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-12

## Source record

Verbatim: D0-07.md lines 398-406

> ### ADR-034 — Floci EKS and optional Kind
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
> **Context and decision:** Use Floci EKS primary simulation; Kind optional fallback, document gaps.
> **Alternative (retrospective comparison):** Kind only or actual EKS.
> **Rationale and consequences:** AWS-style learning; compatibility pending.
> **Implementation and validation:** D0-12/26 cluster and networking tests.
> **Traceability:** D0-02; NFR-DEC-002.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
