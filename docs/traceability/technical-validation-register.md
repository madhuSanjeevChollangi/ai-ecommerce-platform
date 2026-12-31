# Technical validation register (public)

Every item is NOT_RUN unless stated.

| Area | Outstanding validation | Gate |
|---|---|---|
| Java, Maven, Spring | Temurin patch and checksum, effective POM, BOM resolution, Spring Kafka advisory applicability | D0-24 |
| Containers and Compose | Engine and plugin compatibility, image digests | D0-25 |
| Floci | Operation matrix, data plane and enforcement, endpoint guard | D0-26 |
| PostgreSQL and pgvector | Image, extension, roles, migrations, backup | D0-27 |
| Kafka | Native broker and Floci MSK semantics | D0-28 |
| Keycloak | Token exchange actor, audience and scope | D0-29 |
| Frontend | Node, TypeScript, Vite peer compatibility and lockfile | MVP 1 frontend |
| AI | Model, endpoint, embedding, cost and evaluation | MVP 5-6 |
| Repository | History scan, hosted CI execution including PowerShell 7, branch protection | D0-23 phases P4 to P6 |

Details: [D0-13](../baseline/D0-13.md) section 42.1.

## D0-24 status

JDK, Wrapper, parent POMs and BOM resolution are validated locally; see [evidence](../implementation/mvp-00/D0-24/EVIDENCE.md). Open: build-plugin advisories, hosted CI, native Linux, and container runtime for Testcontainers (required by the first service milestone that uses it; not waived).
