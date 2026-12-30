# ADR-006: Monorepo repository strategy

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 142-150
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 142-150

> ### ADR-006 — Monorepo repository strategy
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Keep applications in one repository with independent release paths.
> **Alternative (retrospective comparison):** Repository per service.
> **Rationale and consequences:** Coordinated changes; CI must avoid unrelated redeployment.
> **Implementation and validation:** Path-aware CI and independent builds.
> **Traceability:** D0-05; MSD-11, MSD-12.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
