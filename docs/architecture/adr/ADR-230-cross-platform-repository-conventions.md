# ADR-230: Cross-platform repository conventions

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-230
- Controlled changes: CHG-D23-04, CHG-D23-06
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

Windows development with Linux CI can corrupt bytes and lose executable bits.

## Decision

Repository-owned .gitattributes and .editorconfig, UTF-8 and LF (CRLF for CMD), no conversion for binaries or immutable documents, verified executable bits, and equivalent Bash and PowerShell checks.

## Alternatives

Global autocrlf settings; single-platform validation; normalizing approved originals.

## Consequences

Repeatable checkouts with preserved provenance; immutable bytes are kept distinct from normalized derivatives, and installed interpreter behaviour and source-specific attributes must be validated.

## Baseline references

D0-14 section 30; D0-15 section 8; D0-21 section 14.

## Validation

Phases P4, P7; D0-23 acceptance scenarios INIT-T012, T035-T036, T055-T056. Not run unless recorded otherwise.
