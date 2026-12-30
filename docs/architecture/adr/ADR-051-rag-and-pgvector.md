# ADR-051: RAG and pgvector

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 6.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 553-561
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 6
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-11

## Source record

Verbatim: D0-07.md lines 553-561

> ### ADR-051 — RAG and pgvector
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 6.
> **Context and decision:** Use approved documents and AI-owned vector indexes; verify live commerce facts via APIs.
> **Alternative (retrospective comparison):** Separate vector database or no retrieval.
> **Rationale and consequences:** Fewer stores; extension compatibility and injection risk.
> **Implementation and validation:** Retrieval accuracy and untrusted content tests.
> **Traceability:** D0-02; NFR-DEC-007.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
