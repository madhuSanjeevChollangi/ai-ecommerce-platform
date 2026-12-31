# ai-ecommerce-platform

A learning-first, production-oriented AI-powered e-commerce platform for a single retailer, planned as one monorepo.

## Status

**Repository and build foundation.** Governance documents (D0-23, accepted) and the Maven build foundation (D0-24, not yet finally accepted) are in place. There is no application code or runnable service yet.

## Planned direction

Java 21 and Spring Boot microservices built with Maven, a React and TypeScript frontend, a separate AI assistant service using LangChain4j, and local-first development with AWS behaviour simulated locally and no real AWS spend. These are design choices, not implemented features.

## Getting started

Prerequisites today: Git, Bash or PowerShell, and Eclipse Temurin 21.0.13.1+2 for the build (see the [Maven build guide](docs/ai-context/MAVEN-BUILD-GUIDE.md)). Later milestones add Docker and Node.js.

```sh
bash scripts/bash/validate-repository.sh
./mvnw clean verify
```

```powershell
.\scripts\powershell\Validate-Repository.ps1
```

## Documentation

- [Approved architecture baseline](docs/baseline/README.md)
- [Architecture decision records](docs/architecture/adr/README.md)
- [Controlled changes](docs/changes/README.md)
- [Requirements](docs/requirements/README.md) and [traceability](docs/traceability/README.md)
- [AI context](docs/ai-context/INDEX.md) and [assistant instructions](AGENTS.md)
- [Security](docs/security/README.md), [runbooks](docs/runbooks/README.md), [learning notes](learning/README.md)

[Contributing](CONTRIBUTING.md) · [Security policy](SECURITY.md)

## License

Apache License 2.0. See [LICENSE](LICENSE).
