# ADR-225: AI context management

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-225
- Controlled changes: CHG-D23-08
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The approved baseline is large; loading all of it for every task wastes context and distracts.

## Decision

Use a progressive context index, targeted authoritative sections and ADRs, a compact reusable task template and checkpoint evidence. Summaries are derived and refreshed on controlled changes; do not store sensitive transcripts.

## Alternatives

Whole-document context per task; unconstrained assistant memory; no source references.

## Consequences

Efficient sessions with traceability; conflicts stop the work and the owner must check that no relevant rule was omitted.

## Baseline references

D0-14 sections 27-28; D0-15 section 40; D0-21 section 16.

## Validation

Phases P3, P7; D0-23 acceptance scenarios INIT-T027-T030, T058. Not run unless recorded otherwise.
