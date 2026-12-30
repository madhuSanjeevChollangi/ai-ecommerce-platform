# ADR-242: Build Quality and Architecture Enforcement

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-242
- Controlled changes: CHG-D24-10
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for build quality and architecture enforcement.

## Decision

Spotless, JaCoCo, ArchUnit, Enforcer with actual negative tests.

Implementation: Spotless with Palantir format, JaCoCo unit coverage gate, ArchUnit through tests.

## Alternatives

Rejected: Advisory checks only.

## Consequences

Fail closed without false empty coverage.

## Baseline references

D0-15/20.

## Validation

Positive and negative fixtures pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
