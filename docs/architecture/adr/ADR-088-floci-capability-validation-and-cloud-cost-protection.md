# ADR-088: Floci capability validation and cloud cost protection

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 493-499
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 493-499

> ### ADR-088 — Floci capability validation and cloud cost protection
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-35,36,38,39; adopt the corresponding approved controls. Alternative: Assume parity or use real AWS fallback. Consequences: Explicit validation and safe failure; some capabilities deferred. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.
>
> 88 accepted ADRs in project; repository integration pending.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 441-441

> | DEP-35 | Technical prevention of accidental real AWS provisioning |

Verbatim: D0-12.md lines 442-442

> | DEP-36 | Explicit Floci capability and enforcement validation |

Verbatim: D0-12.md lines 444-444

> | DEP-38 | Defer service mesh, GitOps and multi-cluster complexity |

Verbatim: D0-12.md lines 445-445

> | DEP-39 | Version-controlled deployment and recovery runbooks |

Verbatim: D0-12.md lines 296-298

> ## 38. Infrastructure cost protection
>
> AWS $0; OpenAI $10 monthly target. Explicit emulator endpoints and dummy credentials, fail closed when missing, deny real AWS provisioning destinations, disable unintended credential discovery, separate opt-in live OpenAI/Stripe test integration. Negative tests must verify no real cloud calls. Do not expose private local control planes.

Verbatim: D0-12.md lines 300-323

> ## 39. Floci compatibility matrix
>
> | ID | Capability | Validation | Status |
> | --- | --- | --- | --- |
> | FC-01 | VPC | Subnet, route and security group APIs | Pending |
> | FC-02 | EC2 | Worker compute representation | Pending |
> | FC-03 | EKS | Cluster lifecycle and access | Pending |
> | FC-04 | EKS | CoreDNS and discovery | Pending |
> | FC-05 | EKS | NetworkPolicy enforcement | Pending |
> | FC-06 | EKS | Metrics and HPA | Pending |
> | FC-07 | RDS | PostgreSQL connectivity | Pending |
> | FC-08 | RDS | pgvector | Pending |
> | FC-09 | RDS | Backup/restore | Pending |
> | FC-10 | MSK | Producer/consumer compatibility | Pending |
> | FC-11 | MSK | Idempotence, ordering, ACLs | Pending |
> | FC-12 | S3 | Object operations and permissions | Pending |
> | FC-13 | ECR | Image push/pull | Pending |
> | FC-14 | IAM | Policy/workload enforcement | Pending |
> | FC-15 | Secrets Manager | Retrieval/rotation | Pending |
> | FC-16 | SES | Simulated email | Pending |
> | FC-17 | CloudWatch | Logs/metrics APIs | Pending |
> | FC-18 | Terraform | Endpoint and lifecycle compatibility | Pending |
>
> D0-13 investigates; D0-26 and relevant foundations verify. API success does not establish data-plane or security parity.
