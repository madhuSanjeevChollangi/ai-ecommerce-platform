# ADR-246: Build Profiles and Runtime Configuration Separation

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-246
- Controlled changes: CHG-D24-14
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for build profiles and runtime configuration separation.

## Decision

Build/test profiles separate from runtime.

Implementation: Profiles `integration` and `security`; no runtime configuration in the build.

## Alternatives

Rejected: Environment-specific binaries.

## Consequences

Same artifact promotion.

## Baseline references

D0-20/22.

## Validation

Pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
