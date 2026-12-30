# ADR-135: Kafka security, transport metadata and sensitive data handling

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 1028-1036
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 1028-1036

> ### ADR-135 — Kafka security, transport metadata and sensitive data handling
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Broker access and copied payloads can expose credentials or customer data.
> - **Decision:** Workload identity and scoped ACLs, minimal trace headers, validated envelope, no sensitive/AI credentials or direct AI broker access.
> - **Alternatives not selected:** Shared broker admin identity, forwarding JWT/raw PII, header trust as authorization.
> - **Consequences / controls:** Security profiles, diagnostic minimization and negative tests; no production security claim from local only.
> - **Traceability:** §§51–54; KAF-T51–53.
