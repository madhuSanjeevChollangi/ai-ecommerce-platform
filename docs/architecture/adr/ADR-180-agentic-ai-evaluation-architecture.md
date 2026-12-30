# ADR-180: Agentic AI Evaluation Architecture

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 714-721
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 714-721

> ### ADR-180 — Agentic AI Evaluation Architecture
>
> - **Context:** Probabilistic models and deterministic orchestration require different evidence.
> - **Decision:** Fake CI plus versioned 350 case-slot evaluation and explicitly authorized real-provider runs.
> - **Alternative rejected or deferred:** Live calls on every PR or mock accuracy as model accuracy.
> - **Consequences and trade-offs:** Repeatable safety plus separately measured real behavior; cost and variability constraints.
> - **Validation and relationships:** TEST-T73–T80; D0-11.
> - **Status:** Accepted design; NOT_RUN.
