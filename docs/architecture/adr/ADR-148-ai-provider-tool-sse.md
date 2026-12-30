# ADR-148: AI provider/tool/SSE

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 334-336
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 334-336

> ### ADR-148 — AI provider/tool/SSE
>
> Status: owner-approved design; implementation NOT_RUN. Context: Agentic AI. Decision: Separate LangChain4j app failures from core commerce availability. Keep provider-specific exceptions in adapter; safe provider-independent classifications. Preserve D0-11 bounded execution, tool, token and cost limits; no indefinite retry. Report unavailable or uncertain results; never fabricate authoritative facts. Deterministic Java policy validates trusted principal, scope, tool arguments and ownership. MVP5 read-only; MVP6 approved writes only with valid bound confirmation; no bypass on failure. Before response commitment use applicable HTTP Problem Details. Use approved execution.failed terminal event with execution ID, safe code, known/unknown state and recovery guidance; no execution.error. Reconnect to existing execution; do not repeat accepted mutation; reconcile durable outcome. No AI direct commerce DB/Kafka, DLT, arbitrary SQL/HTTP or autonomous payment. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-53–62.
