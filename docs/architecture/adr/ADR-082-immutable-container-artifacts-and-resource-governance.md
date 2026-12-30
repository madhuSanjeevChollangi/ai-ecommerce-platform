# ADR-082: Immutable container artifacts and resource governance

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 457-461
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 457-461

> ### ADR-082 — Immutable container artifacts and resource governance
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-02,03,05,06,26; adopt the corresponding approved controls. Alternative: Mutable latest images. Consequences: Reproducibility and security at cost of version maintenance. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 408-408

> | DEP-02 | Independent immutable container images |

Verbatim: D0-12.md lines 409-409

> | DEP-03 | Multi-stage container builds with non-root runtime |

Verbatim: D0-12.md lines 411-411

> | DEP-05 | Pinned and validated infrastructure image versions |

Verbatim: D0-12.md lines 412-412

> | DEP-06 | Explicit local resource and JVM memory budgets |

Verbatim: D0-12.md lines 432-432

> | DEP-26 | Immutable image tags and digest-based promotion |

Verbatim: D0-12.md lines 112-114

> ## 10. Docker containerization
>
> Independent multi-stage Maven/Java 21 images for services; Node build and lightweight static server for React; official compatible infrastructure images. Build from monorepo context with module dependencies; CI tests must pass before publishing. Use non-root runtime, explicit entrypoint, graceful SIGTERM and .dockerignore. Exact base image and artifact path selected in D0-13/24.

Verbatim: D0-12.md lines 116-118

> ## 11. Container security and image governance
>
> Pin validated versions/digests; scan dependencies and images; generate SBOM; block critical vulnerabilities unless formally accepted. No secrets in build args, layers or logs. Drop capabilities, prohibit privileged ordinary workloads and use read-only root where compatible. Provide writable temporary paths explicitly.

Verbatim: D0-12.md lines 211-213

> ## 20. JVM and container configuration
>
> Initial Java service candidate: CPU request 100m, limit 500m; memory request 256Mi, limit 512Mi; `JAVA_TOOL_OPTIONS=-XX:MaxRAMPercentage=60.0`. Reserve native memory for threads, metaspace and buffers. Tune per workload using D0-20 evidence. AI has independent concurrency and memory bounds.

Verbatim: D0-12.md lines 264-266

> ## 30. Container registry and versioning
>
> Use independent image names such as `ecommerce/order-service:1.0.0` and `:git-a1b2c3d`; prefer digest-based deployment. Validate ECR push/pull or use local registry. No authoritative latest tag; pin Floci after exploration. Preserve provenance from commit to deployed digest.
