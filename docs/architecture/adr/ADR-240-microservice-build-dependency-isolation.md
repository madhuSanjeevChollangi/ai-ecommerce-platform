# ADR-240: Microservice Build Dependency Isolation

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-240
- Controlled changes: CHG-D24-09
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for microservice build dependency isolation.

## Decision

No cross-service implementation JAR or shared domain/JPA.

Implementation: Enforcer bans `*-service` artifacts as dependencies.

## Alternatives

Rejected: Shared business library.

## Consequences

Preserve contract boundaries.

## Baseline references

D0-05/14.

## Validation

Pass locally; relies on the naming convention. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
