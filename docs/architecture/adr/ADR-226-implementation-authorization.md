# ADR-226: Implementation authorization

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-226
- Controlled changes: CHG-D23-10, CHG-D23-12
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

Approving a specification does not authorize filesystem or remote actions, and an assistant may encounter existing work, credentials or administrative privileges.

## Decision

Eight phases (P0-P7) with explicit owner checkpoints, starting read-only. The owner authorizes commits and pushes and controls administration, merge and publication. Actual tool permissions enforce the boundaries. Work is sequential initially.

## Alternatives

Unattended full implementation; broad write or admin privilege; instruction-only control.

## Consequences

The owner controls risk; extra checkpoints for sensitive operations.

## Baseline references

D0-21 sections 9, 16; D0-22 section 36.

## Validation

Phases P0-P7; D0-23 acceptance scenarios INIT-T006, T011, T029, T043-T048, T054. Not run unless recorded otherwise.
