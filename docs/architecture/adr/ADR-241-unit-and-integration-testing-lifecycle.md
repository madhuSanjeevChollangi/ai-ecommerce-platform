# ADR-241: Unit and Integration Testing Lifecycle

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-241
- Controlled changes: CHG-D24-06
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for unit and integration testing lifecycle.

## Decision

JUnit 6 Surefire/Failsafe, actual discovery.

Implementation: Surefire for `*Test`, Failsafe for `*IT`, profile `integration` for infrastructure tests.

## Alternatives

Rejected: Single undifferentiated test lifecycle.

## Consequences

Separate setup/teardown and test evidence.

## Baseline references

D0-13/20.

## Validation

Pass locally. Container runtime is not verified (no container was started). Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
