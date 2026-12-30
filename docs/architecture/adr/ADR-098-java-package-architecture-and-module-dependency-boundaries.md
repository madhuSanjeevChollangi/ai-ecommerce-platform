# ADR-098: Java package architecture and module dependency boundaries

- Status: Accepted
- Recorded status: Accepted at review; implementation Not started; validation Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-14](../../baseline/D0-14.md), lines 473-480
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-23 and D0-24
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-14.md lines 473-480

> ### ADR-098 — Java package architecture and module dependency boundaries
>
> - Status: Accepted at review; implementation Not started; validation Pending.
> - Context and decision: com.ecommerce, inward dependencies, no cross-service Maven or domain models.
> - Alternative: Layered shared business jar.
> - Consequences: Isolation and explicit mapping; enforce via tests.
> - Traceability: REPO-10–12,14–15; applicable baseline sections in §2.
> - Verification: applicable REPO-T scenarios in §39.
