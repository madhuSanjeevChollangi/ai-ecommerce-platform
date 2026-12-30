# Approved architecture baseline

These 22 documents are the approved architecture specification for the platform. They are immutable: they are not edited, reformatted or re-encoded. Change happens through controlled changes and new ADRs.

## Documents

| ID | Title |
|---|---|
| D0-01 | [Functional Requirements Specification (FRS)](D0-01.md) |
| D0-02 | [Non-Functional Requirements Specification (NFR)](D0-02.md) |
| D0-03 | [Business Domain Analysis](D0-03.md) |
| D0-04 | [High-Level Design (HLD)](D0-04.md) |
| D0-05 | [Microservice Decomposition](D0-05.md) |
| D0-06 | [Service Dependency & Failure Analysis](D0-06.md) |
| D0-07 | [Architecture Decision Records](D0-07.md) |
| D0-08 | [Security Architecture](D0-08.md) |
| D0-09 | [Data Architecture](D0-09.md) |
| D0-10 | [Kafka Event Architecture](D0-10.md) |
| D0-11 | [Agentic AI Architecture](D0-11.md) |
| D0-12 | [Deployment Architecture](D0-12.md) |
| D0-13 | [Technology Selection & Compatibility Baseline](D0-13.md) |
| D0-14 | [Monorepo Structure and Repository Architecture](D0-14.md) |
| D0-15 | [Java Coding Standards](D0-15.md) |
| D0-16 | [REST API Standards](D0-16.md) |
| D0-17 | [Kafka Event Standards](D0-17.md) |
| D0-18 | [Exception Handling and Error Standards](D0-18.md) |
| D0-19 | [Observability Standards](D0-19.md) |
| D0-20 | [Testing Strategy](D0-20.md) |
| D0-21 | [Git and Branching Standards](D0-21.md) |
| D0-22 | [Configuration and Secrets Standards](D0-22.md) |

## Verifying the documents

[baseline-manifest.sha256](baseline-manifest.sha256) lists the SHA-256 of each public copy, with repository-relative paths. From the repository root:

```sh
sha256sum -c docs/baseline/baseline-manifest.sha256
```

On Windows, `scripts/powershell/Validate-Repository.ps1` performs the same check. A mismatch means a file changed: stop and investigate. Do not regenerate the manifest to make it pass.

## Changes and supersession

The effective rule is the latest approved controlled change, then accepted or superseding ADRs, then these documents. See [controlled changes](../changes/README.md) and the [ADR index](../architecture/adr/README.md). A superseded sentence stays in the original document; the change record states what is effective.

## Historical wording and errata

Documents keep the wording they had when written, including drafting prompts, references to review sessions and version research dated at the time.

| Erratum | Where | Effective position |
|---|---|---|
| E1 | Status lines such as "pending approval" in several documents | Historical. All 22 documents are approved at document level. Individual candidate decisions and technical validation remain open. |
| E2 | [D0-15](D0-15.md), line 40, calls D0-12 "Frontend architecture" | D0-12 is the Deployment Architecture. |
| E3 | JUnit 5 wording in earlier documents, and the open acknowledgement noted in [D0-14](D0-14.md) | The JUnit 6 migration (CHG-D13-01) is approved and effective. |

Versions, prices and model names are dated research, not verified runtime results. References to D0-23 and D0-24 point to private implementation specifications that are not part of this repository.
