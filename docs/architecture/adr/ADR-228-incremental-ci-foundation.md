# ADR-228: Incremental CI foundation

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-228
- Controlled changes: CHG-D23-01
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

Protected main needs real mandatory CI before the full pipeline planned in D0-33 exists.

## Decision

Start a real repository validation aggregate named repository-validation in D0-23, add applicable checks as components arrive, fail closed on missing, failed, cancelled or skipped results, and keep CI unprivileged. The observed check name and source stay stable; D0-33 completes the full pipeline.

## Alternatives

No gate until D0-33; an always-passing placeholder; full CI before components exist.

## Consequences

Protects intermediate work; real tool pins and check identity must be verified and deadlocks avoided. Test gates are not weakened and mandatory evidence is not skipped.

## Baseline references

D0-14 section 31; D0-20 section 30; D0-21 sections 9-12; D0-22 section 35.

## Validation

Phases P3, P4, P6; D0-23 acceptance scenarios INIT-T037-T042, T051-T052. Not run unless recorded otherwise.
