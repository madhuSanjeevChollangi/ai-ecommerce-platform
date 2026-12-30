# ADR-166: Local observability profiles and failure isolation

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 1026-1034
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 1026-1034

> ### ADR-166 — Local observability profiles and failure isolation
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Full stack competes on 16GiB host and outages must not block commerce.
> - **Decision:** OBS-LITE/DISTRIBUTED/FULL overlays; 1536MiB planning envelope, benchmark, bounded loss/export queues, native primary and Floci capabilities only.
> - **Alternative not selected:** Start entire stack by default or real AWS fallback.
> - **Consequences / controls:** Resource-conscious learning; no production parity/HA claim; validate outage and profile.
> - **Traceability:** D0-19 §§37,58–62; OBS-T50, T71–77.
