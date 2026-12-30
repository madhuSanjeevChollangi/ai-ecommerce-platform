# ADR-156: Distributed tracing and asynchronous context propagation

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 926-934
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 926-934

> ### ADR-156 — Distributed tracing and asynchronous context propagation
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** HTTP and Kafka workflows span executions and retries.
> - **Decision:** W3C validated context, trusted distinct business IDs, authorized span links across Outbox, consumer, retry/replay; no unrestricted baggage.
> - **Alternative not selected:** One hours-long trace or trace ID as business key.
> - **Consequences / controls:** Asynchronous causality with durable recovery independently; propagation tests.
> - **Traceability:** D0-19 §§24–27; OBS-T31–37, T40.
