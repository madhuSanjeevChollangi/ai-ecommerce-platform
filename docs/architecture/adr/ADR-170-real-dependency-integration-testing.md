# ADR-170: Real Dependency Integration Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 624-631
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 624-631

> ### ADR-170 — Real Dependency Integration Testing
>
> - **Context:** Fakes cannot establish actual PostgreSQL, Kafka and identity semantics.
> - **Decision:** Real local Testcontainers dependencies and verified JUnit 6 lifecycle, sequential extension initially.
> - **Alternative rejected or deferred:** H2/in-memory broker or real external infrastructure for routine CI.
> - **Consequences and trade-offs:** Higher runtime/resources but representative behavior; scoped lifecycle/cleanup.
> - **Validation and relationships:** TEST-T17–T24,T33–T40,T57; D0-09/10/13.
> - **Status:** Accepted design; NOT_RUN.
