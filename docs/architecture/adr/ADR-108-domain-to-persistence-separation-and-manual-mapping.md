# ADR-108: Domain-to-persistence separation and manual mapping

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 774-781
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 774-781

> ### ADR-108 — Domain-to-persistence separation and manual mapping
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** JPA lifecycle and infrastructure concerns must not leak into domain behavior.
> - **Decision:** Separate domain/JPA models; explicit mapping; deliberate entity equality, fetching, cascading and queries.
> - **Alternatives considered:** Shared domain/entity objects and immediate automatic mapping rejected.
> - **Consequences:** Explicit transformations and independent domain tests; mapping duplication requires tests.
> - **Traceability and validation:** JAVA-15–16/22–23; JAVA-T12–13. D0-09. All linked implementation evidence remains NOT_RUN.
