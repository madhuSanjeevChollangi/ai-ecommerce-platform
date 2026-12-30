# ADR-018: Spring HTTP Interface clients

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 252-260
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 252-260

> ### ADR-018 — Spring HTTP Interface clients
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Use HTTP Interface clients with RestClient or WebClient as appropriate.
> **Alternative (retrospective comparison):** Feign or manual clients.
> **Rationale and consequences:** Typed interfaces; framework compatibility required.
> **Implementation and validation:** D0-13 compatibility and timeout tests.
> **Traceability:** D0-04; HLD-03.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
