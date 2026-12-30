# ADR-074: Prompt, model and tool schema governance

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 889-895
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: ADR-047
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 889-895

> ### ADR-074 — Prompt, model and tool schema governance
>
> - Context: Provider variability and unreviewed prompt/schema changes can alter behavior.
> - Decision: Project-owned model ports, externalized validated pinned model references, versioned prompts/tool schemas/policy and regression before rollout. No automatic alternative provider.
> - Alternatives: Hardcoded model IDs, dynamic unreviewed prompt editing, provider-specific types throughout business code.
> - Consequences: Reproducibility and portability improve; version/evaluation maintenance required; exact model selection deferred to evidence.
> - Validation/revisit: AI-T10, 17, 37, 48; revisit on model deprecation/capability gap. Trace AI-02/03/04/07/35, ADR-047, NFR-AI-015/017.
