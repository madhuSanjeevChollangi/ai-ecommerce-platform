# ADR-217: AI, Payment and Frontend Configuration

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 889-896
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 889-896

> ### ADR-217 — AI, Payment and Frontend Configuration
>
> - **Context:** Provider keys, costs and credentials must not leak or silently enable calls.
> - **Decision:** Independent opt-in modes, durable AI limits, Stripe test only, public frontend allowlist.
> - **Alternative rejected/deferred:** Live provider by default or embed secrets in client.
> - **Rationale and consequences:** Safety and cost isolation; evaluate live separately only if authorized.
> - **Related requirements and validation:** CFG-REQ-057–061; CFG-T065–072.
> - **Status:** Accepted design; implementation NOT_RUN.
