# ADR-185: AI-Assisted Test Development Governance

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 759-766
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 759-766

> ### ADR-185 — AI-Assisted Test Development Governance
>
> - **Context:** Generated tests may assert implementation, omit failures or fabricate pass evidence.
> - **Decision:** Self-review, automated checks, meaningful tests, explicit limitations and owner approval.
> - **Alternative rejected or deferred:** Accept unreviewed generated test code or let AI weaken gates.
> - **Consequences and trade-offs:** Learning and accountability, more review effort; no implicit infra/provider authorization.
> - **Validation and relationships:** All applicable TEST-T cases; D0-14/15.
> - **Status:** Accepted design; NOT_RUN.
