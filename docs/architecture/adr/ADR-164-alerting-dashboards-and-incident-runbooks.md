# ADR-164: Alerting, dashboards and incident runbooks

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 1006-1014
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 1006-1014

> ### ADR-164 — Alerting, dashboards and incident runbooks
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Noisy duplicates or missing metrics can hide incident and encourage unsafe actions.
> - **Decision:** Grafana primary alerting, thresholds+conditional multi-window burn, severity, no-data semantics, version dashboards/runbooks and authorize recovery.
> - **Alternative not selected:** Multiple independent alert pipelines or automatic business mutation.
> - **Consequences / controls:** Actionable deduplicated alerts and operational verification; simulate routes and failures.
> - **Traceability:** D0-19 §§51–57; OBS-T66–70, T78.
