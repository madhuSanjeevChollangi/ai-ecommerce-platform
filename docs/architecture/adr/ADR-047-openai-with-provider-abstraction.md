# ADR-047: OpenAI with provider abstraction

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 517-525
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 5
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-11

## Source record

Verbatim: D0-07.md lines 517-525

> ### ADR-047 — OpenAI with provider abstraction
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5.
> **Context and decision:** OpenAI initially behind provider adapter; exact model pending.
> **Alternative (retrospective comparison):** Other provider or direct coupling.
> **Rationale and consequences:** Provider portability; abstraction maintenance.
> **Implementation and validation:** Mock and live budget-controlled provider tests.
> **Traceability:** D0-01; BD-021.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
