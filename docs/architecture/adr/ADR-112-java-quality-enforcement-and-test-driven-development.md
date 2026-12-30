# ADR-112: Java quality enforcement and test-driven development

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 810-817
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 810-817

> ### ADR-112 — Java quality enforcement and test-driven development
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Learning-first implementation needs meaningful behavior evidence, not just code volume.
> - **Decision:** Behavior-driven JUnit 6 tests under CHG-D13-01; TDD for critical logic; automate formatter, architecture, complexity and existing JaCoCo thresholds.
> - **Alternatives considered:** Coverage-only assurance and manual enforcement alone rejected.
> - **Consequences:** Repeatable quality gates; pin and verify analyzers, runner and exceptions.
> - **Traceability and validation:** JAVA-43–49; JAVA-T01–06/31–34. D0-02/13/14. All linked implementation evidence remains NOT_RUN.
