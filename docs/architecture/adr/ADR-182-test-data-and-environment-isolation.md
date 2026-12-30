# ADR-182: Test Data and Environment Isolation

- Status: Accepted
- Recorded status: Accepted design; NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-20](../../baseline/D0-20.md), lines 732-739
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-20.md lines 732-739

> ### ADR-182 — Test Data and Environment Isolation
>
> - **Context:** Shared data and real credentials cause flakes, leakage and unwanted costs.
> - **Decision:** Synthetic versioned fixtures, scoped namespaces/cleanup; separate native/Floci/Kube/live evidence.
> - **Alternative rejected or deferred:** Shared production-like customer data and shared persistent cleanup.
> - **Consequences and trade-offs:** Reproducible and safe tests; manage test resources and versioning.
> - **Validation and relationships:** TEST-T17,T23,T57–T64,T71; D0-08/12/14.
> - **Status:** Accepted design; NOT_RUN.
