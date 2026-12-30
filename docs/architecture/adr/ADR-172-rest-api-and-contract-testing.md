# ADR-172: REST API and Contract Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 642-649
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 642-649

> ### ADR-172 — REST API and Contract Testing
>
> - **Context:** Clients must survive compatible version changes and precise HTTP semantics.
> - **Decision:** Contract-first OpenAPI, REST Assured, MockMvc/WebTestClient, conditional consumer contract framework.
> - **Alternative rejected or deferred:** Browser-only or unvalidated generated contracts.
> - **Consequences and trade-offs:** Provider/consumer coverage and explicit problem validation; maintain schema diffs.
> - **Validation and relationships:** TEST-T09–T16; D0-16/18.
> - **Status:** Accepted design; NOT_RUN.
