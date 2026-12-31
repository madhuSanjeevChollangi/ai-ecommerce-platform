# ADR-239: Independent Module Versioning and Packaging

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-239
- Controlled changes: CHG-D24-08
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for independent module versioning and packaging.

## Decision

Independent versions; explicit executable packaging.

Implementation: Independent versions; executables declare `repackage` themselves.

## Alternatives

Rejected: One version and packaging for all.

## Consequences

Independent release and parent evolution.

## Baseline references

D0-14/21.

## Validation

Packaging fixtures pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
