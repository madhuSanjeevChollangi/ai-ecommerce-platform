# ADR-092: Reproducible frontend and infrastructure toolchain

- Status: Candidate
- Recorded status: Accepted recommendation; versions candidate.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 957-963
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-25/D0-26 and frontend introduction
- Related ADRs: none stated in the source record
- Referenced by: none found

## Notes

Frontend and infrastructure versions remain candidates.

## Source record

Verbatim: D0-13.md lines 957-963

> ### ADR-092 — Reproducible frontend and infrastructure toolchain
>
> - **Context:** Java-independent frontend and IaC/runtime tooling have their own release and platform compatibility.
> - **Decision:** Pin supported Node/npm, React/DOM/TS/Vite and test packages, container images/digests, Kubernetes/Helm CLI/runtime, Terraform/providers and AWS SDK v2; modern Compose profiles. Mandate native Service discovery in first Kubernetes implementation, single ingress.
> - **Alternatives:** Floating tags, manual workstation tooling, separate registry/discovery server.
> - **Consequences:** Deterministic builds and profiles; platform-specific image, peer and chart checks needed.
> - **Validation:** TC13-25–38/46/48. **Status:** Accepted recommendation; versions candidate.
