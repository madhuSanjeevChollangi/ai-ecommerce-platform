# ADR-105: Java formatting, language features and restricted Lombok

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 747-754
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 747-754

> ### ADR-105 — Java formatting, language features and restricted Lombok
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Multiple contributors and assistants must produce consistent Java without concealed business behavior.
> - **Decision:** Palantir via Spotless; approved annotation allowlist; stable Java 21, no preview, selective var.
> - **Alternatives considered:** Unrestricted Lombok, Google formatter or handwritten style alone rejected for this baseline.
> - **Consequences:** Consistent code and reduced review noise; requires exact plugin and processor compatibility proof.
> - **Traceability and validation:** JAVA-01–08; JAVA-T01–06. D0-13/14. All linked implementation evidence remains NOT_RUN.
