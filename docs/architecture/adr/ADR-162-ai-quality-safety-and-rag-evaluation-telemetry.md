# ADR-162: AI quality, safety and RAG evaluation telemetry

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 986-994
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 986-994

> ### ADR-162 — AI quality, safety and RAG evaluation telemetry
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Availability is not factual correctness or authorization.
> - **Decision:** Versioned synthetic evaluation, deterministic safety and grounding checks, RAG metadata/freshness, no raw content, exact execution.failed semantics.
> - **Alternative not selected:** LLM judging itself without ground truth or unrestricted traces.
> - **Consequences / controls:** Reproducible quality denominators, zero tolerated violations gate and privacy.
> - **Traceability:** D0-19 §§44–46; OBS-T57–60.
