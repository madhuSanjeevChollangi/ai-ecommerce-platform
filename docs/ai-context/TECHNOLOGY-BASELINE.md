# Technology baseline

Summary of [D0-13](../baseline/D0-13.md) sections 8 to 32, plus CHG-D13-01. All versions are **dated candidates, not verified**. Do not add or change pins here; change them through controlled change.

| Area | Candidate |
|---|---|
| Java | 21, Eclipse Temurin 21.0.13+9 |
| Maven | 3.10.3, Wrapper 3.3.4, Enforcer 3.7.0 |
| Spring | Boot 4.2.1, Cloud 2026.0.1; BOM-managed libraries |
| Testing | JUnit 6 (approved change); Testcontainers through the Boot BOM |
| AI | LangChain4j 1.25.0; see D0-13 section 14 for model and embedding candidates |
| AWS SDK | v2 BOM 2.60.4 |
| Frontend | Node.js 26.15.1, npm 11.21.3, React 19.3.1, TypeScript 7.1.2, Vite 8.4.6 |
| Data and messaging | PostgreSQL 16.16, pgvector 1.0.0, Kafka 4.4.0 |
| Identity | Keycloak 26.8.4 |
| Simulation and IaC | Floci 2.7.0, Terraform 1.17.3, Helm 4.3.3, Kubernetes 1.36 |

Before enabling a component: resolve the artifact, check current advisories, record the effective version and run its checks. Spring Kafka has a conditional security override (D0-13 section 12).
