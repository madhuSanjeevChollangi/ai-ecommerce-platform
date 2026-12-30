# ADR-079: Atomic quota, token and estimated-cost governance

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 929-935
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 929-935

> ### ADR-079 — Atomic quota, token and estimated-cost governance
>
> - Context: Paid external inference is nondeterministic in usage and must not exhaust local resources.
> - Decision: DB-backed atomic admission, UTC counters, per-execution token/call/deadline limits, local concurrency caps, conservative global budget reservations with idempotent settlement; opt-in live provider.
> - Alternatives: Local in-memory per-instance counters; billing invoice as sole control; unlimited retries/queues; Redis introduced prematurely.
> - Consequences: Some controlled refusals and DB accounting work; predictable application exposure but not a provider billing guarantee.
> - Validation/revisit: AI-T40, 43–47; tune under measured workload and approved budget bounds. Trace AI-30–34/37, NFR-AI-009–012/021, NFR-CST-002.
