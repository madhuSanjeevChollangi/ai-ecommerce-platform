# ADR-078: Trusted operation-specific confirmation and revalidation

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 921-927
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 921-927

> ### ADR-078 — Trusted operation-specific confirmation and revalidation
>
> - Context: Sensitive cancellation must depend on real customer authorization and current business state.
> - Decision: Trusted React confirmation bound to exact action, owner/actor, arguments, target/version, operation ID, nonce and 5-minute unclaimed expiry; atomically claim; destination revalidation and idempotency. Chat text/model cannot confirm.
> - Alternatives: Natural-language yes interpreted by model; reusable generic approval; autonomous cancellation.
> - Consequences: Additional UX checkpoint and state; strong replay and stale-action protection; recovery may continue beyond confirmation expiry.
> - Validation/revisit: AI-T28–30, 34, 36; adjust expiry only through evidence-based reviewed governance. Trace AI-06/24/25/27, FR-AI-029–030/045, NFR-AI-014, D0-08 §23.
