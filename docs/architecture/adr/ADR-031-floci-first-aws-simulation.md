# ADR-031: Floci-first AWS simulation

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 371-379
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-12

## Source record

Verbatim: D0-07.md lines 371-379

> ### ADR-031 — Floci-first AWS simulation
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** All AWS-dependent development locally simulated; zero actual AWS infrastructure spend; fail closed on missing emulator endpoints.
> **Alternative (retrospective comparison):** Real AWS development accounts.
> **Rationale and consequences:** Cost control; emulator parity not guaranteed.
> **Implementation and validation:** D0-26 operation coverage and no real AWS fallback.
> **Traceability:** D0-02, D0-06; NFR-DEC-001, NFR-DEC-007, RES-20.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
