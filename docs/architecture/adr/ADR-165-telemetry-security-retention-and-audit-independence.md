# ADR-165: Telemetry security, retention and audit independence

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 1016-1024
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 1016-1024

> ### ADR-165 — Telemetry security, retention and audit independence
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Telemetry can disclose credentials/private state and lose sampled records.
> - **Decision:** Source allowlists, collector redaction, least privilege/egress, 30/90d logs/audit and separate candidate traces/metrics; durable mandatory audit.
> - **Alternative not selected:** Public Actuator/raw payload or best-effort trace as audit.
> - **Consequences / controls:** Restricted signals, safe degradation and evidence retention; validate negative tests.
> - **Traceability:** D0-19 §§14–16,60–64; OBS-T14–20, T77.
