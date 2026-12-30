# ADR-212: Secret Retrieval and Access Control

- Status: Accepted
- Recorded status: Accepted design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-22](../../baseline/D0-22.md), lines 844-851
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-30
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-22.md lines 844-851

> ### ADR-212 — Secret Retrieval and Access Control
>
> - **Context:** User input/LLM must not select secrets.
> - **Decision:** Trusted allowlisted purposes, exact scoped workload, separate DB migration/runtime roles.
> - **Alternative rejected/deferred:** Arbitrary path lookup or shared DB admin.
> - **Rationale and consequences:** Least privilege, negative identity tests; unsupported IAM must be reported.
> - **Related requirements and validation:** CFG-REQ-030/032/040; CFG-T033–039/061.
> - **Status:** Accepted design; implementation NOT_RUN.
