# ADR-168: Risk-Based Testing Architecture

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 606-613
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 606-613

> ### ADR-168 — Risk-Based Testing Architecture
>
> - **Context:** Fast feedback and distributed failure risks conflict with relying exclusively on one test layer.
> - **Decision:** Hybrid pyramid; lowest meaningful layer plus focused realistic integration and E2E.
> - **Alternative rejected or deferred:** All end-to-end or unit-only.
> - **Consequences and trade-offs:** Fast deterministic feedback, deeper risks require real integration and maintained cross-service fixtures.
> - **Validation and relationships:** TEST-T01–T80; D0-02/04.
> - **Status:** Accepted design; NOT_RUN.
