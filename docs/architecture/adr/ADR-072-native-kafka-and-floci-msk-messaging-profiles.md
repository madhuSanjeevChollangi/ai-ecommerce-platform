# ADR-072: Native Kafka and Floci MSK messaging profiles

- Status: Accepted
- Recorded status: Accepted; implementation not started, validation pending (section-level, D0-10 s38)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-10](../../baseline/D0-10.md), lines 418-418
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 (Kafka foundation), D0-27 for outbox
- Related ADRs: none stated in the source record
- Referenced by: D0-11

## Source record

Verbatim: D0-10.md lines 418-418

> | ADR-072 | Native Kafka and Floci MSK messaging profiles | 01–02,29 | One emulator-only profile | Learn Kafka internals; validate simulator separately | 30–32 |

## Referenced source text

The source record is a table row. The decisions and sections it points to follow.

Verbatim: D0-10.md lines 372-372

> | KAFKA-01 | KRaft native Kafka | §30 |

Verbatim: D0-10.md lines 373-373

> | KAFKA-02 | Separate native and Floci MSK profiles | §30 |

Verbatim: D0-10.md lines 400-400

> | KAFKA-29 | Conservative local configuration | §32 |

Verbatim: D0-10.md lines 281-283

> ## 30. Native Kafka development profile
>
> Docker Compose, single broker KRaft, explicit topics, replication 1/min ISR 1, persistent volume, selective startup on 16GB host. Testcontainers for isolated tests. Externalized bootstrap endpoints and credentials. No HA claim; D0-28 validates listeners, advertised addresses, persistence and security.

Verbatim: D0-10.md lines 285-287

> ## 31. Floci MSK simulation profile
>
> Alternative profile, not concurrent mandatory broker. Local AWS API endpoints and fake credentials; same application contracts, externalized broker/security settings. Validate MSK provisioning, endpoint discovery, Kafka protocol, ACLs, producer idempotence, offsets, DLT and recovery; Redpanda-backed behavior is a compatibility hypothesis, not Kafka internals proof. Pin version in D0-13/26. No actual AWS calls; fail closed on unintended endpoints.

Verbatim: D0-10.md lines 289-302

> ## 32. Capacity and performance planning
>
> | Setting | Local | Future production candidate |
> | --- | --- | --- |
> | Brokers | 1 | 3+ |
> | Core partitions | 3 | Benchmark-driven |
> | Low volume partitions | 1 | Benchmark-driven |
> | Replication factor | 1 | 3 |
> | Min ISR | 1 | 2 |
> | Listener concurrency | 1 | Workload-driven |
> | Business retention | 7d | Policy-driven |
> | Max business payload | 256 KiB | Validate |
>
> Uncompressed payload estimate = average messages/s × bytes × 86400 × days × replication. 50/s × 2048 × 86400 × 7 = 61.93 GB before overhead/compression. This is illustrative, not local workload target. Measure disk headroom, fan-out, retry copies and actual average rate. NFR-PER-006 p95 ≤2s includes outbox delay through durable consumer effect, excludes intentional delay/provider waiting. Local 20 RPS benchmark provisional; production targets not proven.
