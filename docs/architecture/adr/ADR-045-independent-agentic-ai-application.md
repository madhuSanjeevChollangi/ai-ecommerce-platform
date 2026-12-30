# ADR-045: Independent Agentic AI application

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 499-507
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 5
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-11

## Source record

Verbatim: D0-07.md lines 499-507

> ### ADR-045 — Independent Agentic AI application
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 5.
> **Context and decision:** Separate Java Spring Boot/LangChain4j deployable with independent quotas and resources.
> **Alternative (retrospective comparison):** Embed AI in commerce services.
> **Rationale and consequences:** Failure isolation; network calls and extra deployment.
> **Implementation and validation:** Stop AI and exhaust AI capacity without commerce failure.
> **Traceability:** D0-05, D0-06; RES-17, MSD-01.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
