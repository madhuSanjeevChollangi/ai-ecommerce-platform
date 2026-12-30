# ADR-036: Terraform and Helm

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 416-424
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone 0/7
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-12

## Source record

Verbatim: D0-07.md lines 416-424

> ### ADR-036 — Terraform and Helm
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: 0/7.
> **Context and decision:** Use Terraform and Helm where supported for reproducible infrastructure and deployment.
> **Alternative (retrospective comparison):** Manual provisioning.
> **Rationale and consequences:** Repeatability; emulator coverage varies.
> **Implementation and validation:** Plan/apply locally and validate Helm releases.
> **Traceability:** D0-02; NFR-DEC-007, NFR-DEC-010.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
