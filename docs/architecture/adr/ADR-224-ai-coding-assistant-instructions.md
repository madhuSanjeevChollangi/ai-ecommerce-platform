# ADR-224: AI coding assistant instructions

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-224
- Controlled changes: CHG-D23-08
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

Several coding assistants need consistent project instructions without copies drifting apart.

## Decision

AGENTS.md is canonical and CLAUDE.md is a lightweight entry point. Verify the import behaviour; no duplication and no privileged automation; fall back to reading the file directly.

## Alternatives

CLAUDE.md only; independent duplicated policies; trusting inferred context.

## Consequences

Less maintenance and divergence. Loading instructions does not enforce authorization.

## Baseline references

D0-14 section 26; D0-15 section 40; D0-21 section 16; D0-22 section 36.

## Validation

Phases P3; D0-23 acceptance scenarios INIT-T025-T026, T028. Not run unless recorded otherwise.
