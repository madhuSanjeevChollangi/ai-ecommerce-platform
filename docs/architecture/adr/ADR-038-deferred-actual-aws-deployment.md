# ADR-038: Deferred actual AWS deployment

- Status: Accepted
- Recorded status: Accepted approach; implementation deferred; validation pending. Owner: Project Owner. Milestone: Deferred.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 434-442
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone Deferred
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-12

## Notes

The current baseline authorizes no real AWS deployment. The approval gate recorded below applies to any future change of that baseline.

## Source record

Verbatim: D0-07.md lines 434-442

> ### ADR-038 — Deferred actual AWS deployment
> **Status:** Accepted approach; implementation deferred; validation pending. Owner: Project Owner. Milestone: Deferred.
> **Context and decision:** No real AWS provisioning without separate owner approval; commercial compliance deferred.
> **Alternative (retrospective comparison):** Immediate cloud rollout.
> **Rationale and consequences:** Avoid spend; production claims remain unverified.
> **Implementation and validation:** Verify no real endpoints and record future approval gate.
> **Traceability:** D0-02; NFR-DEC-011.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
