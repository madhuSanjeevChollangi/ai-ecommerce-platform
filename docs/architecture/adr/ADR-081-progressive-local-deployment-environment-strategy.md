# ADR-081: Progressive local deployment environment strategy

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 451-455
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 451-455

> ### ADR-081 — Progressive local deployment environment strategy
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-01,04,07; adopt the corresponding approved controls. Alternative: Full stack always on. Consequences: Selective profiles reduce resource pressure but require dependency management. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 407-407

> | DEP-01 | Four progressive local deployment profiles |

Verbatim: D0-12.md lines 410-410

> | DEP-04 | Selective Docker Compose profiles |

Verbatim: D0-12.md lines 413-413

> | DEP-07 | Floci EKS primary with optional Kind compatibility runtime |

Verbatim: D0-12.md lines 45-54

> ## 5. Deployment environment strategy
>
> | Profile | Purpose |
> | --- | --- |
> | A — Developer | IDE/Maven with selected infrastructure |
> | B — Compose | Container integration with native PostgreSQL/Kafka/Keycloak |
> | C — Kubernetes | Floci EKS primary; optional Kind compatibility |
> | D — AWS simulation | Terraform and Helm with verified Floci endpoints |
>
> Real AWS is a future reference only. Profiles may overlap; avoid running duplicate infrastructure unnecessarily.

Verbatim: D0-12.md lines 120-133

> ## 12. Docker Compose architecture
>
> | Profile | Workloads |
> | --- | --- |
> | foundation | PostgreSQL, Keycloak, Config, Gateway |
> | catalog | Customer, Catalog, frontend |
> | cart | Cart |
> | orders | Inventory, Order, Kafka |
> | payments | Payment, Notification, Mailpit |
> | ai | AI and pgvector capability |
> | observability | OTel, Prometheus, Grafana, Loki |
> | floci | Floci and supported integrations |
>
> Use named volumes, health checks, service-name DNS and explicit networks. Example: `docker compose --profile foundation --profile catalog up -d`. D0-25 implements dependency resolution and actual profile names.

Verbatim: D0-12.md lines 192-209

> ## 19. Local resource planning
>
> | Workload | MiB estimate |
> | --- | --- |
> | Commerce service ×7 | 3584 |
> | AI | 768 |
> | Gateway | 512 |
> | Config | 384 |
> | Keycloak | 768 |
> | Frontend | 128 |
> | PostgreSQL | 1024 |
> | Kafka | 1024 |
> | Floci | 1024 |
> | Observability | 1536 |
> | Kubernetes overhead | 1536 |
> | Host/tools | 4096 |
>
> Total 16384 MiB (16.00 GiB) of 16 GiB. This corrects the rounded review estimate of 15.6 GiB. Selective startup is mandatory for practical headroom. Measure RSS, build peaks, disk, CPU and emulator overhead; do not treat estimates as measured capacity.
