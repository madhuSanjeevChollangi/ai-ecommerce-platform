# ADR-222: Architecture baseline management

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-23, section 30)
- Implementation: Not started
- Validation: Not run
- Source: D0-23 (private), ADR-222
- Controlled changes: CHG-D23-02, CHG-D23-07
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

Approved immutable documents and many historical decisions are published from a public repository, so both integrity and disclosure matter.

## Decision

Keep originals private, verify digests independently, review before publication, label public derivatives, and maintain one living ADR index with stable IDs plus business, technical, change and traceability registers. ADR-001 to ADR-231 are imported as a full private register with an approved public subset. D0-07 is not rewritten.

## Alternatives

Publishing originals without review; replacing D0-07 with a rewritten master; hand-maintained duplicate decisions.

## Consequences

Preserves provenance and controlled change; requires reviewed extraction and separate manifests.

## Baseline references

D0-07 sections 7-11; D0-09 section 40; D0-14 sections 21-25; D0-21 section 17; D0-22 section 35.

## Validation

Phases P1, P3, P4; D0-23 acceptance scenarios INIT-T013-T018, T022, T057. Not run unless recorded otherwise.
