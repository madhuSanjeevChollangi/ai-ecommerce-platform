# ADR-087: Kubernetes workload health, scaling and recovery

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 487-491
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 487-491

> ### ADR-087 — Kubernetes workload health, scaling and recovery
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-29–34; adopt the corresponding approved controls. Alternative: Uniform probes and unrestricted scaling. Consequences: Workload-specific tuning and bounded capacity. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 435-435

> | DEP-29 | Separate startup, readiness and liveness probes |

Verbatim: D0-12.md lines 436-436

> | DEP-30 | Graceful termination and consumer shutdown |

Verbatim: D0-12.md lines 437-437

> | DEP-31 | Resource-driven scaling with bounded local replicas |

Verbatim: D0-12.md lines 438-438

> | DEP-32 | Targeted multi-replica and failure recovery testing |

Verbatim: D0-12.md lines 439-439

> | DEP-33 | Independent selectable observability workloads |

Verbatim: D0-12.md lines 440-440

> | DEP-34 | Backup restoration with distributed business reconciliation |

Verbatim: D0-12.md lines 276-278

> ## 33. Health checks and graceful termination
>
> Startup: 5s period, 30 attempts; liveness: 10s period, 3 failures; readiness: 5s period, 3 failures; timeout 2s; termination grace 30s initial. Tune per workload. Liveness process-focused, readiness reflects safe traffic including approved degradation. On SIGTERM stop admission, drain bounded requests, finish or safely abandon Kafka work without premature offset commit; durable recovery resumes unfinished work.

Verbatim: D0-12.md lines 280-282

> ## 34. Scaling and high availability
>
> Local one replica initially; targeted multi-replica tests. Future critical stateless workloads minimum two replicas; core 99.9% and AI 99.5% objectives, not locally proven. HPA uses measured CPU/other metrics with bounded min/max and stabilization. Desired replicas approximately ceil(current replicas × current utilization / target utilization). Kafka consumers limited by partitions; DB connections and AI provider quotas bound scaling. PDB does not protect against all failures.
