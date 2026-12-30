# ADR-061: Deferred caching and shared rate limits

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 646-654
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0/7
- Related ADRs: none stated in the source record
- Referenced by: D0-08, D0-10

## Source record

Verbatim: D0-07.md lines 646-654

> ### ADR-061 — Deferred caching and shared rate limits
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
> **Context and decision:** Defer Redis caching until justified; introduce shared rate-limit storage when required.
> **Alternative (retrospective comparison):** Redis from outset.
> **Rationale and consequences:** Lower complexity; distributed limits need validation.
> **Implementation and validation:** Measure cache need and multi-replica rate limits.
> **Traceability:** D0-04; HLD-11.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
