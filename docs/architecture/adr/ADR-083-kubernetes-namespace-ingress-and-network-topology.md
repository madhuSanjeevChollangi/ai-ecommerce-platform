# ADR-083: Kubernetes namespace, ingress and network topology

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 463-467
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 463-467

> ### ADR-083 — Kubernetes namespace, ingress and network topology
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-08–14,21; adopt the corresponding approved controls. Alternative: Flat namespace and direct public services. Consequences: Isolation with policy and routing complexity. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 414-414

> | DEP-08 | Five workload-oriented Kubernetes namespaces |

Verbatim: D0-12.md lines 415-415

> | DEP-09 | Independent stateless application Deployments |

Verbatim: D0-12.md lines 416-416

> | DEP-10 | ClusterIP Services and mandatory first-implementation DNS validation |

Verbatim: D0-12.md lines 417-417

> | DEP-11 | Controlled ingress with separate application gateway responsibilities |

Verbatim: D0-12.md lines 418-418

> | DEP-12 | Future two-AZ public, private application and private data subnet topology |

Verbatim: D0-12.md lines 419-419

> | DEP-13 | Explicitly restricted external provider egress |

Verbatim: D0-12.md lines 420-420

> | DEP-14 | Default-deny network policies with enforcement validation |

Verbatim: D0-12.md lines 427-427

> | DEP-21 | Dedicated workload identities and least-privilege access |

Verbatim: D0-12.md lines 135-137

> ## 13. Kubernetes cluster strategy
>
> Floci EKS primary AWS simulation target, optional Kind for native Kubernetes compatibility. Verify kubeconfig, API access, CoreDNS, CNI, storage and metrics. Unsupported capabilities documented; never fall back to actual AWS. Kind results do not establish EKS management API parity.

Verbatim: D0-12.md lines 139-147

> ## 14. Namespace architecture
>
> | Namespace | Workloads |
> | --- | --- |
> | ecommerce-platform | Gateway, Keycloak, Config, frontend |
> | ecommerce-commerce | Seven commerce services |
> | ecommerce-ai | Agentic AI |
> | ecommerce-infra | Local infrastructure when hosted in cluster |
> | ecommerce-observability | Telemetry stack |

Verbatim: D0-12.md lines 171-173

> ## 17. Ingress and API Gateway
>
> One controlled external entry point routes frontend, commerce API, Keycloak and signed provider callbacks. Ingress handles cluster entry/TLS/host-path routing; Spring Cloud Gateway handles API routing, JWT and rate limits; downstream services independently enforce ownership and authorization. Controller selection D0-13. Do not expose management endpoints publicly.
