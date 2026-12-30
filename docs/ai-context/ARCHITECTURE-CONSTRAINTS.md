# Architecture constraints

Non-negotiable boundaries, with their sources. The source wins over this summary.

| Constraint | Source |
|---|---|
| Independently buildable and deployable services; technical shared libraries only | ADR-014, ADR-015 |
| Database per service; no cross-service SQL | ADR-026 |
| REST for interactive calls, Kafka for durable workflows | ADR-017, ADR-019 |
| Order-owned Saga, Outbox, at-least-once with idempotency | ADR-020 to ADR-022, ADR-063 to ADR-066 |
| Every service authorizes independently | ADR-042 |
| AI is a separate application with authorized tool access only | ADR-045, ADR-049 |
| Floci-first AWS simulation; actual AWS deployment deferred and not authorized | ADR-031, ADR-038 |
| Native Kubernetes service discovery from the first Kubernetes work | ADR-032 |

Still candidate: exact version selection (ADR-089), Java/Spring platform versions (ADR-090; JUnit 6 and Temurin are settled), frontend and infrastructure versions (ADR-092), model and embedding selection (ADR-093).

Open business decisions: BD-006, BD-021 to BD-024 in the [business register](../traceability/business-decision-register.md). Do not invent answers.
