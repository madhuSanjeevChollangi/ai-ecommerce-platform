# ADR-161: Agentic AI performance, usage and cost observability

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 976-984
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 976-984

> ### ADR-161 — Agentic AI performance, usage and cost observability
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Model latency, retry and cost vary; telemetry may be sampled or reset.
> - **Decision:** Track provider/TTFT, tool attempts, tokens and controlled versions; preserve D0-11 durable quota/reservation/settlement and $10 app target.
> - **Alternative not selected:** Use Prometheus counter as spend authority or store raw prompts.
> - **Consequences / controls:** Predictable budgets and safe investigation; opt-in live evaluation only, no invoice guarantee.
> - **Traceability:** D0-19 §§38–43,46; OBS-T51–56, T58.
