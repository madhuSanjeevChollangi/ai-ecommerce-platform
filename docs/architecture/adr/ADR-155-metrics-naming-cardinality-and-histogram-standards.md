# ADR-155: Metrics naming, cardinality and histogram standards

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 916-924
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 916-924

> ### ADR-155 — Metrics naming, cardinality and histogram standards
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Unbounded labels and averaged percentiles distort or exhaust monitoring.
> - **Decision:** RED/USE, bounded names/units/labels, SLO-aligned histograms and compatible aggregation, 15s initial interval candidate.
> - **Alternative not selected:** Per-entity tags or average instance p95.
> - **Consequences / controls:** Reproducible meaningful measurements with cost control; validate actual names and cardinality.
> - **Traceability:** D0-19 §§17–23; OBS-T21–30.
