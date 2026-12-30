# ADR-124: OpenAPI compatibility, contract testing and deprecation

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1079-1086
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1079-1086

> ### ADR-124 — OpenAPI compatibility, contract testing and deprecation
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Public contracts evolve; strict write vs tolerant output needs compatibility proof.
> - **Decision:** Automated syntax/lint/diff and provider/consumer verification on JUnit 6 baseline; documented lifecycle with 90d future-production provisional migration, proper headers, conditional tooling and generator.
> - **Alternatives considered:** Manual-only contract checks, forced codegen, permanent indefinite support rejected.
> - **Consequences:** Repeatable contract checks with semantic review; pins and CI proof.
> - **Traceability / validation:** REST-01–02,08–10,58–62; REST-T01/05/08/47–48; D0-02/13/14/15. All implementation evidence NOT_RUN.
