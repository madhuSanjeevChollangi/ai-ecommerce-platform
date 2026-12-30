# ADR-002: Maven build system

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 106-114
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-10

## Source record

Verbatim: D0-07.md lines 106-114

> ### ADR-002 — Maven build system
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Use Maven for Java builds and dependency management.
> **Alternative (retrospective comparison):** Gradle.
> **Rationale and consequences:** Consistent build lifecycle; parent changes may affect multiple modules.
> **Implementation and validation:** Build each executable independently.
> **Traceability:** D0-05; MSD-11.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
