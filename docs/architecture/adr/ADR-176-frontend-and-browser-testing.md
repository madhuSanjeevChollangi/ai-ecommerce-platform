# ADR-176: Frontend and Browser Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 678-685
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 678-685

> ### ADR-176 — Frontend and Browser Testing
>
> - **Context:** Visible behavior and real workflow boundaries need different tests.
> - **Decision:** Vitest/React Testing Library, Playwright TS critical journeys, browser matrix, selective visual/a11y.
> - **Alternative rejected or deferred:** All UI snapshots or only API tests.
> - **Consequences and trade-offs:** Faster component feedback plus real journey assurance; maintain browser fixtures.
> - **Validation and relationships:** TEST-T49–T56; D0-14/16.
> - **Status:** Accepted design; NOT_RUN.
