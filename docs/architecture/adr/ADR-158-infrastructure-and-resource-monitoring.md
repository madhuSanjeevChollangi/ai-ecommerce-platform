# ADR-158: Infrastructure and resource monitoring

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 946-954
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 946-954

> ### ADR-158 — Infrastructure and resource monitoring
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Pod health alone fails to explain service saturation and local resource contention.
> - **Decision:** JVM/pools, Kubernetes state and resource exporters, Postgres safe stats, distinct probes and service discovery; support profiles conditionally.
> - **Alternative not selected:** Liveness checks every dependency or privileged broad exporters.
> - **Consequences / controls:** Diagnose saturation with least privilege and evidence of actual support.
> - **Traceability:** D0-19 §§23,32,35–37; OBS-T23–24, T47–50.
