# ADR-243: Maven Supply-Chain Security

- Status: Accepted
- Recorded status: accepted design
- Representation: public summary; the authoritative record is a private specification (D0-24, section 9)
- Implementation: Implemented on the D0-24 feature branch; not merged
- Validation: Local validation only; hosted CI not run
- Source: D0-24 (private), ADR-243
- Controlled changes: CHG-D24-12, CHG-D24-20, CHG-D24-21, CHG-D24-27, CHG-D24-28, CHG-D24-29, CHG-D24-30, CHG-D24-31, CHG-D24-32, CHG-D24-33
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24
- Related ADRs: see Controlled changes
- Referenced by: none found

## Context

The build foundation needs an explicit policy for Maven supply-chain security.

## Decision

Trusted sources, external credentials, provenance, approved scanning.

Implementation: Checksum-verified tools, CycloneDX SBOM, Trivy and OSV gates, strict exception policy.

## Alternatives

Rejected: Unrestricted repos and plugins.

## Consequences

Reduced supply-chain risk; review overhead.

## Baseline references

D0-08/22.

## Validation

Self-tests pass locally. Plugin classpath overrides are applied (CHG-D24-27, CHG-D24-28, CHG-D24-33). Plugins are authorized, prohibited or unknown; only findings in tooling used solely by prohibited plugins do not block (CHG-D24-32). Acceptance is recorded in [the D0-24 evidence status](../../implementation/mvp-00/D0-24/EVIDENCE.md).
