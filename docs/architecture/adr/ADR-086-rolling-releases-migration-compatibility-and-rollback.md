# ADR-086: Rolling releases, migration compatibility and rollback

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 481-485
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 481-485

> ### ADR-086 — Rolling releases, migration compatibility and rollback
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-27,28; adopt the corresponding approved controls. Alternative: Recreate or automatic DB rollback. Consequences: Compatible releases require staged schema changes. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 433-433

> | DEP-27 | Rolling application deployments initially |

Verbatim: D0-12.md lines 434-434

> | DEP-28 | Backward-compatible migration gates and safe rollback |

Verbatim: D0-12.md lines 268-270

> ## 31. Rolling deployment strategy
>
> Default rolling update; recreate only limited local use. Future critical workloads candidate maxUnavailable=0, maxSurge=1 subject to capacity. Readiness gates replacement; retain compatible APIs and event schemas. Defer blue-green, canary, GitOps and multi-cluster. Local single replica may experience interruption.

Verbatim: D0-12.md lines 272-274

> ## 32. Database migration and rollback
>
> Flyway controlled migration identity; verify backup and expand schema, deploy compatible app, verify, backfill, contract only after old versions retire. Helm rollback does not undo DB migrations, Kafka or Stripe effects. Roll back application only if persisted state and contracts compatible; otherwise forward repair and reconciliation.
