# ADR-126: Contract-first schemas and full transitive compatibility

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 938-946
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 938-946

> ### ADR-126 — Contract-first schemas and full transitive compatibility
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Multiple independently deployed services must safely coexist across schema revisions.
> - **Decision:** Contract-first AsyncAPI/JSON Schema, backward+forward full transitive within major, producer strictness and compatible consumer tolerance; major evolution separate.
> - **Alternatives not selected:** Only latest-pair checks or breaking in-place edits.
> - **Consequences / controls:** CI compares all supported revisions, tests old/new producers/consumers; retained contract history.
> - **Traceability:** §§16–19; KAF-T04–09.
