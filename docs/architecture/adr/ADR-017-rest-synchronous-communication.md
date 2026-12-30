# ADR-017: REST synchronous communication

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 243-251
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 243-251

> ### ADR-017 — REST synchronous communication
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Use REST for immediate queries and operations requiring synchronous results.
> **Alternative (retrospective comparison):** gRPC or GraphQL.
> **Rationale and consequences:** Simple interoperability; runtime coupling.
> **Implementation and validation:** Contract tests and bounded dependency calls.
> **Traceability:** D0-04; HLD-02.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
