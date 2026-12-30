# ADR-220: Repository initialization strategy

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-220
- Controlled changes: CHG-D23-06, CHG-D23-10
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The project must start as one public monorepo without disturbing an existing workspace or creating conflicting histories.

## Decision

Initialize locally first at an approved root after a read-only preflight, with an owner-controlled one-time bootstrap and no nested or parent repository. No remote until reviewed and authorized.

## Alternatives

Creating the repository on GitHub first; a new slug-named subdirectory; automatic repository creation.

## Consequences

Content and publication stay under local control. The first unprotected push must be tightly bounded and closed immediately. The local folder name may differ from the remote name.

## Baseline references

D0-14 sections 6, 33; D0-21 sections 6, 9.

## Validation

Phases P0, P2, P5; D0-23 acceptance scenarios INIT-T002-T004, T007-T009, T043-T048. Not run unless recorded otherwise.
