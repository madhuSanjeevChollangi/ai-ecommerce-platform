# ADR-229: GitHub bootstrap and protection

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-229
- Controlled changes: CHG-D23-10
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

An empty main branch needs an initial commit, and a solo maintainer cannot approve their own pull request.

## Decision

One narrow owner-approved first public push after scan and rights review, then immediate solo protection: required CI, no force, delete or routine bypass, squash merge, resolved conversations, verified CODEOWNERS and tag protection. Independent review starts only with a team. The owner controls repository creation, administration and merge.

## Alternatives

Permanent direct pushes; impossible solo approval; postponing protection to D0-33.

## Consequences

Secure and workable solo flow; platform features and identity must be verified, otherwise freeze integration.

## Baseline references

D0-14 section 35; D0-21 sections 6-9, 17.

## Validation

Phases P5, P6; D0-23 acceptance scenarios INIT-T021, T043-T054. Not run unless recorded otherwise.
