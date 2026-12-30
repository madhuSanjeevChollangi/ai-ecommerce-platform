# ADR-175: Saga and External Transaction Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 669-676
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 669-676

> ### ADR-175 — Saga and External Transaction Testing
>
> - **Context:** External success can precede local persistence; compensation may repeat.
> - **Decision:** Deterministic Stripe simulator, original operation identity/reconciliation, opt-in test mode, duplicate-safe compensation.
> - **Alternative rejected or deferred:** Blind retry new charge or distributed 2PC.
> - **Consequences and trade-offs:** Prevents unsafe recovery; simulate unknown outcomes and separately validate provider.
> - **Validation and relationships:** TEST-T41–T48; D0-09/10/18.
> - **Status:** Accepted design; NOT_RUN.
