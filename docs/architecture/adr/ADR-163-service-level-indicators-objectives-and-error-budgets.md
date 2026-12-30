# ADR-163: Service-level indicators, objectives and error budgets

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 996-1004
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 996-1004

> ### ADR-163 — Service-level indicators, objectives and error budgets
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Changing windows/denominators can make availability misleading.
> - **Decision:** Preserve D0-02 calendar-month request-based SLO, rolling 30d operational lookback, suitable latency boundaries and missing coverage; separate AI/core.
> - **Alternative not selected:** Pod uptime proxy, exclude outages or average p95.
> - **Consequences / controls:** Correct SLO evidence and error budgets, no actual production assurance.
> - **Traceability:** D0-19 §§47–50; OBS-T61–65.
