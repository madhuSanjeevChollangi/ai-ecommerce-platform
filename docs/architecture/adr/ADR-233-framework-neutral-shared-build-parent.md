# ADR-233: Framework-Neutral Shared Build Parent

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-233
- Controlled changes: CHG-D24-02
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for framework-neutral shared build parent.

## Decision

Neutral parent for Java policies, no runtime dependencies.

Implementation: `build/parent`: compiler, Enforcer, test, coverage and formatting policy; no dependencies.

## Alternatives

Rejected: Spring parent for all.

## Consequences

AI and libraries remain neutral.

## Baseline references

D0-11/14.

## Validation

Neutral fixtures pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
