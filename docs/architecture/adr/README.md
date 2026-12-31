# Architecture Decision Records

Living index of ADR-001 to ADR-247. One file per decision. D0-07 and the other approved documents are unchanged.

- ADR-001 to ADR-219 quote their approved source verbatim.
- ADR-220 to ADR-247 are public summaries of private specifications.
- ADR-232 to ADR-247 belong to the D0-24 implementation gate (Maven build foundation).
- Accepted means the design is accepted. It does not mean implemented or verified.
- Candidate decisions (ADR-089, 090, 092, 093) are not approved; see each file.
- Implementation gates that are not quoted from a source are derived from the roadmap.

New decisions use [ADR-TEMPLATE.md](ADR-TEMPLATE.md).

| ADR | Title | Status | Source | Controlled changes | Implementation gate |
|---|---|---|---|---|---|
| [ADR-001](ADR-001-java-21.md) | Java 21 | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-002](ADR-002-maven-build-system.md) | Maven build system | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-003](ADR-003-spring-boot-microservices.md) | Spring Boot microservices | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-004](ADR-004-practical-hexagonal-architecture.md) | Practical Hexagonal Architecture | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-005](ADR-005-domain-driven-design.md) | Domain-Driven Design | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-006](ADR-006-monorepo-repository-strategy.md) | Monorepo repository strategy | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-007](ADR-007-react-and-typescript-frontend.md) | React and TypeScript frontend | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-008](ADR-008-single-retailer-business-model.md) | Single-retailer business model | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-009](ADR-009-service-inventory.md) | Service inventory | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-010](ADR-010-independent-customer-service.md) | Independent Customer Service | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-011](ADR-011-product-discovery-within-catalog.md) | Product Discovery within Catalog | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 2 |
| [ADR-012](ADR-012-fulfillment-within-order.md) | Fulfillment within Order | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 4 |
| [ADR-013](ADR-013-no-standalone-admin-service.md) | No standalone Admin Service | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-014](ADR-014-technical-shared-libraries-only.md) | Technical shared libraries only | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-015](ADR-015-independent-builds-and-deployments.md) | Independent builds and deployments | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-016](ADR-016-evolutionary-service-extraction.md) | Evolutionary service extraction | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-017](ADR-017-rest-synchronous-communication.md) | REST synchronous communication | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-018](ADR-018-spring-http-interface-clients.md) | Spring HTTP Interface clients | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-019](ADR-019-kafka-asynchronous-communication.md) | Kafka asynchronous communication | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-020](ADR-020-order-owned-saga.md) | Order-owned Saga | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-021](ADR-021-polling-transactional-outbox.md) | Polling transactional outbox | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-022](ADR-022-at-least-once-delivery-and-idempotency.md) | At-least-once delivery and idempotency | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-023](ADR-023-dead-letter-topics-and-controlled-replay.md) | Dead letter topics and controlled replay | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-024](ADR-024-versioned-contracts.md) | Versioned contracts | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-025](ADR-025-postgresql-primary-database.md) | PostgreSQL primary database | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-026](ADR-026-database-per-service.md) | Database per service | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-027](ADR-027-shared-local-physical-postgresql.md) | Shared local physical PostgreSQL | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-028](ADR-028-flyway-migrations.md) | Flyway migrations | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-029](ADR-029-immutable-order-snapshots.md) | Immutable order snapshots | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-030](ADR-030-local-acid-and-eventual-consistency.md) | Local ACID and eventual consistency | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 3 |
| [ADR-031](ADR-031-floci-first-aws-simulation.md) | Floci-first AWS simulation | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-032](ADR-032-kubernetes-native-service-discovery.md) | Kubernetes-native service discovery | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone First Kubernetes implementation |
| [ADR-033](ADR-033-docker-compose-initial-development.md) | Docker Compose initial development | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-034](ADR-034-floci-eks-and-optional-kind.md) | Floci EKS and optional Kind | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0/7 |
| [ADR-035](ADR-035-native-kafka-and-floci-msk-profiles.md) | Native Kafka and Floci MSK profiles | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0/7 |
| [ADR-036](ADR-036-terraform-and-helm.md) | Terraform and Helm | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0/7 |
| [ADR-037](ADR-037-selective-service-startup.md) | Selective service startup | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-038](ADR-038-deferred-actual-aws-deployment.md) | Deferred actual AWS deployment | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone Deferred |
| [ADR-039](ADR-039-keycloak-identity-provider.md) | Keycloak identity provider | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-040](ADR-040-oauth2-oidc-and-pkce.md) | OAuth2/OIDC and PKCE | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-041](ADR-041-spring-cloud-gateway.md) | Spring Cloud Gateway | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-042](ADR-042-independent-service-authorization.md) | Independent service authorization | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 1 |
| [ADR-043](ADR-043-spring-cloud-config.md) | Spring Cloud Config | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-044](ADR-044-secrets-manager-through-floci.md) | Secrets Manager through Floci | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-045](ADR-045-independent-agentic-ai-application.md) | Independent Agentic AI application | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5 |
| [ADR-046](ADR-046-langchain4j-framework.md) | LangChain4j framework | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5 |
| [ADR-047](ADR-047-openai-with-provider-abstraction.md) | OpenAI with provider abstraction | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5 |
| [ADR-048](ADR-048-single-agent-orchestrator.md) | Single agent orchestrator | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5 |
| [ADR-049](ADR-049-authorized-tool-based-commerce-access.md) | Authorized tool-based commerce access | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5 |
| [ADR-050](ADR-050-read-only-ai-before-controlled-writes.md) | Read-only AI before controlled writes | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5/6 |
| [ADR-051](ADR-051-rag-and-pgvector.md) | RAG and pgvector | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 6 |
| [ADR-052](ADR-052-sse-response-streaming.md) | SSE response streaming | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 5 |
| [ADR-053](ADR-053-resilience4j-and-bounded-execution.md) | Resilience4j and bounded execution | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-054](ADR-054-operation-level-failure-isolation.md) | Operation-level failure isolation | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-055](ADR-055-payment-reconciliation.md) | Payment reconciliation | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 4 |
| [ADR-056](ADR-056-kubernetes-health-and-recovery.md) | Kubernetes health and recovery | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone First Kubernetes implementation |
| [ADR-057](ADR-057-observability-stack.md) | Observability stack | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-058](ADR-058-automated-testing-and-fault-injection.md) | Automated testing and fault injection | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-059](ADR-059-ci-cd-and-independent-quality-gates.md) | CI/CD and independent quality gates | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0 |
| [ADR-060](ADR-060-provider-adapters.md) | Provider adapters | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 4 |
| [ADR-061](ADR-061-deferred-caching-and-shared-rate-limits.md) | Deferred caching and shared rate limits | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0/7 |
| [ADR-062](ADR-062-no-service-mesh-initially.md) | No service mesh initially | Accepted | [D0-07](../../baseline/D0-07.md) | none mapped | Milestone 0/7 |
| [ADR-063](ADR-063-end-to-end-business-operation-identity-and-api-idempotency.md) | End-to-end business operation identity and API idempotency | Accepted | [D0-09](../../baseline/D0-09.md) | none mapped | D0-27 (PostgreSQL foundation) and owning MVP |
| [ADR-064](ADR-064-transactional-inbox-and-kafka-consumer-offset-coordination.md) | Transactional Inbox and Kafka consumer offset coordination | Accepted | [D0-09](../../baseline/D0-09.md) | none mapped | D0-27 (PostgreSQL foundation) and owning MVP |
| [ADR-065](ADR-065-database-enforced-business-effect-uniqueness.md) | Database-enforced business effect uniqueness | Accepted | [D0-09](../../baseline/D0-09.md) | none mapped | D0-27 (PostgreSQL foundation) and owning MVP |
| [ADR-066](ADR-066-idempotency-retention-replay-and-cleanup.md) | Idempotency retention, replay and cleanup | Accepted | [D0-09](../../baseline/D0-09.md) | none mapped | D0-27 (PostgreSQL foundation) and owning MVP |
| [ADR-067](ADR-067-kafka-topic-topology-and-integration-contract-ownership.md) | Kafka topic topology and integration contract ownership | Accepted | [D0-10](../../baseline/D0-10.md) | none mapped | D0-28 (Kafka foundation), D0-27 for outbox |
| [ADR-068](ADR-068-json-schema-serialization-and-asyncapi-contract-governance.md) | JSON Schema serialization and AsyncAPI contract governance | Accepted | [D0-10](../../baseline/D0-10.md) | none mapped | D0-28 (Kafka foundation), D0-27 for outbox |
| [ADR-069](ADR-069-kafka-partitioning-ordering-and-consumer-group-strategy.md) | Kafka partitioning, ordering and consumer group strategy | Accepted | [D0-10](../../baseline/D0-10.md) | none mapped | D0-28 (Kafka foundation), D0-27 for outbox |
| [ADR-070](ADR-070-lease-based-outbox-publication-and-aggregate-ordering.md) | Lease-based outbox publication and aggregate ordering | Accepted | [D0-10](../../baseline/D0-10.md) | none mapped | D0-28 (Kafka foundation), D0-27 for outbox |
| [ADR-071](ADR-071-kafka-failure-classification-retry-and-dead-letter-recovery.md) | Kafka failure classification, retry and dead-letter recovery | Accepted | [D0-10](../../baseline/D0-10.md) | none mapped | D0-28 (Kafka foundation), D0-27 for outbox |
| [ADR-072](ADR-072-native-kafka-and-floci-msk-messaging-profiles.md) | Native Kafka and Floci MSK messaging profiles | Accepted | [D0-10](../../baseline/D0-10.md) | none mapped | D0-28 (Kafka foundation), D0-27 for outbox |
| [ADR-073](ADR-073-bounded-hybrid-agent-orchestration.md) | Bounded hybrid agent orchestration | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-074](ADR-074-prompt-model-and-tool-schema-governance.md) | Prompt, model and tool schema governance | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-075](ADR-075-conversation-memory-and-personalization-consent.md) | Conversation memory and personalization consent | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-076](ADR-076-approved-source-ingestion-and-rag-lifecycle.md) | Approved-source ingestion and RAG lifecycle | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-077](ADR-077-durable-agent-execution-and-idempotent-recovery.md) | Durable agent execution and idempotent recovery | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-078](ADR-078-trusted-operation-specific-confirmation-and-revalidation.md) | Trusted operation-specific confirmation and revalidation | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-079](ADR-079-atomic-quota-token-and-estimated-cost-governance.md) | Atomic quota, token and estimated-cost governance | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-080](ADR-080-versioned-ai-evaluation-and-deterministic-release-gates.md) | Versioned AI evaluation and deterministic release gates | Accepted | [D0-11](../../baseline/D0-11.md) | none mapped | MVP 5-6 |
| [ADR-081](ADR-081-progressive-local-deployment-environment-strategy.md) | Progressive local deployment environment strategy | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-082](ADR-082-immutable-container-artifacts-and-resource-governance.md) | Immutable container artifacts and resource governance | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-083](ADR-083-kubernetes-namespace-ingress-and-network-topology.md) | Kubernetes namespace, ingress and network topology | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-084](ADR-084-terraform-and-helm-lifecycle-separation.md) | Terraform and Helm lifecycle separation | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-085](ADR-085-independent-ci-cd-and-controlled-local-deployment.md) | Independent CI/CD and controlled local deployment | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-086](ADR-086-rolling-releases-migration-compatibility-and-rollback.md) | Rolling releases, migration compatibility and rollback | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-087](ADR-087-kubernetes-workload-health-scaling-and-recovery.md) | Kubernetes workload health, scaling and recovery | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-088](ADR-088-floci-capability-validation-and-cloud-cost-protection.md) | Floci capability validation and cloud cost protection | Accepted | [D0-12](../../baseline/D0-12.md) | none mapped | D0-25 and D0-26; first Kubernetes implementation |
| [ADR-089](ADR-089-evidence-based-stable-technology-selection.md) | Evidence-based stable technology selection | Candidate | [D0-13](../../baseline/D0-13.md) | none mapped | D0-13 gates G1-G7, before D0-24 acceptance |
| [ADR-090](ADR-090-java-spring-platform-bom-and-compatibility-governance.md) | Java/Spring platform BOM and compatibility governance | Candidate | [D0-13](../../baseline/D0-13.md) | CHG-D13-01 | D0-24 |
| [ADR-091](ADR-091-centralized-technology-baseline-manifest.md) | Centralized technology baseline manifest | Accepted | [D0-13](../../baseline/D0-13.md) | none mapped | D0-24 |
| [ADR-092](ADR-092-reproducible-frontend-and-infrastructure-toolchain.md) | Reproducible frontend and infrastructure toolchain | Candidate | [D0-13](../../baseline/D0-13.md) | none mapped | D0-25/D0-26 and frontend introduction |
| [ADR-093](ADR-093-ai-model-endpoint-and-embedding-lifecycle.md) | AI model, endpoint and embedding lifecycle | Candidate | [D0-13](../../baseline/D0-13.md) | none mapped | MVP 5 |
| [ADR-094](ADR-094-floci-capability-gates-and-local-fallback-strategy.md) | Floci capability gates and local fallback strategy | Accepted | [D0-13](../../baseline/D0-13.md) | none mapped | D0-26 |
| [ADR-095](ADR-095-dependency-security-license-and-upgrade-governance.md) | Dependency security, license and upgrade governance | Accepted | [D0-13](../../baseline/D0-13.md) | none mapped | D0-24 onward |
| [ADR-096](ADR-096-public-monorepo-organization-and-repository-governance.md) | Public monorepo organization and repository governance | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-097](ADR-097-maven-aggregation-inheritance-and-independent-builds.md) | Maven aggregation, inheritance and independent builds | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-098](ADR-098-java-package-architecture-and-module-dependency-boundaries.md) | Java package architecture and module dependency boundaries | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-099](ADR-099-shared-technical-library-governance.md) | Shared technical library governance | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-100](ADR-100-feature-based-frontend-and-contract-ownership.md) | Feature-based frontend and contract ownership | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-101](ADR-101-immutable-documentation-and-modular-implementation-specifica.md) | Immutable documentation and modular implementation specifications | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-102](ADR-102-ai-coding-assistant-context-and-task-governance.md) | AI coding assistant context and task governance | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-103](ADR-103-incremental-repository-initialization-and-cross-platform-aut.md) | Incremental repository initialization and cross-platform automation | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-104](ADR-104-public-repository-security-and-dependency-aware-ci.md) | Public repository security and dependency-aware CI | Accepted | [D0-14](../../baseline/D0-14.md) | none mapped | D0-23 and D0-24 |
| [ADR-105](ADR-105-java-formatting-language-features-and-restricted-lombok.md) | Java formatting, language features and restricted Lombok | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-106](ADR-106-domain-encapsulation-and-object-oriented-design.md) | Domain encapsulation and object-oriented design | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-107](ADR-107-dependency-injection-and-architectural-port-conventions.md) | Dependency injection and architectural port conventions | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-108](ADR-108-domain-to-persistence-separation-and-manual-mapping.md) | Domain-to-persistence separation and manual mapping | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-109](ADR-109-application-transaction-boundaries-and-persistence-coding.md) | Application transaction boundaries and persistence coding | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-110](ADR-110-nullability-exception-and-immutable-object-conventions.md) | Nullability, exception and immutable object conventions | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-111](ADR-111-bounded-concurrency-and-conditional-virtual-thread-adoption.md) | Bounded concurrency and conditional virtual thread adoption | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-112](ADR-112-java-quality-enforcement-and-test-driven-development.md) | Java quality enforcement and test-driven development | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-113](ADR-113-secure-ai-assisted-java-implementation-and-review.md) | Secure AI-assisted Java implementation and review | Accepted | [D0-15](../../baseline/D0-15.md) | none mapped | D0-24 onward |
| [ADR-114](ADR-114-contract-first-rest-api-governance-and-ownership.md) | Contract-first REST API governance and ownership | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-115](ADR-115-resource-modeling-http-semantics-and-api-versioning.md) | Resource modeling, HTTP semantics and API versioning | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-116](ADR-116-request-validation-json-merge-patch-and-response-conventions.md) | Request validation, JSON Merge Patch and response conventions | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-117](ADR-117-pagination-filtering-and-data-representation.md) | Pagination, filtering and data representation | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-118](ADR-118-durable-asynchronous-rest-operation-contracts.md) | Durable asynchronous REST operation contracts | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-119](ADR-119-rest-idempotency-and-optimistic-concurrency.md) | REST idempotency and optimistic concurrency | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-120](ADR-120-api-security-visibility-and-service-communication.md) | API security, visibility and service communication | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-121](ADR-121-http-caching-rate-limiting-and-resilience.md) | HTTP caching, rate limiting and resilience | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-122](ADR-122-business-correlation-and-distributed-tracing.md) | Business correlation and distributed tracing | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-123](ADR-123-agentic-ai-execution-apis-and-typed-sse-lifecycle.md) | Agentic AI execution APIs and typed SSE lifecycle | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-124](ADR-124-openapi-compatibility-contract-testing-and-deprecation.md) | OpenAPI compatibility, contract testing and deprecation | Accepted | [D0-16](../../baseline/D0-16.md) | none mapped | D0-24 and owning MVP |
| [ADR-125](ADR-125-kafka-message-naming-ownership-and-payload-design.md) | Kafka message naming, ownership and payload design | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-126](ADR-126-contract-first-schemas-and-full-transitive-compatibility.md) | Contract-first schemas and full transitive compatibility | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-127](ADR-127-repository-managed-schema-governance-and-event-immutability.md) | Repository-managed schema governance and event immutability | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-128](ADR-128-producer-adapters-and-transactional-outbox-implementation.md) | Producer adapters and transactional Outbox implementation | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-129](ADR-129-consumer-adapters-transactional-inbox-and-durable-business-u.md) | Consumer adapters, transactional Inbox and durable business uniqueness | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-130](ADR-130-consumer-groups-partitioning-concurrency-and-ordering.md) | Consumer groups, partitioning, concurrency and ordering | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-131](ADR-131-offset-lifecycle-rebalancing-and-controlled-recovery.md) | Offset lifecycle, rebalancing and controlled recovery | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-132](ADR-132-failure-classification-and-ordering-aware-retry-policies.md) | Failure classification and ordering-aware retry policies | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-133](ADR-133-subscriber-specific-dlt-quarantine-and-authorized-replay.md) | Subscriber-specific DLT, quarantine and authorized replay | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-134](ADR-134-saga-operation-identity-and-external-outcome-reconciliation.md) | Saga operation identity and external outcome reconciliation | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-135](ADR-135-kafka-security-transport-metadata-and-sensitive-data-handlin.md) | Kafka security, transport metadata and sensitive data handling | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-136](ADR-136-topic-provisioning-compression-and-resource-governance.md) | Topic provisioning, compression and resource governance | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-137](ADR-137-kafka-integration-testing-observability-and-ai-implementatio.md) | Kafka integration testing, observability and AI implementation quality | Accepted | [D0-17](../../baseline/D0-17.md) | none mapped | D0-28 and owning MVP |
| [ADR-138](ADR-138-service-owned-hierarchy.md) | Service-owned hierarchy | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-139](ADR-139-boundary-translation.md) | Boundary translation | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-140](ADR-140-problem-details-and-codes.md) | Problem Details and codes | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-141](ADR-141-validation-and-compatibility.md) | Validation and compatibility | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-142](ADR-142-security-disclosure.md) | Security disclosure | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-143](ADR-143-database-and-rollback.md) | Database and rollback | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-144](ADR-144-concurrency-and-unknown-outcomes.md) | Concurrency and unknown outcomes | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-145](ADR-145-downstream-resilience.md) | Downstream resilience | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-146](ADR-146-kafka-durable-recovery.md) | Kafka durable recovery | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-147](ADR-147-saga-and-payment.md) | Saga and payment | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-148](ADR-148-ai-provider-tool-sse.md) | AI provider/tool/SSE | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-149](ADR-149-frontend-recovery.md) | Frontend recovery | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-150](ADR-150-logging-and-identity.md) | Logging and identity | Accepted | [D0-18](../../baseline/D0-18.md) | none mapped | Owning MVP |
| [ADR-151](ADR-151-testing-and-ai-governance.md) | Testing and AI governance | Accepted | [D0-18](../../baseline/D0-18.md) | CHG-D13-01 | Owning MVP |
| [ADR-152](ADR-152-observability-technology-stack-and-instrumentation-ownership.md) | Observability technology stack and instrumentation ownership | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-153](ADR-153-signal-specific-collection-and-telemetry-processing.md) | Signal-specific collection and telemetry processing | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-154](ADR-154-structured-logging-and-diagnostic-context.md) | Structured logging and diagnostic context | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-155](ADR-155-metrics-naming-cardinality-and-histogram-standards.md) | Metrics naming, cardinality and histogram standards | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-156](ADR-156-distributed-tracing-and-asynchronous-context-propagation.md) | Distributed tracing and asynchronous context propagation | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-157](ADR-157-trace-sampling-and-exemplar-strategy.md) | Trace sampling and exemplar strategy | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-158](ADR-158-infrastructure-and-resource-monitoring.md) | Infrastructure and resource monitoring | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-159](ADR-159-kafka-outbox-inbox-and-recovery-observability.md) | Kafka, Outbox, Inbox and recovery observability | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-160](ADR-160-business-workflow-and-payment-reconciliation-monitoring.md) | Business workflow and payment reconciliation monitoring | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-161](ADR-161-agentic-ai-performance-usage-and-cost-observability.md) | Agentic AI performance, usage and cost observability | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-162](ADR-162-ai-quality-safety-and-rag-evaluation-telemetry.md) | AI quality, safety and RAG evaluation telemetry | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-163](ADR-163-service-level-indicators-objectives-and-error-budgets.md) | Service-level indicators, objectives and error budgets | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-164](ADR-164-alerting-dashboards-and-incident-runbooks.md) | Alerting, dashboards and incident runbooks | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-165](ADR-165-telemetry-security-retention-and-audit-independence.md) | Telemetry security, retention and audit independence | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-166](ADR-166-local-observability-profiles-and-failure-isolation.md) | Local observability profiles and failure isolation | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-167](ADR-167-observability-as-code-testing-and-implementation-governance.md) | Observability as code, testing and implementation governance | Accepted | [D0-19](../../baseline/D0-19.md) | none mapped | D0-32 |
| [ADR-168](ADR-168-risk-based-testing-architecture.md) | Risk-Based Testing Architecture | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-169](ADR-169-java-unit-testing-standard.md) | Java Unit Testing Standard | Accepted | [D0-20](../../baseline/D0-20.md) | CHG-D13-01 | D0-24 onward |
| [ADR-170](ADR-170-real-dependency-integration-testing.md) | Real Dependency Integration Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-171](ADR-171-database-transaction-and-migration-testing.md) | Database Transaction and Migration Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-172](ADR-172-rest-api-and-contract-testing.md) | REST API and Contract Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-173](ADR-173-idempotency-and-concurrency-testing.md) | Idempotency and Concurrency Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-174](ADR-174-kafka-and-event-testing.md) | Kafka and Event Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-175](ADR-175-saga-and-external-transaction-testing.md) | Saga and External Transaction Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-176](ADR-176-frontend-and-browser-testing.md) | Frontend and Browser Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-177](ADR-177-performance-and-scalability-testing.md) | Performance and Scalability Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-178](ADR-178-resilience-and-recovery-testing.md) | Resilience and Recovery Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-179](ADR-179-security-and-privacy-testing.md) | Security and Privacy Testing | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-180](ADR-180-agentic-ai-evaluation-architecture.md) | Agentic AI Evaluation Architecture | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-181](ADR-181-ai-safety-and-streaming-validation.md) | AI Safety and Streaming Validation | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-182](ADR-182-test-data-and-environment-isolation.md) | Test Data and Environment Isolation | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-183](ADR-183-ci-quality-gates-and-coverage.md) | CI Quality Gates and Coverage | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-184](ADR-184-flaky-test-and-mutation-testing-governance.md) | Flaky-Test and Mutation Testing Governance | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-185](ADR-185-ai-assisted-test-development-governance.md) | AI-Assisted Test Development Governance | Accepted | [D0-20](../../baseline/D0-20.md) | none mapped | D0-24 onward |
| [ADR-186](ADR-186-git-repository-governance.md) | Git Repository Governance | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-187](ADR-187-branching-architecture.md) | Branching Architecture | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-188](ADR-188-branch-lifecycle.md) | Branch Lifecycle | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-189](ADR-189-commit-and-issue-standards.md) | Commit and Issue Standards | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-190](ADR-190-pr-and-merge-governance.md) | PR and Merge Governance | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-191](ADR-191-protection-profiles.md) | Protection Profiles | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-192](ADR-192-ownership-and-permissions.md) | Ownership and Permissions | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-193](ADR-193-monorepo-impact.md) | Monorepo Impact | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-194](ADR-194-component-versioning.md) | Component Versioning | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-195](ADR-195-release-governance.md) | Release Governance | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-196](ADR-196-public-ci-security.md) | Public CI Security | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-197](ADR-197-supply-chain.md) | Supply Chain | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-198](ADR-198-repository-hygiene.md) | Repository Hygiene | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-199](ADR-199-recovery.md) | Recovery | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-200](ADR-200-ai-governance.md) | AI Governance | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-201](ADR-201-architecture-integrity.md) | Architecture Integrity | Accepted | [D0-21](../../baseline/D0-21.md) | none mapped | D0-23 |
| [ADR-202](ADR-202-configuration-architecture.md) | Configuration Architecture | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-203](ADR-203-configuration-ownership-and-classification.md) | Configuration Ownership and Classification | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-204](ADR-204-config-server-backend-and-versioning.md) | Config Server Backend and Versioning | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-205](ADR-205-bootstrap-dependency-architecture.md) | Bootstrap Dependency Architecture | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-206](ADR-206-environment-and-provider-profiles.md) | Environment and Provider Profiles | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-207](ADR-207-property-precedence-and-overrides.md) | Property Precedence and Overrides | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-208](ADR-208-typed-configuration-and-validation.md) | Typed Configuration and Validation | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-209](ADR-209-configuration-failure-isolation.md) | Configuration Failure Isolation | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-210](ADR-210-configuration-refresh-and-rollback.md) | Configuration Refresh and Rollback | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-211](ADR-211-secret-storage-and-naming.md) | Secret Storage and Naming | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-212](ADR-212-secret-retrieval-and-access-control.md) | Secret Retrieval and Access Control | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-213](ADR-213-secret-caching-and-failure-handling.md) | Secret Caching and Failure Handling | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-214](ADR-214-credential-rotation-and-revocation.md) | Credential Rotation and Revocation | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-215](ADR-215-container-and-kubernetes-configuration.md) | Container and Kubernetes Configuration | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-216](ADR-216-floci-simulation-and-infrastructure-safety.md) | Floci Simulation and Infrastructure Safety | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-217](ADR-217-ai-payment-and-frontend-configuration.md) | AI, Payment and Frontend Configuration | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-218](ADR-218-configuration-observability-and-drift.md) | Configuration Observability and Drift | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-219](ADR-219-configuration-governance-and-testing.md) | Configuration Governance and Testing | Accepted | [D0-22](../../baseline/D0-22.md) | none mapped | D0-30 |
| [ADR-220](ADR-220-repository-initialization-strategy.md) | Repository initialization strategy | Accepted | D0-23 (private) | CHG-D23-06, CHG-D23-10 | D0-23 |
| [ADR-221](ADR-221-development-environment.md) | Development environment | Accepted | D0-23 (private) | CHG-D23-04, CHG-D23-05 | D0-23 |
| [ADR-222](ADR-222-architecture-baseline-management.md) | Architecture baseline management | Accepted | D0-23 (private) | CHG-D23-02, CHG-D23-07 | D0-23 |
| [ADR-223](ADR-223-incremental-repository-structure.md) | Incremental repository structure | Accepted | D0-23 (private) | CHG-D23-06 | D0-23 |
| [ADR-224](ADR-224-ai-coding-assistant-instructions.md) | AI coding assistant instructions | Accepted | D0-23 (private) | CHG-D23-08 | D0-23 |
| [ADR-225](ADR-225-ai-context-management.md) | AI context management | Accepted | D0-23 (private) | CHG-D23-08 | D0-23 |
| [ADR-226](ADR-226-implementation-authorization.md) | Implementation authorization | Accepted | D0-23 (private) | CHG-D23-10, CHG-D23-12 | D0-23 |
| [ADR-227](ADR-227-repository-security.md) | Repository security | Accepted | D0-23 (private) | CHG-D23-03, CHG-D23-11 | D0-23 |
| [ADR-228](ADR-228-incremental-ci-foundation.md) | Incremental CI foundation | Accepted | D0-23 (private) | CHG-D23-01 | D0-23 |
| [ADR-229](ADR-229-github-bootstrap-and-protection.md) | GitHub bootstrap and protection | Accepted | D0-23 (private) | CHG-D23-10 | D0-23 |
| [ADR-230](ADR-230-cross-platform-repository-conventions.md) | Cross-platform repository conventions | Accepted | D0-23 (private) | CHG-D23-04, CHG-D23-06 | D0-23 |
| [ADR-231](ADR-231-implementation-evidence-and-acceptance.md) | Implementation evidence and acceptance | Accepted | D0-23 (private) | CHG-D23-09, CHG-D23-12 | D0-23 |
| [ADR-232](ADR-232-maven-aggregation-and-inheritance-architecture.md) | Maven Aggregation and Inheritance Architecture | Accepted | D0-24 (private) | CHG-D24-01 | D0-24 |
| [ADR-233](ADR-233-framework-neutral-shared-build-parent.md) | Framework-Neutral Shared Build Parent | Accepted | D0-24 (private) | CHG-D24-02 | D0-24 |
| [ADR-234](ADR-234-spring-specific-build-parent.md) | Spring-Specific Build Parent | Accepted | D0-24 (private) | CHG-D24-03, CHG-D24-25 | D0-24 |
| [ADR-235](ADR-235-java-compiler-and-maven-version-enforcement.md) | Java Compiler and Maven Version Enforcement | Accepted | D0-24 (private) | CHG-D24-04, CHG-D24-17 | D0-24 |
| [ADR-236](ADR-236-maven-wrapper-and-reproducible-builds.md) | Maven Wrapper and Reproducible Builds | Accepted | D0-24 (private) | CHG-D24-04 | D0-24 |
| [ADR-237](ADR-237-dependency-and-bom-governance.md) | Dependency and BOM Governance | Accepted | D0-24 (private) | CHG-D24-05 | D0-24 |
| [ADR-238](ADR-238-plugin-management-and-lifecycle-execution.md) | Plugin Management and Lifecycle Execution | Accepted | D0-24 (private) | CHG-D24-07, CHG-D24-24 | D0-24 |
| [ADR-239](ADR-239-independent-module-versioning-and-packaging.md) | Independent Module Versioning and Packaging | Accepted | D0-24 (private) | CHG-D24-08 | D0-24 |
| [ADR-240](ADR-240-microservice-build-dependency-isolation.md) | Microservice Build Dependency Isolation | Accepted | D0-24 (private) | CHG-D24-09 | D0-24 |
| [ADR-241](ADR-241-unit-and-integration-testing-lifecycle.md) | Unit and Integration Testing Lifecycle | Accepted | D0-24 (private) | CHG-D24-06 | D0-24 |
| [ADR-242](ADR-242-build-quality-and-architecture-enforcement.md) | Build Quality and Architecture Enforcement | Accepted | D0-24 (private) | CHG-D24-10 | D0-24 |
| [ADR-243](ADR-243-maven-supply-chain-security.md) | Maven Supply-Chain Security | Accepted | D0-24 (private) | CHG-D24-12, CHG-D24-20, CHG-D24-21 | D0-24 |
| [ADR-244](ADR-244-targeted-builds-and-dependency-impact-analysis.md) | Targeted Builds and Dependency Impact Analysis | Accepted | D0-24 (private) | CHG-D24-09 | D0-24 |
| [ADR-245](ADR-245-incremental-maven-ci-integration.md) | Incremental Maven CI Integration | Accepted | D0-24 (private) | CHG-D24-13, CHG-D24-26 | D0-24 |
| [ADR-246](ADR-246-build-profiles-and-runtime-configuration-separation.md) | Build Profiles and Runtime Configuration Separation | Accepted | D0-24 (private) | CHG-D24-14 | D0-24 |
| [ADR-247](ADR-247-maven-implementation-evidence-and-acceptance.md) | Maven Implementation Evidence and Acceptance | Accepted | D0-24 (private) | CHG-D24-11 | D0-24 |
