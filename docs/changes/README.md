# Controlled change register

Approved changes are additive unless stated. No approved document is edited. Rows for D0-09 to D0-22 are quoted from the public baseline; status wording is historical (see the baseline errata).

## Effective overrides to remember

- CHG-D13-01: JUnit Jupiter/Platform 6 replaces the earlier JUnit 5 wording. Approved and effective.
- CHG-D23-01: real incremental CI starts in D0-23 (check name `repository-validation`).
- CHG-D20-10: k6 2.4.0 is a later candidate than the 1.8.2 candidate in D0-13; neither is a validated pin.

## [D0-09](../baseline/D0-09.md)

| Change | Affected baseline | Disposition |
| --- | --- | --- |
| CHG-D09-01 | D0-01/02/03 | Add persistence detail for existing duplicate-prevention requirements; no business change |
| CHG-D09-02 | D0-04/05/06 | Formalize inbox, stable operation identity, local constraints; no service changes |
| CHG-D09-03 | D0-07 | Append ADR-063–066 in future repository; original unchanged |
| CHG-D09-04 | D0-08 | Extend replay authorization and confirmation persistence; no security relaxation |
| CHG-D09-05 | All approved deliverables | Apply controlled additive change register prospectively; owner approved |

## [D0-10](../baseline/D0-10.md)

| Change | Affected baseline | Accepted refinement |
| --- | --- | --- |
| CHG-D10-01 | D0-04/05 | Topic ownership and contracts |
| CHG-D10-02 | D0-06 | Retry/DLT/recovery details |
| CHG-D10-03 | D0-07 | ADR-067–072 |
| CHG-D10-04 | D0-08 | Topic/group ACL matrix |
| CHG-D10-05 | D0-09 | Outbox leases, ordering, retention alignment |

## [D0-11](../baseline/D0-11.md)

| Change ID | Affected baseline | Classification and rationale | Impact / disposition |
|---|---|---|---|
| CHG-D11-01 | D0-01 §§10/12 and D0-02 §§5/9/10/12, D0-03 AI invariants | Addition/clarification: bounded history, consent, execution and evaluation defaults | FR/NFR semantics preserved; 50 adversarial slots, 2 active vs 5 offered sessions distinguished; validate MVP 5/6 |
| CHG-D11-02 | D0-04 §14, D0-05 §12; ADR-045–049 | Addition: explicit internal ports, policy and durable worker boundaries | No new deployable or commerce ownership change; implement in AI app |
| CHG-D11-03 | D0-06 §§19–20; ADR-053/054 | Clarification: provider, stream and uncertain action recovery | Separate active deadline from reconciliation, retain confirmed owner outcome |
| CHG-D11-04 | D0-07 ADR governance, D0-09 §40, D0-10 §39 | Addition: ADR-073–080 | Append to repository later with index; retain 72 prior ADRs |
| CHG-D11-05 | D0-08 §§12/22–25 | Addition: 5-minute unclaimed confirmation expiry, trusted UI and provider minimization | No identity/authorization relaxation; prove delegated token contract |
| CHG-D11-06 | D0-09 §§16/27/29/34–37; ADR-063–066 | Addition: execution/action, memory/consent, quota/reservation and embedding version constraints | LLD migrations/retention/recovery tests required; exact model/dimension validation deferred |
| CHG-D11-07 | D0-10 §§8/29/36; ADR-067–072 | Clarification: scheduled authorized Catalog API ingestion, no AI Kafka access | No topics/ACLs added for AI; contract and reconciliation evidence needed |

## [D0-12](../baseline/D0-12.md)

| Change ID | Affected baseline | Additive refinement | Approval | Implementation / validation |
| --- | --- | --- | --- | --- |
| CHG-D12-01 | D0-01/02 | Deployment profiles and local acceptance boundaries | Accepted | Not started / pending |
| CHG-D12-02 | D0-04/05 | Kubernetes workload and namespace topology | Accepted | Not started / pending |
| CHG-D12-03 | D0-06 | Probes, scaling and recovery | Accepted | Not started / pending |
| CHG-D12-04 | D0-07 | Append ADR-081–088 | Accepted | Not started / pending |
| CHG-D12-05 | D0-08 | Network, identity and egress controls | Accepted | Not started / pending |
| CHG-D12-06 | D0-09 | Migration, DB deployment and restoration | Accepted | Not started / pending |
| CHG-D12-07 | D0-10 | Kafka deployment and graceful shutdown | Accepted | Not started / pending |
| CHG-D12-08 | D0-11 | AI isolation and provider connectivity | Accepted | Not started / pending |

## [D0-13](../baseline/D0-13.md)

| Change ID | Affected approved baseline | Refinement / material difference | Disposition / target |
| --- | --- | --- | --- |
| CHG-D13-01 | D0-02 and D0-11 test references | Pin supported Java/Spring platform; recommend **JUnit 6 BOM-managed instead of explicitly named JUnit 5** in D0-02 and D0-11. | Material generation change; explicit final owner approval required. D0-20/24 validate. |
| CHG-D13-02 | D0-04/05 and D0-12 §16–17 | Versioned gateway, runtime, single Traefik candidate and native service discovery conformance; no Eureka. | Additive; first Kubernetes and D0-31. |
| CHG-D13-03 | D0-07, plus D0-06 measurement/upgrade concerns | Add ADR-089–095, compat/evidence policy, no untested capacity promises. | Additive except linked CHG-D13-01; D0-23/20. |
| CHG-D13-04 | D0-08 §12 | Keycloak 26.8.4 and standard V2 exchange candidate; prove actual actor/audience/scope; fail closed. | Additive, conditional security gate D0-29. |
| CHG-D13-05 | D0-09 | PostgreSQL/pgvector/Flyway/Hibernate version policy; preserve all transaction/ownership/dedup invariants. | Additive D0-27/24. |
| CHG-D13-06 | D0-10 | Kafka 4.4.0 native, Boot-managed clients plus conditional Spring Kafka safety fix; Floci Redpanda profile tested independently. | Additive D0-28/26. |
| CHG-D13-07 | D0-11 | LC4j 1.25.0, gpt-6-luna API mode and effort, text-embedding-3-small/1536, price and no real-data gates. | Additive model selection; final owner approval and opt-in eval MVP5/6. |
| CHG-D13-08 | D0-12 | Floci 2.7.0, k3s/Helm/Terraform/SDK and Compose candidates, operation/memory/sidecar and no-cloud checks. FC-01–18 still binding. | Additive D0-25/26, first K8s. |

## [D0-14](../baseline/D0-14.md)

| ID | Affected source | Refinement / rationale | Classification | Owner state | Implementation / validation |
|---|---|---|---|---|---|
| CHG-D14-01 | D0-04, D0-05 | Final repository and service module organization | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-02 | D0-07 | ADR-096–104 | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-03 | D0-08 | Public repository security controls | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-04 | D0-09, D0-10 | Migration and event contract locations; canonical path refinement | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-05 | D0-11 | AI implementation context and runtime prompt organization | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-06 | D0-12 | Infrastructure and configuration hierarchy | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-07 | D0-13 | Technology manifest and version management locations | Additive placement/governance | Review accepted | Not started / Pending |
| CHG-D14-08 | All approved deliverables | Immutable documentation and publication governance | Additive placement/governance | Review accepted | Not started / Pending |

## [D0-15](../baseline/D0-15.md)

| Change ID | Affected approved baseline | Refinement | Classification | Owner disposition | Target / evidence |
|---|---|---|---|---|---|
| CHG-D15-01 | D0-04, D0-05 | Add explicit Java architectural boundary enforcement | Additive | Accepted; prior files unchanged | ArchUnit and Maven negative fixtures; D0-24/33 |
| CHG-D15-02 | D0-06 | Add bounded execution and virtual thread assessment | Additive, virtual threads conditional | Accepted; prior files unchanged | Executor saturation and performance tests; D0-20/24 |
| CHG-D15-03 | D0-07 | Register ADR-105–113 without replacing approved ADRs | Additive | Accepted; prior files unchanged | Controlled repository incorporation; D0-23 |
| CHG-D15-04 | D0-08 | Add secure Java coding and sensitive-data handling | Additive | Accepted; prior files unchanged | Authorization, validation and redaction tests; D0-18/19/20 |
| CHG-D15-05 | D0-09 | Add JPA separation, mapping, entity and transaction conventions | Additive | Accepted; prior files unchanged | PostgreSQL-backed integration and race tests; D0-27 |
| CHG-D15-06 | D0-10 | Add Kafka processing and idempotency coding guardrails | Additive | Accepted; prior files unchanged | Commit/offset, duplicate and crash tests; D0-17/28 |
| CHG-D15-07 | D0-11 | Add deterministic AI tool implementation guardrails | Additive | Accepted; prior files unchanged | Offline tool abuse and provider adapter tests; MVP 5/6 |
| CHG-D15-08 | D0-13 | Record formatter, restricted Lombok, nullability and coverage/quality tooling validation | Additive; exact pins conditional | Accepted; prior files unchanged | Resolve effective POM, compiler and checks; D0-24/20/33 |
| CHG-D15-09 | D0-14 | Add AI instructions and automated Java quality enforcement conventions | Additive | Accepted; prior files unchanged | Update modular instruction/check files via review; D0-23/24/33 |

## [D0-16](../baseline/D0-16.md)

| Change ID | Affected baseline | Refinement | Classification | Disposition | Target / evidence |
|---|---|---|---|---|---|
| CHG-D16-01 | D0-01, D0-02 | API conventions and request constraints, preserve NFR scopes | Additive | Accepted; prior files unchanged | Per-service API and D0-20/24 validation |
| CHG-D16-02 | D0-04, D0-05 | REST visibility, namespaces, contract ownership and native DNS gate | Additive | Accepted; prior files unchanged | D0-23/24/26, route and policy fixtures |
| CHG-D16-03 | D0-06 | HTTP retry, budget, conditional status and durable async acknowledgement | Additive | Accepted; prior files unchanged | D0-19/20, checkout fault and benchmark tests |
| CHG-D16-04 | D0-07 | Register ADR-114–124 without replacing previous decisions | Additive | Accepted; prior files unchanged | D0-23 controlled repository incorporation |
| CHG-D16-05 | D0-08 | API auth, header sanitization, CORS, docs/webhook controls | Additive | Accepted; prior files unchanged | Identity/security LLD, D0-18/20 negative tests |
| CHG-D16-06 | D0-09 | REST key UUID, canonical replay and optimistic concurrency, decimal money | Additive; preserves DB/retention | Accepted; prior files unchanged | D0-27, MVP2–4 local tx/replay/race tests |
| CHG-D16-07 | D0-10 | REST-to-Kafka operation/correlation identity propagation | Additive | Accepted; prior files unchanged | D0-17/28, event and crash/replay tests |
| CHG-D16-08 | D0-11 | Durable AI submission/status and SSE lifecycle candidate refinements; response.delta, comments, resume/status | Additive clarification of candidate route/event labels | Accepted; prior files unchanged | MVP5/6, SSE and confirmation safety tests |
| CHG-D16-09 | D0-12 | Ingress/gateway and controlled runtime docs exposure; D0-12 deployment baseline, SPA security preserved | Additive | Accepted; prior files unchanged | D0-26, K8s routing/access proof |
| CHG-D16-10 | D0-13 | OpenAPI 3.1.x family and compatible tool pins to resolve, JUnit migration already approved | Conditional tooling activation | Accepted; prior files unchanged | D0-24/20/33 effective POM and contract fixtures |
| CHG-D16-11 | D0-14 | Provider-owned contract organization and CI lint/diff provider/consumer gate | Additive | Accepted; prior files unchanged | D0-23/33, path and compatibility evidence |
| CHG-D16-12 | D0-15 | REST inbound/outbound DTO mapping/patch/concurrency and JUnit 6 contract rules | Additive | Accepted; prior files unchanged | D0-24 and owning MVP tests |

## [D0-17](../baseline/D0-17.md)

| Change ID | Affected baseline | References | Accepted disposition | Type / D0-17 trace | Status |
| --- | --- | --- | --- | --- | --- |
| CHG-D17-01 | D0-01/02 | FR-ORD-021, FR-PAY-010/011; NFR-DAT, QA | Messaging reliability and implementation constraints; stable identities, no duplicate effect, measurable proof. | Clarification; D0-17 §§15, 34–36, 59–60 | Accepted design; incorporation pending |
| CHG-D17-02 | D0-03/04/05 | D0-03 §§12,14–15; D0-04 §§8,10,12–13; D0-05 §§17–18,21 | Domain producer/consumer boundaries, ownership and incremental slice implementation. | Clarification; §§6–12, 21, 27, 69 | Accepted design; incorporation pending |
| CHG-D17-03 | D0-06 | §§12–13,17–18,23 | Retry, ordering recovery, backpressure and monitoring; existing numerical gates preserved, pending measurement. | Refinement; §§39–47, 57–58 | Accepted design; incorporation pending |
| CHG-D17-04 | D0-07 | ADR-019–024,035; §§14–19 | Record ADR-125–137 in controlled repository later; no renumbering or modification to approved ADR history. | Additional ADRs; §66 | Accepted design; incorporation pending |
| CHG-D17-05 | D0-08 | §§16,20–21,25,28 | ACL separation, replay authorization, quarantine, sensitive data and transport metadata controls. | Security refinement; §§45–46, 51–54 | Accepted design; incorporation pending |
| CHG-D17-06 | D0-09 | §§7,18,22,34–40 | Inbox/Outbox atomicity, distinct message/operation IDs, durable effect uniqueness, fencing and reconciliation. | Implementation refinement; §§23–26, 34–36, 48–49 | Accepted design; incorporation pending |
| CHG-D17-07 | D0-10 | §§9–11,15–16,21–24,28,32,35–40 | Implement exact approved topology, messageKind and integer schemaVersion, keys, names, 3 additional retries and 7/7/14/30/7 retention. Adopt contract governance and safe targeted recovery; preliminary discrepancies explicitly reconciled, no wire overwrite. | Baseline reconciliation and refinement; §§2, 6–60 | Accepted design; incorporation pending |
| CHG-D17-08 | D0-11 | §§17,30–34,36 | AI read-only scoped API tools; no direct commerce Kafka access or replay; controlled future writes preserve same business intent. | Boundary clarification; §51 | Accepted design; incorporation pending |
| CHG-D17-09 | D0-12 | §§16,22,35,40 | Explicit infrastructure-managed topic provisioning, local profiles, resource controls and Kubernetes DNS. | Deployment refinement; §§55, 58, 61 | Accepted design; incorporation pending |
| CHG-D17-10 | D0-13 | §§12,19,28,30–32,41 | Conditional tooling and LZ4 validation under approved version baseline; CHG-D13-01 JUnit 6 retained, no new version change. | Compatibility gate; §§2, 56, 59, 61 | Accepted design; incorporation pending |
| CHG-D17-11 | D0-14 | §§13,18,21,29,35–38 | Canonical contract paths, technical utilities only when justified, service-local and cross-service tests. | Repository refinement; §§16, 59, 62–63 | Accepted design; incorporation pending |
| CHG-D17-12 | D0-15 | §§25,32,37,40 | Thin adapters, explicit use-case transactions, service-owned DTOs, mandatory messaging-specific AI review/test evidence. | Coding refinement; §§19, 21, 27–28, 59, 63 | Accepted design; incorporation pending |
| CHG-D17-13 | D0-16 | §§23,26–30,34,37,48,51 | Trusted API intent mapping to distinct Kafka identities, durable 202 acceptance, decimal-string monetary fields in new contracts only; preserve existing wire field types. | Cross-boundary refinement; §§2, 15, 50 | Accepted design; incorporation pending |

## [D0-18](../baseline/D0-18.md)

| Change | Affected | Refinement | Status |
|---|---|---|---|
| CHG-D18-01 | D0-01/02 | Functional/NFR failure semantics | Approved additive design; incorporation and validation pending |
| CHG-D18-02 | D0-03/04/05 | Domain ownership and boundaries | Approved additive design; incorporation and validation pending |
| CHG-D18-03 | D0-06 | Retry and degradation | Approved additive design; incorporation and validation pending |
| CHG-D18-04 | D0-07 | ADR-138–151 | Approved additive design; incorporation and validation pending |
| CHG-D18-05 | D0-08 | Security disclosure | Approved additive design; incorporation and validation pending |
| CHG-D18-06 | D0-09 | Database and rollback | Approved additive design; incorporation and validation pending |
| CHG-D18-07 | D0-10 | Saga outcomes | Approved additive design; incorporation and validation pending |
| CHG-D18-08 | D0-11 | AI failures | Approved additive design; incorporation and validation pending |
| CHG-D18-09 | D0-12 | Local failure containment | Approved additive design; incorporation and validation pending |
| CHG-D18-10 | D0-13 | JUnit 6 and compatibility | Approved additive design; incorporation and validation pending |
| CHG-D18-11 | D0-14 | Package and contract ownership | Approved additive design; incorporation and validation pending |
| CHG-D18-12 | D0-15 | Java exceptions | Approved additive design; incorporation and validation pending |
| CHG-D18-13 | D0-16 | RFC 9457 and execution.failed | Approved additive design; incorporation and validation pending |
| CHG-D18-14 | D0-17 | Kafka recovery | Approved additive design; incorporation and validation pending |

## [D0-19](../baseline/D0-19.md)

| ID | Affected baseline | Reference | Approved refinement | D0-19 trace | Status |
| --- | --- | --- | --- | --- | --- |
| CHG-D19-01 | D0-01/02 | FR-ADM-013, FR-AI-021/037; NFR-PER/AVL/OBS/AI/CST | Traceable telemetry and SLI measurement; calendar-month official, rolling operational; retain numeric targets and audit. | §§13–16,30–50 | Accepted design; controlled incorporation pending |
| CHG-D19-02 | D0-03/04/05 | D0-03 §§5,9,17; D0-04 §§17–20; D0-05 §§15,18–19,22 | Service-owned business metrics, owner authority and isolation; no centralized business state. | §§7,10,30–34 | Accepted design; controlled incorporation pending |
| CHG-D19-03 | D0-06 | §§7,11–14,17–23 | Resilience monitoring, retry amplification and actionable alert thresholds; existing deadlines/retry unchanged. | §§23,31,50–56 | Accepted design; controlled incorporation pending |
| CHG-D19-04 | D0-07 | ADR-057/053 and ADR governance | Record ADR-152–167 in future authorized ADR index; no historic overwrite. | §71 | Accepted design; controlled incorporation pending |
| CHG-D19-05 | D0-08 | §§18,25,28 | Source redaction, restricted telemetry egress/access, independent mandatory audit and retention. | §§14–16,60–64 | Accepted design; controlled incorporation pending |
| CHG-D19-06 | D0-09 | §§22,29,34–38,40 | Durable owner-state monitoring, freshness, distinct identities and reconciliation; no telemetry as ledger. | §§13,30–34,43 | Accepted design; controlled incorporation pending |
| CHG-D19-07 | D0-10 | §§11–12,19–23,28,33 | Kafka/Saga monitoring, trace links, D0-17 exact wire and settings preserved. | §§27,31–33 | Accepted design; controlled incorporation pending |
| CHG-D19-08 | D0-11 | §§37–41, privacy/tool policy | AI limits, usage, cost reservation, safety evaluation and sanitized telemetry; no new provider or capabilities. | §§38–46 | Accepted design; controlled incorporation pending |
| CHG-D19-09 | D0-12 | §§15–16,19,36 | Three observability overlays, 1536MiB unmeasured envelope, selective startup/discovery and probes. | §§35–37,58–59 | Accepted design; controlled incorporation pending |
| CHG-D19-10 | D0-13 | §§28–29,32,41; CHG-D13-01 | Managed versions, approved backend/collection choice, actual Loki/Tempo pins and compatibility gated, JUnit 6 unchanged. | §§8,67,74 | Accepted design; controlled incorporation pending |
| CHG-D19-11 | D0-14 | §§7,14,19,23 | Add versioned infrastructure/observability config source, docs/runbooks and justified technical helpers; deployment ownership unchanged. | §§65–66 | Accepted design; controlled incorporation pending |
| CHG-D19-12 | D0-15 | §§9,37–41 | Java managed logging/instrumentation, context propagation, quality and AI self-review. | §§10–13,67–68 | Accepted design; controlled incorporation pending |
| CHG-D19-13 | D0-16 | §§13,34,37,41–42 | W3C and trusted correlation identities, streaming lifecycle/TTFT and execution.failed preserved. | §§24–27,46,48 | Accepted design; controlled incorporation pending |
| CHG-D19-14 | D0-17 | §§7,37–47,54–59 | Kafka age/lag/retries/DLT/replay and trace links; no altered budgets, groups, schema or offsets. | §§27,31,53,56 | Accepted design; controlled incorporation pending |
| CHG-D19-15 | D0-18 | §§9–10,16–17,19 | Severity/diagnostic signals and expected rejection vs technical failure, RFC 9457 and SSE preserved. | §§11–16,46,48,52 | Accepted design; controlled incorporation pending |

## [D0-20](../baseline/D0-20.md)

| Change ID | Affected baseline | Refinement |
|---|---|---|
| CHG-D20-01 | D0-01/02 | Functional and NFR traceability and evidence gates |
| CHG-D20-02 | D0-03/04/05 | Domain and service-specific test responsibilities |
| CHG-D20-03 | D0-06 | Reproducible fault injection and recovery evidence |
| CHG-D20-04 | D0-07 | Future authorized ADR-168–185 index incorporation |
| CHG-D20-05 | D0-08 | Negative security and ownership validation |
| CHG-D20-06 | D0-09 | Real commit, idempotency and concurrent tests |
| CHG-D20-07 | D0-10 | Kafka crash/history verification |
| CHG-D20-08 | D0-11 | AI evaluation and opt-in execution evidence |
| CHG-D20-09 | D0-12 | Separate native/Floci/Kubernetes validation |
| CHG-D20-10 | D0-13 | Conditional tool compatibility; k6 2.4.0 candidate over earlier 1.8.2 candidate; no validated pin yet |
| CHG-D20-11 | D0-14 | Test profiles and evidence organization |
| CHG-D20-12 | D0-15 | Enforcement of unit/quality and selective mutation checks |
| CHG-D20-13 | D0-16 | REST, conditional update and SSE contract tests |
| CHG-D20-14 | D0-17 | Preserve and prove retry, ordering, ack and replay |
| CHG-D20-15 | D0-18 | RFC 9457 and execution.failed regression |
| CHG-D20-16 | D0-19 | Signal, audit and overhead verification |

## [D0-21](../baseline/D0-21.md)

| Change | Affected D0 | Refinement | Disposition |
| --- | --- | --- | --- |
| CHG-D21-01 | 01,02 | Requirement-linked tasks | Accepted design; NOT_RUN |
| CHG-D21-02 | 03,04,05 | Component ownership and independent releases | Accepted design; NOT_RUN |
| CHG-D21-03 | 06 | Failure impact and recovery | Accepted design; NOT_RUN |
| CHG-D21-04 | 07 | ADR-186–201 incorporation | Accepted design; NOT_RUN |
| CHG-D21-05 | 08 | Repository and CI trust boundaries | Accepted design; NOT_RUN |
| CHG-D21-06 | 09 | Migration and recovery governance | Accepted design; NOT_RUN |
| CHG-D21-07 | 10 | Event impact analysis | Accepted design; NOT_RUN |
| CHG-D21-08 | 11 | AI prompt/model/tool governance | Accepted design; NOT_RUN |
| CHG-D21-09 | 12 | Infrastructure provenance | Accepted design; NOT_RUN |
| CHG-D21-10 | 13 | Dependency compatibility | Accepted design; NOT_RUN |
| CHG-D21-11 | 14 | Ownership/templates/Git configuration | Accepted design; NOT_RUN |
| CHG-D21-12 | 15 | Code-quality enforcement | Accepted design; NOT_RUN |
| CHG-D21-13 | 16,17 | REST/Kafka compatibility | Accepted design; NOT_RUN |
| CHG-D21-14 | 18 | Error and recovery compatibility | Accepted design; NOT_RUN |
| CHG-D21-15 | 19 | Observability release evidence | Accepted design; NOT_RUN |
| CHG-D21-16 | 20 | CI gates and merge evidence | Accepted design; NOT_RUN |

## [D0-22](../baseline/D0-22.md)

| Change ID | Affected baseline | Refinement / owner |
|---|---|---|
| CHG-D22-01 | D0-01/03 | Domain owner config and durable business semantics |
| CHG-D22-02 | D0-02 | Configuration availability/security validation; existing limits preserved |
| CHG-D22-03 | D0-04/05 | Delivery boundaries and independent service config |
| CHG-D22-04 | D0-06 | Bootstrap budget candidate, no replacement of business retry |
| CHG-D22-05 | D0-07 | Future authorized incorporation ADR-202–219 |
| CHG-D22-06 | D0-08 | Secret access, revocation, bootstrap and safe diagnostics |
| CHG-D22-07 | D0-09 | Runtime/migration role separation and recovery |
| CHG-D22-08 | D0-10/17 | Kafka config change, compatible offsets/order/recovery |
| CHG-D22-09 | D0-11 | Provider config and durable limits/cost |
| CHG-D22-10 | D0-12 | Compose/Kube/Floci delivery profiles and guards |
| CHG-D22-11 | D0-13 | Framework/secret compatibility validation; no new pins |
| CHG-D22-12 | D0-14 | Add overlay and runbook subdivisions, standard secret refs |
| CHG-D22-13 | D0-15 | Typed binding/validation |
| CHG-D22-14 | D0-16 | Gateway/client/SSE configuration compatibility |
| CHG-D22-15 | D0-18 | Sanitized config/credential errors |
| CHG-D22-16 | D0-19 | Drift/provenance, audit and redaction |
| CHG-D22-17 | D0-20 | Configuration test catalog and evidence |
| CHG-D22-18 | D0-21 | Configuration-as-code and AI secret-access restrictions |

## D0-23 (public summary of a private specification)

| Change ID | Summary | Related |
|---|---|---|
| CHG-D23-01 | Real incremental repository CI from D0-23, extended as components arrive; full D0-33 pipeline retained | ADR-228 |
| CHG-D23-02 | ADR-220 to ADR-231 and the historical ADR register kept in derived documents; D0-07 unchanged | ADR-222 |
| CHG-D23-03 | Reviewed public scope, secret scanning and private evidence | ADR-227 |
| CHG-D23-04 | Windows local implementation with safe paths and compatibility | ADR-221, ADR-230 |
| CHG-D23-05 | Read-only tool preflight; no unauthorized version upgrades | ADR-221 |
| CHG-D23-06 | Exact root, foundation-only structure and file rules | ADR-220, ADR-223 |
| CHG-D23-07 | Private originals, separate approved public manifest and consolidated ADR index | ADR-222 |
| CHG-D23-08 | Compact canonical assistant entry point and progressive context | ADR-224, ADR-225 |
| CHG-D23-09 | Repository-specific acceptance scenarios and evidence; thresholds not weakened | ADR-231 |
| CHG-D23-10 | Owner-controlled bootstrap, phased protection, scoped permissions | ADR-220, ADR-226, ADR-229 |
| CHG-D23-11 | Public secret protection, unprivileged CI, local-only rules | ADR-227 |
| CHG-D23-12 | Specification approval, implementation authorization and evidence acceptance are separate | ADR-226, ADR-231 |
| CHG-D23-13 | Approved local directory naming; no repository effect and no specification edited | ADR-220 |

## D0-24 (public summary of a private specification)

| Change ID | Summary | Related |
|---|---|---|
| CHG-D24-01 | Dedicated build/ parent structure | ADR-232 to ADR-247 |
| CHG-D24-02 | Separate aggregator and inheritance | ADR-232 to ADR-247 |
| CHG-D24-03 | Neutral AI parent | ADR-232 to ADR-247 |
| CHG-D24-04 | Wrapper and toolchain enforcement | ADR-232 to ADR-247 |
| CHG-D24-05 | BOM ownership and compatibility | ADR-232 to ADR-247 |
| CHG-D24-06 | JUnit 6 lifecycle verification | ADR-232 to ADR-247 |
| CHG-D24-07 | Compiler formatting architecture enforcement | ADR-232 to ADR-247 |
| CHG-D24-08 | Independent app/parent versions | ADR-232 to ADR-247 |
| CHG-D24-09 | Dependency isolation | ADR-232 to ADR-247 |
| CHG-D24-10 | Surefire Failsafe coverage | ADR-232 to ADR-247 |
| CHG-D24-11 | Disposable fixtures | ADR-232 to ADR-247 |
| CHG-D24-12 | Supply chain credentials | ADR-232 to ADR-247 |
| CHG-D24-13 | Incremental cross-platform CI | ADR-232 to ADR-247 |
| CHG-D24-14 | Build/runtime profiles | ADR-232 to ADR-247 |
| CHG-D24-15 | ADR consolidation and traceability | ADR-232 to ADR-247 |
| CHG-D24-16 | Progressive context and acceptance | ADR-232 to ADR-247 |
| CHG-D24-17 | Eclipse Temurin 21.0.13.1+2 replaces 21.0.13+9 (security fix release) | ADR-232 to ADR-247 |
| CHG-D24-18 | Owner checkpoints consolidated into authorization groups; technical gates unchanged | ADR-232 to ADR-247 |
| CHG-D24-19 | Exact build plugin and library version pins approved | ADR-232 to ADR-247 |
| CHG-D24-20 | Trivy and CycloneDX adopted, with a supplementary OSV scan of build plugins | ADR-232 to ADR-247 |
| CHG-D24-21 | `.trivyignore.yaml` and exception governance: exact, owner approved, at most 30 days | ADR-232 to ADR-247 |
| CHG-D24-22 | Sequential, memory-bounded local builds | ADR-232 to ADR-247 |
| CHG-D24-23 | Build implementation conditional on the verified Java installation | ADR-232 to ADR-247 |
| CHG-D24-24 | Implementation decisions: root `build/` tracked, site plugin exempt from pinning, exact Java check, branch name, `integration` profile; container runtime validation deferred to the first service that needs it | ADR-232 to ADR-247 |
| CHG-D24-25 | Security override: lz4-java 1.11.4 and snappy-java 1.1.10.9 in the Spring parent | ADR-232 to ADR-247 |
| CHG-D24-26 | CI, security gate, documentation and pull request work authorized; merge stays with the owner | ADR-232 to ADR-247 |
| CHG-D24-27 | Plugin classpath security overrides for Clean, Resources, JaCoCo, Spring Boot, Dependency, Help and Wrapper plugins; plugin versions unchanged; `aircompressor` not yet adopted | ADR-238, ADR-243 |
| CHG-D24-28 | CycloneDX plugin classpath overrides: Jackson adopted; `cyclonedx-core-java` not yet adopted | ADR-243 |
| CHG-D24-29 | Vulnerability database at most 48 hours old; exception checks in both shells; `security` profile | ADR-243, ADR-246 |
| CHG-D24-30 | Provenance, public document review and Site Plugin research | ADR-243 |
| CHG-D24-31 | Controlled continuation of the security work; merge stays with the owner | ADR-243, ADR-245 |
| CHG-D24-32 | Risk-based plugin security: Site and Wrapper generation plugins are prohibited; their findings are reported and do not block; generation plugin configuration removed | ADR-236, ADR-238, ADR-243 |
| CHG-D24-33 | `cyclonedx-core-java` 11.0.1 adopted with a provenance deviation: publisher key not independently corroborated | ADR-243 |

## Owner decisions (2026-12-30)

| Decision | Effect |
|---|---|
| Initialization sequencing | Local `git init` did not wait for publication clearance. Clearance still gates tracking sensitive content and publishing. |
| Publication classification | D0-13 is part of the public baseline bundle (D0-01 to D0-22), with its content unchanged. |
| Conversation retention | 30 days from the most recent qualifying activity, configurable, no maximum age (see ADR-075). |
