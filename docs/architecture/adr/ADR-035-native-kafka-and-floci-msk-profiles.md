# ADR-035: Native Kafka and Floci MSK profiles

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 407-415
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0/7
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-12

## Source record

Verbatim: D0-07.md lines 407-415

> ### ADR-035 — Native Kafka and Floci MSK profiles
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
> **Context and decision:** Native Kafka for initial learning; separate Floci MSK simulation profile.
> **Alternative (retrospective comparison):** Single broker profile.
> **Rationale and consequences:** Learn both environments; compatibility burden.
> **Implementation and validation:** Run contracts against both profiles.
> **Traceability:** D0-02; NFR-DEC-002.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
