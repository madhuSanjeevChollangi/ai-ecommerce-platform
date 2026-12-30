# ADR-118: Durable asynchronous REST operation contracts

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1025-1032
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1025-1032

> ### ADR-118 — Durable asynchronous REST operation contracts
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Checkout/Saga and AI execution outlive a single request.
> - **Decision:** 202 only after durable acceptance; Location to owner resource/status. No global operation tracking service.
> - **Alternatives considered:** In-memory acknowledgement, blocking until whole Saga, generic central service rejected.
> - **Consequences:** Honest pending state and independent recovery; durable intent and workflow evidence required.
> - **Traceability / validation:** REST-31–32; REST-T25–26; D0-04/06/09/10/11. All implementation evidence NOT_RUN.
