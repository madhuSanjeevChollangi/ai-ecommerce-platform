# ADR-179: Security and Privacy Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 705-712
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 705-712

> ### ADR-179 — Security and Privacy Testing
>
> - **Context:** UI control and model behavior cannot substitute backend authorization.
> - **Decision:** Real identity and negative auth checks, local scans, synthetic secrets and audit/privacy review.
> - **Alternative rejected or deferred:** Happy-path login only or scanning third parties.
> - **Consequences and trade-offs:** Detect broken ownership and leakage; safe artifact handling and itemized remediation.
> - **Validation and relationships:** TEST-T57–T64; D0-08/19.
> - **Status:** Accepted design; NOT_RUN.
