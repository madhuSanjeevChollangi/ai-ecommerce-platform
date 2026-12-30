# ADR-238: Plugin Management and Lifecycle Execution

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-238
- Controlled changes: CHG-D24-07, CHG-D24-24, CHG-D24-32
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for plugin management and lifecycle execution.

## Decision

Pin plugins and prove execution.

Implementation: Explicit versions for every plugin the build uses; the unused site plugin is exempt (CHG-D24-24). Site and Wrapper generation plugins are prohibited (CHG-D24-32).

## Alternatives

Rejected: Management only.

## Consequences

Avoid false green builds.

## Baseline references

D0-15/20.

## Validation

Pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
