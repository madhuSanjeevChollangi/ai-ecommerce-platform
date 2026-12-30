# ADR-060: Provider adapters

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 4.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 637-645
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 4
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 637-645

> ### ADR-060 — Provider adapters
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 4.
> **Context and decision:** Stripe test mode, Floci SES with local email alternative, simulated fulfillment; isolate provider-specific logic.
> **Alternative (retrospective comparison):** Direct provider coupling.
> **Rationale and consequences:** Testability and isolation; adapter maintenance.
> **Implementation and validation:** Webhook, email and fulfillment contract tests.
> **Traceability:** D0-03, D0-05; MSD-15, D03-DEC-13.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
