# ADR-084: Terraform and Helm lifecycle separation

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 469-473
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 469-473

> ### ADR-084 — Terraform and Helm lifecycle separation
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-15–19; adopt the corresponding approved controls. Alternative: One tool for all lifecycles. Consequences: Independent lifecycle ownership; coordinate dependencies. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 421-421

> | DEP-15 | Terraform reusable infrastructure modules |

Verbatim: D0-12.md lines 422-422

> | DEP-16 | Protected environment-specific Terraform state |

Verbatim: D0-12.md lines 423-423

> | DEP-17 | Separate Terraform infrastructure and Helm application lifecycles |

Verbatim: D0-12.md lines 424-424

> | DEP-18 | Reusable Helm chart with independent application releases |

Verbatim: D0-12.md lines 425-425

> | DEP-19 | Controlled infrastructure bootstrap sequence |

Verbatim: D0-12.md lines 231-233

> ## 25. Terraform architecture
>
> Reusable modules for network, EKS, RDS, MSK, S3, ECR, IAM, secrets and observability under `infrastructure/terraform/modules/`; environment `environments/local-floci/` contains provider, main, variables, outputs and example tfvars. Only supported resources provisioned. D0-14 finalizes layout; D0-26 implements.

Verbatim: D0-12.md lines 235-237

> ## 26. Terraform state governance
>
> Pin provider versions and lock file; protected local state per environment initially. State may contain secrets; exclude from Git, restrict access and back up. Review plan before apply; destructive changes require explicit review. Remote state only after validation. Reject actual AWS credentials and destinations.

Verbatim: D0-12.md lines 239-241

> ## 27. Helm application packaging
>
> Terraform owns infrastructure lifecycle; Helm owns application releases. Reusable Spring Boot chart with independent service releases and values; specialized frontend/Keycloak charts as needed. Render/lint and validate manifests before deployment. Pin chart and image versions; no secret values in committed values files.

Verbatim: D0-12.md lines 243-258

> ## 28. Infrastructure bootstrap sequence
>
> 1. Validate prerequisites and emulator endpoints.
> 2. Start Floci/native dependencies.
> 3. Review Terraform plan and safety checks.
> 4. Provision supported resources.
> 5. Establish Kubernetes and CoreDNS.
> 6. Create namespaces, identities, policies.
> 7. Initialize databases, credentials, topics.
> 8. Deploy Config and Keycloak.
> 9. Deploy Gateway and required services.
> 10. Deploy frontend and optional AI.
> 11. Validate discovery, security and workflows.
> 12. Enable applicable telemetry and recovery checks.
>
> Independent releases do not require full bootstrap repetition.
