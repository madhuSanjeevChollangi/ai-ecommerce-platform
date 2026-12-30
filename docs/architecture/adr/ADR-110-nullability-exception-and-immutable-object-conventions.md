# ADR-110: Nullability, exception and immutable object conventions

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 792-799
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 792-799

> ### ADR-110 — Nullability, exception and immutable object conventions
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Explicit absence, monetary precision and safe immutable contracts reduce defects.
> - **Decision:** Non-null by default, explicit nullable contracts and selective Optional; typed unchecked business exceptions, boundary translation, immutable values, BigDecimal and UTC/Clock. JSpecify tooling conditional.
> - **Alternatives considered:** Unchecked generic errors, null everywhere, floating money and mutable transport objects rejected.
> - **Consequences:** More predictable contracts; requires analyzer compatibility and business-rule tests.
> - **Traceability and validation:** JAVA-09/28–32; JAVA-T05/19–20. D0-08/09/13. All linked implementation evidence remains NOT_RUN.
