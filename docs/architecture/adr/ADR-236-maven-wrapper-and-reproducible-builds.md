# ADR-236: Maven Wrapper and Reproducible Builds

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-236
- Controlled changes: CHG-D24-04
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for Maven wrapper and reproducible builds.

## Decision

Verified Wrapper, stable timestamps and controlled repeat builds.

Implementation: Script-only Wrapper 3.3.4 with a pinned distribution SHA-256.

## Alternatives

Rejected: Global Maven.

## Consequences

Repeatable controlled inputs.

## Baseline references

D0-13.

## Validation

Verified locally. The checksum is checked on first download only. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
