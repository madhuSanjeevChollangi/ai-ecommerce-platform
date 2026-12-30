# ADR-152: Observability technology stack and instrumentation ownership

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 886-894
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 886-894

> ### ADR-152 — Observability technology stack and instrumentation ownership
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Multiple independent Java services need consistent signals without duplicate libraries.
> - **Decision:** Managed Micrometer/Actuator and OTel tracing bridge, Prometheus/Loki/Tempo/Grafana local with exactly one instrumenter per boundary. Tempo and effective versions conditional.
> - **Alternative not selected:** Proprietary SaaS, dual SDK/agent or independent stack per service.
> - **Consequences / controls:** One predictable framework path; validate versions, licenses, span and meter counts; no AWS spend.
> - **Traceability:** D0-19 §§8–10; OBS-T01–10.
