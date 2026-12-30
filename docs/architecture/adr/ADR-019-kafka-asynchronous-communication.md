# ADR-019: Kafka asynchronous communication

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 261-269
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 3
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-17

## Source record

Verbatim: D0-07.md lines 261-269

> ### ADR-019 — Kafka asynchronous communication
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 3.
> **Context and decision:** Use Kafka for durable asynchronous workflows.
> **Alternative (retrospective comparison):** RabbitMQ or synchronous orchestration.
> **Rationale and consequences:** Replay and decoupling; lag and duplicate handling.
> **Implementation and validation:** Broker outage and event contract tests.
> **Traceability:** D0-04; HLD-04.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
