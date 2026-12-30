# ADR-221: Development environment

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-221
- Controlled changes: CHG-D23-04, CHG-D23-05
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

Development is Windows-first on a memory-constrained machine; Java and Maven come later, with Bash and PowerShell parity needed later.

## Decision

Windows PowerShell and Claude Code CLI are primary, IntelliJ recommended. Preflight required tools and check platform compatibility where optional, use a repository-local Git identity with a verified GitHub no-reply address, and make no automatic upgrades.

## Alternatives

Linux or WSL only; global tool configuration; installing the whole stack up front.

## Consequences

Supports the existing setup; needs explicit tool validation and later Linux parity.

## Baseline references

D0-12, D0-13 and D0-14 section 30; D0-21 section 14.

## Validation

Phases P0, P2, P4; D0-23 acceptance scenarios INIT-T001, T005-T006, T010, T012, T036. Not run unless recorded otherwise.
