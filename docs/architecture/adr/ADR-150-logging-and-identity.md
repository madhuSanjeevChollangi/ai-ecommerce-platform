# ADR-150: Logging and identity

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 342-344
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 342-344

> ### ADR-150 — Logging and identity
>
> Status: owner-approved design; implementation NOT_RUN. Context: Observability and governance. Decision: One primary diagnostic log per failure occurrence per responsible service. Translate and propagate without repeated stack traces; independent recovery evidence allowed. INFO expected outcomes, WARN recoverable anomalies, ERROR unexpected or unresolved operational failures; security audit separately. Preserve W3C trace context and validated correlation/operation IDs; never authorize from metadata. Opaque problem instance URI; incident ID only where justified. Separate business rejection from operational failure and availability metrics. Redact sensitive values; quarantine evidence restricted. Do not use customer, operation, trace or raw error text as metric labels. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-63–70.
