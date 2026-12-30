# ADR-232: Maven Aggregation and Inheritance Architecture

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-232
- Controlled changes: CHG-D24-01
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for Maven aggregation and inheritance architecture.

## Decision

Separate root reactor and parent inheritance.

Implementation: Root POM aggregates; `build/parent` carries inheritance.

## Alternatives

Rejected: Combined root parent.

## Consequences

Independent reactor membership and policies.

## Baseline references

D0-14.

## Validation

Reactor and parent checks pass locally. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
