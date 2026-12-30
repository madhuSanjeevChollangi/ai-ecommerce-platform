# ADR-245: Incremental Maven CI Integration

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-245
- Controlled changes: CHG-D24-13, CHG-D24-26
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for incremental Maven ci integration.

## Decision

Linux canonical, Windows portability, stable fail-closed gate.

Implementation: Linux and Windows jobs behind the aggregate `repository-validation` check.

## Alternatives

Rejected: Replace gate or Linux only.

## Consequences

Continuity and portability cost.

## Baseline references

D0-20/21/23.

## Validation

Aggregate logic self-test passes. Hosted run not yet performed. Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
