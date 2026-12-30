# ADR-058: Automated testing and fault injection

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 618-626
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-15

## Source record

Verbatim: D0-07.md lines 618-626

> ### ADR-058 — Automated testing and fault injection
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Use approved testing stack including Toxiproxy, Testcontainers, WireMock and Kubernetes fault injection.
> **Alternative (retrospective comparison):** Manual testing only.
> **Rationale and consequences:** Repeatable evidence; maintenance cost.
> **Implementation and validation:** D0-20 and FT-01–20 execution.
> **Traceability:** D0-02, D0-06; RES-16, NFR-DEC-004.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
