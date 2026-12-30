# ADR-237: Dependency and BOM Governance

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-237
- Controlled changes: CHG-D24-05
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for dependency and bom governance.

## Decision

Explicit ownership, effective POM and conflict review.

Implementation: BOM imports; convergence, upper bound and dynamic version rules.

## Alternatives

Rejected: Uncontrolled overrides.

## Consequences

Compatibility evidence and review cost.

## Baseline references

D0-13.

## Validation

Pass locally. A child BOM import takes precedence over the parent import. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
