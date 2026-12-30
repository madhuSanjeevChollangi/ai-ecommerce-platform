# ADR-094: Floci capability gates and local fallback strategy

- Status: Accepted
- Recorded status: Accepted recommendation; every capability NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 973-979
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-26
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-13.md lines 973-979

> ### ADR-094 — Floci capability gates and local fallback strategy
>
> - **Context:** AWS simulator may return API success without corresponding protocol, security or production semantics; no real AWS spend allowed.
> - **Decision:** Pin Floci 2.7.0 candidate+digest, inspect spawned artifacts; validate control plane/data plane/enforcement separately. Native PostgreSQL/Kafka, optional Kind and local adapters are explicit bounded fallbacks, never actual AWS.
> - **Alternatives:** Floci API-only proof, replacing all native runtime learning, provisioning real AWS when emulator lacks capability.
> - **Consequences:** Longer compatibility validation but honest coverage and zero actual AWS design; unsupported required features blocked or owner-reviewed.
> - **Validation:** FC13-01–18, TC13-31–42/47–48. **Status:** Accepted recommendation; every capability NOT_RUN.
