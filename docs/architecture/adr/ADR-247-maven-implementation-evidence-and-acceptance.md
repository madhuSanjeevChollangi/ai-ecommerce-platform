# ADR-247: Maven Implementation Evidence and Acceptance

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-247
- Controlled changes: CHG-D24-11
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for Maven implementation evidence and acceptance.

## Decision

Disposable fixtures and phase-level evidence.

Implementation: Public implementation, acceptance and evidence documents; private detailed evidence.

## Alternatives

Rejected: Permanent fixture module or build success alone.

## Consequences

Repeatable proof without production clutter.

## Baseline references

D0-20/23.

## Validation

Owner acceptance pending. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
