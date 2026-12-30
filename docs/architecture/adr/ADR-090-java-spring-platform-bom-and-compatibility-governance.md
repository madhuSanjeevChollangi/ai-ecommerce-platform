# ADR-090: Java/Spring platform BOM and compatibility governance

- Status: Candidate
- Recorded status: Candidate; explicit JUnit change approval.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 941-947
- Controlled changes: CHG-D13-01
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: none stated in the source record
- Referenced by: none found

## Notes

The JUnit 5 wording below is historical: CHG-D13-01 (JUnit 6) is approved and effective. Eclipse Temurin Java 21 is confirmed. Other version selections remain candidates.

## Source record

Verbatim: D0-13.md lines 941-947

> ### ADR-090 — Java/Spring platform BOM and compatibility governance
>
> - **Context:** Java 21 binding and Spring ecosystem interoperability/security are prerequisites; approved documents specify JUnit 5.
> - **Decision:** Temurin Java 21, Maven Wrapper, Spring Boot 4.2.1 and matching Cloud 2026.0.1; BOM-managed framework, data, messaging, testing dependencies; narrowly scoped conditional security patch when required. Recommend BOM-managed JUnit 6, explicit superseding refinement pending approval.
> - **Alternatives:** Older EOL Boot/Cloud, individually pin core transitive dependencies, force older JUnit across current Boot.
> - **Consequences:** Coherent dependency graph and maintained support; Boot 4 Jakarta/Jackson/test module adjustments and plugin proof required.
> - **Validation:** TC13-01–08, 43, 45; effective POM and advisory. **Status:** Candidate; explicit JUnit change approval.
