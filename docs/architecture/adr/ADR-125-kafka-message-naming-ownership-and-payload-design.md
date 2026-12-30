# ADR-125: Kafka message naming, ownership and payload design

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 928-936
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 928-936

> ### ADR-125 — Kafka message naming, ownership and payload design
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Ambiguous event/command ownership and excessive records cause coupling.
> - **Decision:** Retain approved topic/type catalog; producer owns event facts, command contract receiving owner; past-tense/imperative PascalCase, minimal purpose-specific payload, exact envelope and identity.
> - **Alternatives not selected:** Generic universal events, framework class names or unreviewed topic additions.
> - **Consequences / controls:** Explicit contracts and owner review; no new topic from examples.
> - **Traceability:** §§9–15; KAF-T01–04.
