# Architecture decision traceability

"Referenced by" is a textual scan of the public baseline. A reference is a pointer, not proof of consistency.

| ADR | Defined in | Referenced by |
|---|---|---|
| [ADR-001](../architecture/adr/ADR-001-java-21.md) | D0-07 | D0-10, D0-14 |
| [ADR-002](../architecture/adr/ADR-002-maven-build-system.md) | D0-07 | D0-10 |
| [ADR-003](../architecture/adr/ADR-003-spring-boot-microservices.md) | D0-07 | D0-10 |
| [ADR-004](../architecture/adr/ADR-004-practical-hexagonal-architecture.md) | D0-07 | D0-10, D0-15 |
| [ADR-005](../architecture/adr/ADR-005-domain-driven-design.md) | D0-07 | D0-10 |
| [ADR-006](../architecture/adr/ADR-006-monorepo-repository-strategy.md) | D0-07 | D0-10 |
| [ADR-007](../architecture/adr/ADR-007-react-and-typescript-frontend.md) | D0-07 | D0-10 |
| [ADR-008](../architecture/adr/ADR-008-single-retailer-business-model.md) | D0-07 | D0-10 |
| [ADR-009](../architecture/adr/ADR-009-service-inventory.md) | D0-07 | D0-10 |
| [ADR-010](../architecture/adr/ADR-010-independent-customer-service.md) | D0-07 | D0-10 |
| [ADR-011](../architecture/adr/ADR-011-product-discovery-within-catalog.md) | D0-07 | D0-10 |
| [ADR-012](../architecture/adr/ADR-012-fulfillment-within-order.md) | D0-07 | D0-10 |
| [ADR-013](../architecture/adr/ADR-013-no-standalone-admin-service.md) | D0-07 | D0-10 |
| [ADR-014](../architecture/adr/ADR-014-technical-shared-libraries-only.md) | D0-07 | D0-10 |
| [ADR-015](../architecture/adr/ADR-015-independent-builds-and-deployments.md) | D0-07 | D0-10 |
| [ADR-016](../architecture/adr/ADR-016-evolutionary-service-extraction.md) | D0-07 | D0-10 |
| [ADR-017](../architecture/adr/ADR-017-rest-synchronous-communication.md) | D0-07 | D0-10 |
| [ADR-018](../architecture/adr/ADR-018-spring-http-interface-clients.md) | D0-07 | D0-10 |
| [ADR-019](../architecture/adr/ADR-019-kafka-asynchronous-communication.md) | D0-07 | D0-10, D0-17 |
| [ADR-020](../architecture/adr/ADR-020-order-owned-saga.md) | D0-07 | D0-09, D0-10, D0-17 |
| [ADR-021](../architecture/adr/ADR-021-polling-transactional-outbox.md) | D0-07 | D0-09, D0-10, D0-15, D0-17 |
| [ADR-022](../architecture/adr/ADR-022-at-least-once-delivery-and-idempotency.md) | D0-07 | D0-09, D0-10, D0-17 |
| [ADR-023](../architecture/adr/ADR-023-dead-letter-topics-and-controlled-replay.md) | D0-07 | D0-10, D0-17 |
| [ADR-024](../architecture/adr/ADR-024-versioned-contracts.md) | D0-07 | D0-10, D0-17 |
| [ADR-025](../architecture/adr/ADR-025-postgresql-primary-database.md) | D0-07 | D0-10 |
| [ADR-026](../architecture/adr/ADR-026-database-per-service.md) | D0-07 | D0-10 |
| [ADR-027](../architecture/adr/ADR-027-shared-local-physical-postgresql.md) | D0-07 | D0-10 |
| [ADR-028](../architecture/adr/ADR-028-flyway-migrations.md) | D0-07 | D0-10 |
| [ADR-029](../architecture/adr/ADR-029-immutable-order-snapshots.md) | D0-07 | D0-10 |
| [ADR-030](../architecture/adr/ADR-030-local-acid-and-eventual-consistency.md) | D0-07 | D0-09, D0-10 |
| [ADR-031](../architecture/adr/ADR-031-floci-first-aws-simulation.md) | D0-07 | D0-10, D0-12 |
| [ADR-032](../architecture/adr/ADR-032-kubernetes-native-service-discovery.md) | D0-07 | D0-10, D0-12 |
| [ADR-033](../architecture/adr/ADR-033-docker-compose-initial-development.md) | D0-07 | D0-10, D0-12 |
| [ADR-034](../architecture/adr/ADR-034-floci-eks-and-optional-kind.md) | D0-07 | D0-10, D0-12 |
| [ADR-035](../architecture/adr/ADR-035-native-kafka-and-floci-msk-profiles.md) | D0-07 | D0-10, D0-12 |
| [ADR-036](../architecture/adr/ADR-036-terraform-and-helm.md) | D0-07 | D0-10, D0-12 |
| [ADR-037](../architecture/adr/ADR-037-selective-service-startup.md) | D0-07 | D0-10, D0-12 |
| [ADR-038](../architecture/adr/ADR-038-deferred-actual-aws-deployment.md) | D0-07 | D0-10, D0-12 |
| [ADR-039](../architecture/adr/ADR-039-keycloak-identity-provider.md) | D0-07 | D0-08, D0-10 |
| [ADR-040](../architecture/adr/ADR-040-oauth2-oidc-and-pkce.md) | D0-07 | D0-08, D0-10 |
| [ADR-041](../architecture/adr/ADR-041-spring-cloud-gateway.md) | D0-07 | D0-08, D0-10 |
| [ADR-042](../architecture/adr/ADR-042-independent-service-authorization.md) | D0-07 | D0-08, D0-10 |
| [ADR-043](../architecture/adr/ADR-043-spring-cloud-config.md) | D0-07 | D0-08, D0-10 |
| [ADR-044](../architecture/adr/ADR-044-secrets-manager-through-floci.md) | D0-07 | D0-08, D0-10 |
| [ADR-045](../architecture/adr/ADR-045-independent-agentic-ai-application.md) | D0-07 | D0-10, D0-11 |
| [ADR-046](../architecture/adr/ADR-046-langchain4j-framework.md) | D0-07 | D0-10, D0-11 |
| [ADR-047](../architecture/adr/ADR-047-openai-with-provider-abstraction.md) | D0-07 | D0-10, D0-11 |
| [ADR-048](../architecture/adr/ADR-048-single-agent-orchestrator.md) | D0-07 | D0-10, D0-11 |
| [ADR-049](../architecture/adr/ADR-049-authorized-tool-based-commerce-access.md) | D0-07 | D0-10, D0-11 |
| [ADR-050](../architecture/adr/ADR-050-read-only-ai-before-controlled-writes.md) | D0-07 | D0-10, D0-11 |
| [ADR-051](../architecture/adr/ADR-051-rag-and-pgvector.md) | D0-07 | D0-10, D0-11 |
| [ADR-052](../architecture/adr/ADR-052-sse-response-streaming.md) | D0-07 | D0-10, D0-11 |
| [ADR-053](../architecture/adr/ADR-053-resilience4j-and-bounded-execution.md) | D0-07 | D0-10, D0-11, D0-15, D0-19 |
| [ADR-054](../architecture/adr/ADR-054-operation-level-failure-isolation.md) | D0-07 | D0-10, D0-11 |
| [ADR-055](../architecture/adr/ADR-055-payment-reconciliation.md) | D0-07 | D0-09, D0-10 |
| [ADR-056](../architecture/adr/ADR-056-kubernetes-health-and-recovery.md) | D0-07 | D0-10 |
| [ADR-057](../architecture/adr/ADR-057-observability-stack.md) | D0-07 | D0-10, D0-19 |
| [ADR-058](../architecture/adr/ADR-058-automated-testing-and-fault-injection.md) | D0-07 | D0-10, D0-15 |
| [ADR-059](../architecture/adr/ADR-059-ci-cd-and-independent-quality-gates.md) | D0-07 | D0-10, D0-15 |
| [ADR-060](../architecture/adr/ADR-060-provider-adapters.md) | D0-07 | D0-10 |
| [ADR-061](../architecture/adr/ADR-061-deferred-caching-and-shared-rate-limits.md) | D0-07 | D0-08, D0-10 |
| [ADR-062](../architecture/adr/ADR-062-no-service-mesh-initially.md) | D0-07 | D0-10 |
| [ADR-063](../architecture/adr/ADR-063-end-to-end-business-operation-identity-and-api-idempotency.md) | D0-09 | D0-10, D0-11, D0-12, D0-13 |
| [ADR-064](../architecture/adr/ADR-064-transactional-inbox-and-kafka-consumer-offset-coordination.md) | D0-09 | D0-10, D0-11, D0-12, D0-13 |
| [ADR-065](../architecture/adr/ADR-065-database-enforced-business-effect-uniqueness.md) | D0-09 | D0-10, D0-11, D0-12, D0-13 |
| [ADR-066](../architecture/adr/ADR-066-idempotency-retention-replay-and-cleanup.md) | D0-09 | D0-10, D0-11, D0-12, D0-13 |
| [ADR-067](../architecture/adr/ADR-067-kafka-topic-topology-and-integration-contract-ownership.md) | D0-10 | D0-11 |
| [ADR-068](../architecture/adr/ADR-068-json-schema-serialization-and-asyncapi-contract-governance.md) | D0-10 | D0-11 |
| [ADR-069](../architecture/adr/ADR-069-kafka-partitioning-ordering-and-consumer-group-strategy.md) | D0-10 | D0-11 |
| [ADR-070](../architecture/adr/ADR-070-lease-based-outbox-publication-and-aggregate-ordering.md) | D0-10 | D0-11 |
| [ADR-071](../architecture/adr/ADR-071-kafka-failure-classification-retry-and-dead-letter-recovery.md) | D0-10 | D0-11 |
| [ADR-072](../architecture/adr/ADR-072-native-kafka-and-floci-msk-messaging-profiles.md) | D0-10 | D0-11 |
| [ADR-073](../architecture/adr/ADR-073-bounded-hybrid-agent-orchestration.md) | D0-11 | none found |
| [ADR-074](../architecture/adr/ADR-074-prompt-model-and-tool-schema-governance.md) | D0-11 | none found |
| [ADR-075](../architecture/adr/ADR-075-conversation-memory-and-personalization-consent.md) | D0-11 | none found |
| [ADR-076](../architecture/adr/ADR-076-approved-source-ingestion-and-rag-lifecycle.md) | D0-11 | none found |
| [ADR-077](../architecture/adr/ADR-077-durable-agent-execution-and-idempotent-recovery.md) | D0-11 | none found |
| [ADR-078](../architecture/adr/ADR-078-trusted-operation-specific-confirmation-and-revalidation.md) | D0-11 | none found |
| [ADR-079](../architecture/adr/ADR-079-atomic-quota-token-and-estimated-cost-governance.md) | D0-11 | none found |
| [ADR-080](../architecture/adr/ADR-080-versioned-ai-evaluation-and-deterministic-release-gates.md) | D0-11 | none found |
| [ADR-081](../architecture/adr/ADR-081-progressive-local-deployment-environment-strategy.md) | D0-12 | D0-13 |
| [ADR-082](../architecture/adr/ADR-082-immutable-container-artifacts-and-resource-governance.md) | D0-12 | D0-13 |
| [ADR-083](../architecture/adr/ADR-083-kubernetes-namespace-ingress-and-network-topology.md) | D0-12 | D0-13 |
| [ADR-084](../architecture/adr/ADR-084-terraform-and-helm-lifecycle-separation.md) | D0-12 | D0-13 |
| [ADR-085](../architecture/adr/ADR-085-independent-ci-cd-and-controlled-local-deployment.md) | D0-12 | D0-13 |
| [ADR-086](../architecture/adr/ADR-086-rolling-releases-migration-compatibility-and-rollback.md) | D0-12 | D0-13 |
| [ADR-087](../architecture/adr/ADR-087-kubernetes-workload-health-scaling-and-recovery.md) | D0-12 | D0-13 |
| [ADR-088](../architecture/adr/ADR-088-floci-capability-validation-and-cloud-cost-protection.md) | D0-12 | D0-13 |
| [ADR-089](../architecture/adr/ADR-089-evidence-based-stable-technology-selection.md) | D0-13 | none found |
| [ADR-090](../architecture/adr/ADR-090-java-spring-platform-bom-and-compatibility-governance.md) | D0-13 | none found |
| [ADR-091](../architecture/adr/ADR-091-centralized-technology-baseline-manifest.md) | D0-13 | none found |
| [ADR-092](../architecture/adr/ADR-092-reproducible-frontend-and-infrastructure-toolchain.md) | D0-13 | none found |
| [ADR-093](../architecture/adr/ADR-093-ai-model-endpoint-and-embedding-lifecycle.md) | D0-13 | none found |
| [ADR-094](../architecture/adr/ADR-094-floci-capability-gates-and-local-fallback-strategy.md) | D0-13 | none found |
| [ADR-095](../architecture/adr/ADR-095-dependency-security-license-and-upgrade-governance.md) | D0-13 | none found |
| [ADR-096](../architecture/adr/ADR-096-public-monorepo-organization-and-repository-governance.md) | D0-14 | none found |
| [ADR-097](../architecture/adr/ADR-097-maven-aggregation-inheritance-and-independent-builds.md) | D0-14 | none found |
| [ADR-098](../architecture/adr/ADR-098-java-package-architecture-and-module-dependency-boundaries.md) | D0-14 | none found |
| [ADR-099](../architecture/adr/ADR-099-shared-technical-library-governance.md) | D0-14 | none found |
| [ADR-100](../architecture/adr/ADR-100-feature-based-frontend-and-contract-ownership.md) | D0-14 | none found |
| [ADR-101](../architecture/adr/ADR-101-immutable-documentation-and-modular-implementation-specifica.md) | D0-14 | none found |
| [ADR-102](../architecture/adr/ADR-102-ai-coding-assistant-context-and-task-governance.md) | D0-14 | none found |
| [ADR-103](../architecture/adr/ADR-103-incremental-repository-initialization-and-cross-platform-aut.md) | D0-14 | none found |
| [ADR-104](../architecture/adr/ADR-104-public-repository-security-and-dependency-aware-ci.md) | D0-14 | D0-15, D0-16 |
| [ADR-105](../architecture/adr/ADR-105-java-formatting-language-features-and-restricted-lombok.md) | D0-15 | none found |
| [ADR-106](../architecture/adr/ADR-106-domain-encapsulation-and-object-oriented-design.md) | D0-15 | none found |
| [ADR-107](../architecture/adr/ADR-107-dependency-injection-and-architectural-port-conventions.md) | D0-15 | none found |
| [ADR-108](../architecture/adr/ADR-108-domain-to-persistence-separation-and-manual-mapping.md) | D0-15 | none found |
| [ADR-109](../architecture/adr/ADR-109-application-transaction-boundaries-and-persistence-coding.md) | D0-15 | none found |
| [ADR-110](../architecture/adr/ADR-110-nullability-exception-and-immutable-object-conventions.md) | D0-15 | none found |
| [ADR-111](../architecture/adr/ADR-111-bounded-concurrency-and-conditional-virtual-thread-adoption.md) | D0-15 | none found |
| [ADR-112](../architecture/adr/ADR-112-java-quality-enforcement-and-test-driven-development.md) | D0-15 | none found |
| [ADR-113](../architecture/adr/ADR-113-secure-ai-assisted-java-implementation-and-review.md) | D0-15 | D0-16 |
| [ADR-114](../architecture/adr/ADR-114-contract-first-rest-api-governance-and-ownership.md) | D0-16 | none found |
| [ADR-115](../architecture/adr/ADR-115-resource-modeling-http-semantics-and-api-versioning.md) | D0-16 | none found |
| [ADR-116](../architecture/adr/ADR-116-request-validation-json-merge-patch-and-response-conventions.md) | D0-16 | none found |
| [ADR-117](../architecture/adr/ADR-117-pagination-filtering-and-data-representation.md) | D0-16 | none found |
| [ADR-118](../architecture/adr/ADR-118-durable-asynchronous-rest-operation-contracts.md) | D0-16 | none found |
| [ADR-119](../architecture/adr/ADR-119-rest-idempotency-and-optimistic-concurrency.md) | D0-16 | none found |
| [ADR-120](../architecture/adr/ADR-120-api-security-visibility-and-service-communication.md) | D0-16 | none found |
| [ADR-121](../architecture/adr/ADR-121-http-caching-rate-limiting-and-resilience.md) | D0-16 | none found |
| [ADR-122](../architecture/adr/ADR-122-business-correlation-and-distributed-tracing.md) | D0-16 | none found |
| [ADR-123](../architecture/adr/ADR-123-agentic-ai-execution-apis-and-typed-sse-lifecycle.md) | D0-16 | none found |
| [ADR-124](../architecture/adr/ADR-124-openapi-compatibility-contract-testing-and-deprecation.md) | D0-16 | none found |
| [ADR-125](../architecture/adr/ADR-125-kafka-message-naming-ownership-and-payload-design.md) | D0-17 | none found |
| [ADR-126](../architecture/adr/ADR-126-contract-first-schemas-and-full-transitive-compatibility.md) | D0-17 | none found |
| [ADR-127](../architecture/adr/ADR-127-repository-managed-schema-governance-and-event-immutability.md) | D0-17 | none found |
| [ADR-128](../architecture/adr/ADR-128-producer-adapters-and-transactional-outbox-implementation.md) | D0-17 | none found |
| [ADR-129](../architecture/adr/ADR-129-consumer-adapters-transactional-inbox-and-durable-business-u.md) | D0-17 | none found |
| [ADR-130](../architecture/adr/ADR-130-consumer-groups-partitioning-concurrency-and-ordering.md) | D0-17 | none found |
| [ADR-131](../architecture/adr/ADR-131-offset-lifecycle-rebalancing-and-controlled-recovery.md) | D0-17 | none found |
| [ADR-132](../architecture/adr/ADR-132-failure-classification-and-ordering-aware-retry-policies.md) | D0-17 | none found |
| [ADR-133](../architecture/adr/ADR-133-subscriber-specific-dlt-quarantine-and-authorized-replay.md) | D0-17 | none found |
| [ADR-134](../architecture/adr/ADR-134-saga-operation-identity-and-external-outcome-reconciliation.md) | D0-17 | none found |
| [ADR-135](../architecture/adr/ADR-135-kafka-security-transport-metadata-and-sensitive-data-handlin.md) | D0-17 | none found |
| [ADR-136](../architecture/adr/ADR-136-topic-provisioning-compression-and-resource-governance.md) | D0-17 | none found |
| [ADR-137](../architecture/adr/ADR-137-kafka-integration-testing-observability-and-ai-implementatio.md) | D0-17 | none found |
| [ADR-138](../architecture/adr/ADR-138-service-owned-hierarchy.md) | D0-18 | D0-19 |
| [ADR-139](../architecture/adr/ADR-139-boundary-translation.md) | D0-18 | D0-19 |
| [ADR-140](../architecture/adr/ADR-140-problem-details-and-codes.md) | D0-18 | D0-19 |
| [ADR-141](../architecture/adr/ADR-141-validation-and-compatibility.md) | D0-18 | D0-19 |
| [ADR-142](../architecture/adr/ADR-142-security-disclosure.md) | D0-18 | D0-19 |
| [ADR-143](../architecture/adr/ADR-143-database-and-rollback.md) | D0-18 | D0-19 |
| [ADR-144](../architecture/adr/ADR-144-concurrency-and-unknown-outcomes.md) | D0-18 | D0-19 |
| [ADR-145](../architecture/adr/ADR-145-downstream-resilience.md) | D0-18 | D0-19 |
| [ADR-146](../architecture/adr/ADR-146-kafka-durable-recovery.md) | D0-18 | D0-19 |
| [ADR-147](../architecture/adr/ADR-147-saga-and-payment.md) | D0-18 | D0-19 |
| [ADR-148](../architecture/adr/ADR-148-ai-provider-tool-sse.md) | D0-18 | D0-19 |
| [ADR-149](../architecture/adr/ADR-149-frontend-recovery.md) | D0-18 | D0-19 |
| [ADR-150](../architecture/adr/ADR-150-logging-and-identity.md) | D0-18 | D0-19 |
| [ADR-151](../architecture/adr/ADR-151-testing-and-ai-governance.md) | D0-18 | D0-19 |
| [ADR-152](../architecture/adr/ADR-152-observability-technology-stack-and-instrumentation-ownership.md) | D0-19 | none found |
| [ADR-153](../architecture/adr/ADR-153-signal-specific-collection-and-telemetry-processing.md) | D0-19 | none found |
| [ADR-154](../architecture/adr/ADR-154-structured-logging-and-diagnostic-context.md) | D0-19 | none found |
| [ADR-155](../architecture/adr/ADR-155-metrics-naming-cardinality-and-histogram-standards.md) | D0-19 | none found |
| [ADR-156](../architecture/adr/ADR-156-distributed-tracing-and-asynchronous-context-propagation.md) | D0-19 | none found |
| [ADR-157](../architecture/adr/ADR-157-trace-sampling-and-exemplar-strategy.md) | D0-19 | none found |
| [ADR-158](../architecture/adr/ADR-158-infrastructure-and-resource-monitoring.md) | D0-19 | none found |
| [ADR-159](../architecture/adr/ADR-159-kafka-outbox-inbox-and-recovery-observability.md) | D0-19 | none found |
| [ADR-160](../architecture/adr/ADR-160-business-workflow-and-payment-reconciliation-monitoring.md) | D0-19 | none found |
| [ADR-161](../architecture/adr/ADR-161-agentic-ai-performance-usage-and-cost-observability.md) | D0-19 | none found |
| [ADR-162](../architecture/adr/ADR-162-ai-quality-safety-and-rag-evaluation-telemetry.md) | D0-19 | none found |
| [ADR-163](../architecture/adr/ADR-163-service-level-indicators-objectives-and-error-budgets.md) | D0-19 | none found |
| [ADR-164](../architecture/adr/ADR-164-alerting-dashboards-and-incident-runbooks.md) | D0-19 | none found |
| [ADR-165](../architecture/adr/ADR-165-telemetry-security-retention-and-audit-independence.md) | D0-19 | none found |
| [ADR-166](../architecture/adr/ADR-166-local-observability-profiles-and-failure-isolation.md) | D0-19 | none found |
| [ADR-167](../architecture/adr/ADR-167-observability-as-code-testing-and-implementation-governance.md) | D0-19 | D0-20 |
| [ADR-168](../architecture/adr/ADR-168-risk-based-testing-architecture.md) | D0-20 | none found |
| [ADR-169](../architecture/adr/ADR-169-java-unit-testing-standard.md) | D0-20 | none found |
| [ADR-170](../architecture/adr/ADR-170-real-dependency-integration-testing.md) | D0-20 | none found |
| [ADR-171](../architecture/adr/ADR-171-database-transaction-and-migration-testing.md) | D0-20 | none found |
| [ADR-172](../architecture/adr/ADR-172-rest-api-and-contract-testing.md) | D0-20 | none found |
| [ADR-173](../architecture/adr/ADR-173-idempotency-and-concurrency-testing.md) | D0-20 | none found |
| [ADR-174](../architecture/adr/ADR-174-kafka-and-event-testing.md) | D0-20 | none found |
| [ADR-175](../architecture/adr/ADR-175-saga-and-external-transaction-testing.md) | D0-20 | none found |
| [ADR-176](../architecture/adr/ADR-176-frontend-and-browser-testing.md) | D0-20 | none found |
| [ADR-177](../architecture/adr/ADR-177-performance-and-scalability-testing.md) | D0-20 | none found |
| [ADR-178](../architecture/adr/ADR-178-resilience-and-recovery-testing.md) | D0-20 | none found |
| [ADR-179](../architecture/adr/ADR-179-security-and-privacy-testing.md) | D0-20 | none found |
| [ADR-180](../architecture/adr/ADR-180-agentic-ai-evaluation-architecture.md) | D0-20 | none found |
| [ADR-181](../architecture/adr/ADR-181-ai-safety-and-streaming-validation.md) | D0-20 | none found |
| [ADR-182](../architecture/adr/ADR-182-test-data-and-environment-isolation.md) | D0-20 | none found |
| [ADR-183](../architecture/adr/ADR-183-ci-quality-gates-and-coverage.md) | D0-20 | none found |
| [ADR-184](../architecture/adr/ADR-184-flaky-test-and-mutation-testing-governance.md) | D0-20 | none found |
| [ADR-185](../architecture/adr/ADR-185-ai-assisted-test-development-governance.md) | D0-20 | none found |
| [ADR-186](../architecture/adr/ADR-186-git-repository-governance.md) | D0-21 | none found |
| [ADR-187](../architecture/adr/ADR-187-branching-architecture.md) | D0-21 | none found |
| [ADR-188](../architecture/adr/ADR-188-branch-lifecycle.md) | D0-21 | none found |
| [ADR-189](../architecture/adr/ADR-189-commit-and-issue-standards.md) | D0-21 | none found |
| [ADR-190](../architecture/adr/ADR-190-pr-and-merge-governance.md) | D0-21 | none found |
| [ADR-191](../architecture/adr/ADR-191-protection-profiles.md) | D0-21 | none found |
| [ADR-192](../architecture/adr/ADR-192-ownership-and-permissions.md) | D0-21 | none found |
| [ADR-193](../architecture/adr/ADR-193-monorepo-impact.md) | D0-21 | none found |
| [ADR-194](../architecture/adr/ADR-194-component-versioning.md) | D0-21 | none found |
| [ADR-195](../architecture/adr/ADR-195-release-governance.md) | D0-21 | none found |
| [ADR-196](../architecture/adr/ADR-196-public-ci-security.md) | D0-21 | none found |
| [ADR-197](../architecture/adr/ADR-197-supply-chain.md) | D0-21 | none found |
| [ADR-198](../architecture/adr/ADR-198-repository-hygiene.md) | D0-21 | none found |
| [ADR-199](../architecture/adr/ADR-199-recovery.md) | D0-21 | none found |
| [ADR-200](../architecture/adr/ADR-200-ai-governance.md) | D0-21 | none found |
| [ADR-201](../architecture/adr/ADR-201-architecture-integrity.md) | D0-21 | D0-22 |
| [ADR-202](../architecture/adr/ADR-202-configuration-architecture.md) | D0-22 | none found |
| [ADR-203](../architecture/adr/ADR-203-configuration-ownership-and-classification.md) | D0-22 | none found |
| [ADR-204](../architecture/adr/ADR-204-config-server-backend-and-versioning.md) | D0-22 | none found |
| [ADR-205](../architecture/adr/ADR-205-bootstrap-dependency-architecture.md) | D0-22 | none found |
| [ADR-206](../architecture/adr/ADR-206-environment-and-provider-profiles.md) | D0-22 | none found |
| [ADR-207](../architecture/adr/ADR-207-property-precedence-and-overrides.md) | D0-22 | none found |
| [ADR-208](../architecture/adr/ADR-208-typed-configuration-and-validation.md) | D0-22 | none found |
| [ADR-209](../architecture/adr/ADR-209-configuration-failure-isolation.md) | D0-22 | none found |
| [ADR-210](../architecture/adr/ADR-210-configuration-refresh-and-rollback.md) | D0-22 | none found |
| [ADR-211](../architecture/adr/ADR-211-secret-storage-and-naming.md) | D0-22 | none found |
| [ADR-212](../architecture/adr/ADR-212-secret-retrieval-and-access-control.md) | D0-22 | none found |
| [ADR-213](../architecture/adr/ADR-213-secret-caching-and-failure-handling.md) | D0-22 | none found |
| [ADR-214](../architecture/adr/ADR-214-credential-rotation-and-revocation.md) | D0-22 | none found |
| [ADR-215](../architecture/adr/ADR-215-container-and-kubernetes-configuration.md) | D0-22 | none found |
| [ADR-216](../architecture/adr/ADR-216-floci-simulation-and-infrastructure-safety.md) | D0-22 | none found |
| [ADR-217](../architecture/adr/ADR-217-ai-payment-and-frontend-configuration.md) | D0-22 | none found |
| [ADR-218](../architecture/adr/ADR-218-configuration-observability-and-drift.md) | D0-22 | none found |
| [ADR-219](../architecture/adr/ADR-219-configuration-governance-and-testing.md) | D0-22 | none found |
| [ADR-220](../architecture/adr/ADR-220-repository-initialization-strategy.md) | D0-23 (private) | none found |
| [ADR-221](../architecture/adr/ADR-221-development-environment.md) | D0-23 (private) | none found |
| [ADR-222](../architecture/adr/ADR-222-architecture-baseline-management.md) | D0-23 (private) | none found |
| [ADR-223](../architecture/adr/ADR-223-incremental-repository-structure.md) | D0-23 (private) | none found |
| [ADR-224](../architecture/adr/ADR-224-ai-coding-assistant-instructions.md) | D0-23 (private) | none found |
| [ADR-225](../architecture/adr/ADR-225-ai-context-management.md) | D0-23 (private) | none found |
| [ADR-226](../architecture/adr/ADR-226-implementation-authorization.md) | D0-23 (private) | none found |
| [ADR-227](../architecture/adr/ADR-227-repository-security.md) | D0-23 (private) | none found |
| [ADR-228](../architecture/adr/ADR-228-incremental-ci-foundation.md) | D0-23 (private) | none found |
| [ADR-229](../architecture/adr/ADR-229-github-bootstrap-and-protection.md) | D0-23 (private) | none found |
| [ADR-230](../architecture/adr/ADR-230-cross-platform-repository-conventions.md) | D0-23 (private) | none found |
| [ADR-231](../architecture/adr/ADR-231-implementation-evidence-and-acceptance.md) | D0-23 (private) | none found |
| [ADR-232](../architecture/adr/ADR-232-maven-aggregation-and-inheritance-architecture.md) | D0-24 (private) | none found |
| [ADR-233](../architecture/adr/ADR-233-framework-neutral-shared-build-parent.md) | D0-24 (private) | none found |
| [ADR-234](../architecture/adr/ADR-234-spring-specific-build-parent.md) | D0-24 (private) | none found |
| [ADR-235](../architecture/adr/ADR-235-java-compiler-and-maven-version-enforcement.md) | D0-24 (private) | none found |
| [ADR-236](../architecture/adr/ADR-236-maven-wrapper-and-reproducible-builds.md) | D0-24 (private) | none found |
| [ADR-237](../architecture/adr/ADR-237-dependency-and-bom-governance.md) | D0-24 (private) | none found |
| [ADR-238](../architecture/adr/ADR-238-plugin-management-and-lifecycle-execution.md) | D0-24 (private) | none found |
| [ADR-239](../architecture/adr/ADR-239-independent-module-versioning-and-packaging.md) | D0-24 (private) | none found |
| [ADR-240](../architecture/adr/ADR-240-microservice-build-dependency-isolation.md) | D0-24 (private) | none found |
| [ADR-241](../architecture/adr/ADR-241-unit-and-integration-testing-lifecycle.md) | D0-24 (private) | none found |
| [ADR-242](../architecture/adr/ADR-242-build-quality-and-architecture-enforcement.md) | D0-24 (private) | none found |
| [ADR-243](../architecture/adr/ADR-243-maven-supply-chain-security.md) | D0-24 (private) | none found |
| [ADR-244](../architecture/adr/ADR-244-targeted-builds-and-dependency-impact-analysis.md) | D0-24 (private) | none found |
| [ADR-245](../architecture/adr/ADR-245-incremental-maven-ci-integration.md) | D0-24 (private) | none found |
| [ADR-246](../architecture/adr/ADR-246-build-profiles-and-runtime-configuration-separation.md) | D0-24 (private) | none found |
| [ADR-247](../architecture/adr/ADR-247-maven-implementation-evidence-and-acceptance.md) | D0-24 (private) | none found |
