# ADR-107: Dependency injection and architectural port conventions

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 765-772
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 765-772

> ### ADR-107 — Dependency injection and architectural port conventions
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Service isolation and testability require clear dependency direction.
> - **Decision:** Constructor injection for required dependencies; meaningful inbound/outbound ports; framework-independent domain; prohibit cross-service code coupling.
> - **Alternatives considered:** Field injection or interfaces for every class rejected.
> - **Consequences:** Explicit dependencies and replaceable adapters; enforce package rules and review actual calls.
> - **Traceability and validation:** JAVA-11–13/17/19; JAVA-T07–10. D0-04/05/14. All linked implementation evidence remains NOT_RUN.
