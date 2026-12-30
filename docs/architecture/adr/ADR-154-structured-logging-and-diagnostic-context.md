# ADR-154: Structured logging and diagnostic context

- Status: Accepted
- Recorded status: Owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-19](../../baseline/D0-19.md), lines 906-914
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-32
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-19.md lines 906-914

> ### ADR-154 — Structured logging and diagnostic context
>
> **Status:** Owner-approved design; implementation NOT_RUN.
>
> - **Context:** Unstructured logs and raw exception payloads obscure incident and leak secrets.
> - **Decision:** SLF4J/managed Logback JSON stdout, safe schema and context cleanup, D0-18 boundary severity, restricted audit separate.
> - **Alternative not selected:** Log all payloads, repeated stack traces or global thread-local assumptions.
> - **Consequences / controls:** Searchable consistent logs; verify redaction/MDC across async and bounded labels.
> - **Traceability:** D0-19 §§11–16; OBS-T11–20.
