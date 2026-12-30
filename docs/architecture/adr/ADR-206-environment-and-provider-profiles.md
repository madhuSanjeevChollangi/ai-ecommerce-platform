# ADR-206: Environment and Provider Profiles

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 790-797
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 790-797

> ### ADR-206 — Environment and Provider Profiles
>
> - **Context:** Deployment choice must not imply external calls.
> - **Decision:** Separate validated deployment, infrastructure, AI/payment and execution dimensions; mocks default.
> - **Alternative rejected/deferred:** One broad profile enabling everything.
> - **Rationale and consequences:** Explicit capability/cost boundary; validate combinations.
> - **Related requirements and validation:** CFG-REQ-011–018; CFG-T009/010/016/065/066/070.
> - **Status:** Accepted design; implementation NOT_RUN.
