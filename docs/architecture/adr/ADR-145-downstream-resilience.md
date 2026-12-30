# ADR-145: Downstream resilience

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 322-324
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 322-324

> ### ADR-145 — Downstream resilience
>
> Status: owner-approved design; implementation NOT_RUN. Context: Resilience and integration. Decision: Map remote errors to service-owned semantics; do not forward raw bodies. Retry only transient and safe operations with remaining deadline. Assign one retry owner per path; prevent gateway/client/application multiplication. D0-06 initial connect 500 ms, response 1 s, maximum one additional eligible attempt, 100 ms initial jittered backoff; total deadline governs. Exclude ordinary business rejection from dependency failure counts unless justified. Return safe context-specific unavailable outcome or approved durable admission. Keep independent commerce functions available when AI or notifications fail. Never invent stock, order, payment or authorization success. Distinguish connect, response, lock, publish and provider timeout; remote outcome may be unknown. Bound queues, pools and concurrency; reject safely before resource exhaustion. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-33–42.
