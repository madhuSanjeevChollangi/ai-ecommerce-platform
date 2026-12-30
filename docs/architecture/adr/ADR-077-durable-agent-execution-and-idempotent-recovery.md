# ADR-077: Durable agent execution and idempotent recovery

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 913-919
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: ADR-063
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 913-919

> ### ADR-077 — Durable agent execution and idempotent recovery
>
> - Context: AI retries, restarts and model repeated proposals must not duplicate commerce effects.
> - Decision: Persist request identity, intent, stable operation ID, attempts and outcome; atomic local claim and owner API idempotency; recover uncertain outcomes using same identity; lease/version guards and no automatic expiry of unresolved work.
> - Alternatives: In-memory chat/tool state; mint new key on each model call; AI-led compensation; distributed 2PC.
> - Consequences: More state and cleanup discipline; recoverable bounded flow; no cross-system exactly-once claim.
> - Validation/revisit: AI-T31–36, 40–41; reconsider worker technology only if volume requires it. Trace AI-22/23/26, ADR-063–066, FR-AI-039, D0-09 §34–37.
