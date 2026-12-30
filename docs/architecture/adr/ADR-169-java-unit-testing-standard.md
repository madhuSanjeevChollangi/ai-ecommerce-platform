# ADR-169: Java Unit Testing Standard

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 615-622
- Controlled changes: CHG-D13-01
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 615-622

> ### ADR-169 — Java Unit Testing Standard
>
> - **Context:** Business rules should be independently testable; older documents reference JUnit 5.
> - **Decision:** JUnit 6 under CHG-D13-01, AssertJ, selective Mockito, deterministic Clock, BDD and critical TDD.
> - **Alternative rejected or deferred:** Force JUnit 5 or heavily mock rich domain objects.
> - **Consequences and trade-offs:** Clear behavior and runner compatibility validation; unit coverage meaningful.
> - **Validation and relationships:** TEST-T01–T08; D0-13/15.
> - **Status:** Accepted design; NOT_RUN.
