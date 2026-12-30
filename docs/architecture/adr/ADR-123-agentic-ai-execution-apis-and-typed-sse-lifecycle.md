# ADR-123: Agentic AI execution APIs and typed SSE lifecycle

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1070-1077
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1070-1077

> ### ADR-123 — Agentic AI execution APIs and typed SSE lifecycle
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** AI streams may disconnect independently of durable execution and writes.
> - **Decision:** Durable message/execution creation, auth SSE, eight typed events, 15s heartbeat comments, safe resume/status fallback, confirmation and deterministic tools; no new effects on reconnect.
> - **Alternatives considered:** Plain token-only stream, new chat every reconnect, model-controlled auth rejected.
> - **Consequences:** Recoverable user experience; test gateway flush, expiry, duplicate mutation and safety.
> - **Traceability / validation:** REST-52–57; REST-T41–46; D0-08/11/15. All implementation evidence NOT_RUN.
