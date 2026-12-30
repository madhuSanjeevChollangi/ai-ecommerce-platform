# ADR-207: Property Precedence and Overrides

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 799-806
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 799-806

> ### ADR-207 — Property Precedence and Overrides
>
> - **Context:** Framework resolution differs from authorized ownership.
> - **Decision:** Test actual Config Data and profile/env/JVM/CLI ordering; allowlisted overrides, non-bypassable invariants.
> - **Alternative rejected/deferred:** Assume hierarchy maps to security or legacy bootstrap flags.
> - **Rationale and consequences:** Predictable config; integration precedence tests required.
> - **Related requirements and validation:** CFG-REQ-015–017; CFG-T011–014.
> - **Status:** Accepted design; implementation NOT_RUN.
