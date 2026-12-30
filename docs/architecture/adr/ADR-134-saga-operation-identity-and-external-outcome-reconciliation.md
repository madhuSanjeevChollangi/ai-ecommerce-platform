# ADR-134: Saga operation identity and external outcome reconciliation

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 1018-1026
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 1018-1026

> ### ADR-134 — Saga operation identity and external outcome reconciliation
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Local commit cannot atomically cover Stripe or other services.
> - **Decision:** Durable Saga, stable per-step/compensation identity and provider keys; reconcile uncertainty before retry/compensation; trusted REST mapping.
> - **Alternatives not selected:** 2PC, duplicate charge on timeout, automatic blind refund.
> - **Consequences / controls:** Eventual consistency, pending status and support; business effect uniqueness and payment recovery proof.
> - **Traceability:** §§48–51; KAF-T25, T49–50.
