# ADR-143: Database and rollback

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 314-316
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 314-316

> ### ADR-143 — Database and rollback
>
> Status: owner-approved design; implementation NOT_RUN. Context: Security and data integrity. Decision: Use short application transactions; do not catch rollback-only failures and report success. Use known constraint identity, SQLSTATE and use-case context; unknown integrity defects are internal errors. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-28–29.
