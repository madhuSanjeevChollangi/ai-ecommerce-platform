# ADR-223: Incremental repository structure

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-223
- Controlled changes: CHG-D23-06
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The full target monorepo is approved, but empty skeletons and unused builds add burden.

## Decision

Create only content-bearing foundation files, the official Apache-2.0 license and necessary documents, templates and validation scripts. Maven is deferred to D0-24; applications and infrastructure to their own phases.

## Alternatives

Generating all service skeletons now; a README-only repository; separate documentation repositories.

## Consequences

Smaller scope with clear learning milestones; each component arrives with its validation.

## Baseline references

D0-14 sections 7, 22-25, 33; D0-21 section 14.

## Validation

Phases P2, P3, P4; D0-23 acceptance scenarios INIT-T019-T024. Not run unless recorded otherwise.
