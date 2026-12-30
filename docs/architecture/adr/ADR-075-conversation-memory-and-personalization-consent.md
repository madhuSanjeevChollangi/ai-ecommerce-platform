# ADR-075: Conversation memory and personalization consent

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 897-903
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: none stated in the source record
- Referenced by: none found

## Notes

Owner clarification (2026-12-30): conversation data is retained 30 days from the most recent qualifying activity, configurable through reviewed configuration, with no maximum age. Qualifying activity includes persisted user messages and persisted user confirmations or rejections of proposed actions. Automatic execution, automatic expiry and background tool work do not reset it.

## Source record

Verbatim: D0-11.md lines 897-903

> ### ADR-075 — Conversation memory and personalization consent
>
> - Context: Need customer-owned chat continuity while minimizing private data exposure.
> - Decision: Persist sanitized history in AI DB; 30-day default, token-aware window, MVP 6 bounded summaries and opt-in durable preferences with deletion/withdrawal.
> - Alternatives: Stateless chat only; unlimited permanent memory; shared external memory store.
> - Consequences: Better contextual experience; retention, backup and consent controls required; summaries never authorize.
> - Validation/revisit: AI-T01–06, 16–18; revisit retention only with owner approval/privacy review. Trace AI-13–16/28, FR-AI-004–006/025/040–041, NFR-AI-011/022.
