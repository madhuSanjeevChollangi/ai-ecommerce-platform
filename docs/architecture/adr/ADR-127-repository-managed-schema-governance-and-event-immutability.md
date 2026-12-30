# ADR-127: Repository-managed schema governance and event immutability

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 948-956
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 948-956

> ### ADR-127 — Repository-managed schema governance and event immutability
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** MVP needs low-overhead contract governance and historic facts.
> - **Decision:** Canonical D0-14 paths, CI validation, explicit versioned DTO mapping; published events immutable, corrective facts with lineage; defer Schema Registry.
> - **Alternatives not selected:** Mandatory registry or mutable historical payloads.
> - **Consequences / controls:** No extra platform; contract CI and correction lineage mandatory; registry only future justified change.
> - **Traceability:** §§16–20; KAF-T01–10.
