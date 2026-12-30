# ADR-122: Business correlation and distributed tracing

- Status: Accepted
- Recorded status: Owner accepted in D0-16 review; repository incorporation and validation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-16](../../baseline/D0-16.md), lines 1061-1068
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-16.md lines 1061-1068

> ### ADR-122 — Business correlation and distributed tracing
>
> - **Status:** Owner accepted in D0-16 review; repository incorporation and validation pending.
> - **Context:** Technical trace and durable business effects have distinct identities.
> - **Decision:** W3C Trace Context, accepted X-Correlation-ID and X-Operation-ID mapped to D0-10; sanitize incoming headers, preserve stable operation and separate event/Saga/trace identifiers.
> - **Alternatives considered:** Correlation as dedup or public operation authority rejected.
> - **Consequences:** Workflow diagnosis without identity spoof; D0-19 instrumentation proof.
> - **Traceability / validation:** REST-14,36,45,47; REST-T16/30/35; D0-04/09/10. All implementation evidence NOT_RUN.
