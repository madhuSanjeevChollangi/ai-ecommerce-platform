# ADR-073: Bounded hybrid agent orchestration

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 881-887
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: ADR-045
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 881-887

> ### ADR-073 — Bounded hybrid agent orchestration
>
> - Context: ADR-045/046/048/049/053 require an independent single LangChain4j agent with authorized tool use and bounded work.
> - Decision: Use framework adapter primitives and an explicit Java state/orchestration loop with typed proposals, deterministic checkpoints, hard counters and no autonomous multi-agent execution.
> - Alternatives: Fully automatic framework-managed tool execution; custom LLM SDK-only implementation; distributed multi-agent platform.
> - Consequences: More explicit application logic and tests; improved authority control and explainability; limited exploration flexibility.
> - Validation/revisit: AI-T07–12, 25–26, 40; reconsider only if evidence demonstrates justified complexity without weakening security. Trace AI-01/05/06/08/09, FR-AI-020/035–036, NFR-AI-009–010/018.
