# ADR-171: Database Transaction and Migration Testing

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 633-640
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 633-640

> ### ADR-171 — Database Transaction and Migration Testing
>
> - **Context:** Automatic rollback can hide commit failures and schema incompatibility.
> - **Decision:** Real commit/rollback, independent transactions, clean Flyway and supported upgrade/roll-forward validation.
> - **Alternative rejected or deferred:** Only mocked repositories or destructive automatic rollback.
> - **Consequences and trade-offs:** Evidence of constraints and upgrades; real DB fixtures and safe restoration needed.
> - **Validation and relationships:** TEST-T17–T24,T72; D0-09/15.
> - **Status:** Accepted design; NOT_RUN.
