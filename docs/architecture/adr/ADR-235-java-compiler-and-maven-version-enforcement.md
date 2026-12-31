# ADR-235: Java Compiler and Maven Version Enforcement

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-235
- Controlled changes: CHG-D24-04, CHG-D24-17
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for Java compiler and Maven version enforcement.

## Decision

Release 21, approved launcher and Maven, optional toolchains.

Implementation: Enforcer: Maven range, Java range, exact runtime build (CHG-D24-17) and vendor.

## Alternatives

Rejected: Compiler release alone.

## Consequences

Detect toolchain drift.

## Baseline references

D0-13/15.

## Validation

Positive and wrong-toolchain cases pass locally. The vendor check reads a system property. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
