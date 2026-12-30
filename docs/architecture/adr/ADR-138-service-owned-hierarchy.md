# ADR-138: Service-owned hierarchy

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 294-296
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 294-296

> ### ADR-138 — Service-owned hierarchy
>
> Status: owner-approved design; implementation NOT_RUN. Context: Java exception architecture. Decision: Use typed unchecked domain and application exceptions; never import another service’s business exception classes. Use RuntimeException subclasses for invariant violations; expected alternatives may be typed results. Translate at the owning adapter; explicitly configure rollback where checked failures require it. Preserve causes internally without exposing raw messages or stack traces. Domain exceptions MUST NOT depend on Spring, HTTP, Kafka or SQL. Represent payment declines and stock rejection as valid typed outcomes when workflow requires durable recording. Restore interrupt status when catching InterruptedException unless propagating; stop work safely. Do not catch Throwable for ordinary recovery; do not suppress JVM fatal errors. Share technical contracts only when duplication justifies it; no shared business hierarchy. Translate at adapters and log at responsible handling boundary; no business orchestration in handlers. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-01–10.
