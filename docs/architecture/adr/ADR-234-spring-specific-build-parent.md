# ADR-234: Spring-Specific Build Parent

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-234
- Controlled changes: CHG-D24-03, CHG-D24-25
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for Spring-specific build parent.

## Decision

Specialized parent imports compatible Boot/Cloud BOMs.

Implementation: `build/spring-parent`: Spring Boot and Spring Cloud BOM imports. It also pins two compression libraries for security (CHG-D24-25).

## Alternatives

Rejected: Duplicate BOMs per service.

## Consequences

Central compatibility without runtime coupling.

## Baseline references

D0-13/14.

## Validation

Spring fixtures and Kafka codec round trips pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
