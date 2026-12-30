# ADR-178: Resilience and Recovery Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 696-703
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 696-703

> ### ADR-178 — Resilience and Recovery Testing
>
> - **Context:** Single service failure must not cascade or lose durable work.
> - **Decision:** Controlled local fault injection, isolated restore and dependency-specific degradation.
> - **Alternative rejected or deferred:** Random destructive chaos or uptime claims from happy path.
> - **Consequences and trade-offs:** Repeatable recovery proof; scope faults and retain truthful unknowns.
> - **Validation and relationships:** TEST-T69–T72; D0-06/12.
> - **Status:** Accepted design; NOT_RUN.
