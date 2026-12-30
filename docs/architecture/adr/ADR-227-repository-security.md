# ADR-227: Repository security

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-227
- Controlled changes: CHG-D23-03, CHG-D23-11
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

A public monorepo can leak credentials, private documents, local details or privileged CI access.

## Decision

Ignore rules plus real scanning of local, staged, history and CI content (Gitleaks is a conditional candidate), an approved publication allowlist, redacted evidence, revocation-first incident response, and no secrets or local runners for untrusted pull requests.

## Alternatives

.gitignore only; hosted scanning only; private documents in ignored folders of a public worktree.

## Consequences

Defence in depth. Scanners need human review; the tool version pin and compatibility were pending at approval.

## Baseline references

D0-08 sections 17-25; D0-14 section 21; D0-21 sections 12-13; D0-22 sections 35-36.

## Validation

Phases P1, P4, P5, P6; D0-23 acceptance scenarios INIT-T015-T016, T024, T031-T034, T041, T053. Not run unless recorded otherwise.
