# ai-ecommerce-platform

A learning-first, production-oriented AI-powered e-commerce platform for a single retailer, planned as one monorepo.

## Status

**Repository foundation only.** Architecture and governance documents are in place. There is no application code, build or runnable service yet.

## Planned direction

Java 21 and Spring Boot microservices built with Maven, a React and TypeScript frontend, a separate AI assistant service using LangChain4j, and local-first development with AWS behaviour simulated locally and no real AWS spend. These are design choices, not implemented features.

## Getting started

Prerequisites today: Git, and Bash or PowerShell. Later milestones add a JDK, Docker and Node.js.

```sh
bash scripts/bash/validate-repository.sh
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
