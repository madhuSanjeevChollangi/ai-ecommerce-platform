# ADR-085: Independent CI/CD and controlled local deployment

- Status: Accepted
- Recorded status: Accepted. Implementation: Not started. Validation: Pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-12](../../baseline/D0-12.md), lines 475-479
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25 and D0-26; first Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-13

## Source record

Verbatim: D0-12.md lines 475-479

> ### ADR-085 — Independent CI/CD and controlled local deployment
>
> Decision: Accepted. Implementation: Not started. Validation: Pending.
>
> Context and decision: DEP-24–26,37; adopt the corresponding approved controls. Alternative: Expose local cluster to hosted runner. Consequences: Private control plane; local deployment step. Validate through section 40 tests and section 39 capability checks. Extend existing ADRs; no supersession implied.

## Referenced source text

The source record adopts controls by ID. Those rows and the governing sections follow.

Verbatim: D0-12.md lines 430-430

> | DEP-24 | Path-aware independent CI pipelines |

Verbatim: D0-12.md lines 431-431

> | DEP-25 | GitHub-hosted validation with controlled local deployment |

Verbatim: D0-12.md lines 432-432

> | DEP-26 | Immutable image tags and digest-based promotion |

Verbatim: D0-12.md lines 443-443

> | DEP-37 | No internet exposure of local deployment control planes |

Verbatim: D0-12.md lines 260-262

> ## 29. CI/CD architecture
>
> GitHub Actions path-aware build, compile/unit/static checks, integration/contract tests, image build/SBOM/scan, immutable publication and controlled deployment smoke tests. Hosted runners perform validation; local execution deploys to private Floci/Kubernetes. Optional restricted self-hosted runner later, never expose local control plane to internet. Shared module changes trigger dependent builds. Failed quality gates block promotion.
