# ADR-032: Kubernetes-native service discovery

- Status: Accepted
- Recorded status: Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: First Kubernetes implementation.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-07](../../baseline/D0-07.md), lines 380-388
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Milestone First Kubernetes implementation
- Related ADRs: none stated in the source record
- Referenced by: D0-10, D0-12

## Source record

Verbatim: D0-07.md lines 380-388

> ### ADR-032 — Kubernetes-native service discovery
> **Status:** Accepted approach; implementation not verified; validation pending. Owner: Project Owner. Milestone: First Kubernetes implementation.
> **Context and decision:** Compose DNS initially; Kubernetes Services and CoreDNS mandatory at first Kubernetes implementation, not deferred to MVP 7; no Eureka initially.
> **Alternative (retrospective comparison):** Eureka, Consul or static pod IPs.
> **Rationale and consequences:** Native endpoint updates; DNS/network dependency.
> **Implementation and validation:** Resolve same/cross namespace names, gateway routing, scale, replace pods, exclude unready endpoints, test DNS failure.
> **Traceability:** D0-04, D0-05, D0-06; HLD-06, MSD-13, RES-15.
> **Reconsideration:** Revisit if validation fails, requirements materially change, or measured cost/complexity outweighs the stated benefit; obtain owner approval for material changes.
> **History:** Consolidated from approved baseline; governance accepted 2026-12-24. No new implementation evidence.
