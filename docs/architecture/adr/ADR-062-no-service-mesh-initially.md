# ADR-062: No service mesh initially

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 655-663
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0/7
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 655-663

> ### ADR-062 — No service mesh initially
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
> **Context and decision:** Use explicit application security and telemetry; defer Istio.
> **Alternative (retrospective comparison):** Service mesh from outset.
> **Rationale and consequences:** Lower overhead; app-level controls required.
> **Implementation and validation:** Validate service security and telemetry.
> **Traceability:** D0-04; HLD-12.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
