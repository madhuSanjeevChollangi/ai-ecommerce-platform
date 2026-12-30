# ADR-044: Secrets Manager through Floci

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 489-497
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0
- Related ADRs: none stated in the source record
- Referenced by: D0-08, D0-10

## Source record

Verbatim: D0-07.md lines 489-497

> ### ADR-044 — Secrets Manager through Floci
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0.
> **Context and decision:** Externalize secrets via simulated AWS Secrets Manager; no real AWS fallback.
> **Alternative (retrospective comparison):** Secrets in repository.
> **Rationale and consequences:** Reduced exposure; emulator and IAM gaps.
> **Implementation and validation:** Secret retrieval and fail-closed tests.
> **Traceability:** D0-02; NFR-DEC-007.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
