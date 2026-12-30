# ADR-153: Signal-specific collection and telemetry processing

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 896-904
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 896-904

> ### ADR-153 — Signal-specific collection and telemetry processing
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Routing all signals through identical pipes can duplicate metrics or couple availability.
> - **Decision:** Prometheus pull, stdout collection through compatible Collector and native Loki ingestion, trace OTLP to local Tempo; bounded processing and private paths.
> - **Alternative not selected:** Duplicate push/pull or sync business export.
> - **Consequences / controls:** Separate ownership, fewer duplicates and bounded data loss; prove receiver/exporter config.
> - **Traceability:** D0-19 §§9,62; OBS-T03–10, T76.
