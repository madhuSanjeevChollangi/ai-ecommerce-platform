# ADR-076: Approved-source ingestion and RAG lifecycle

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 905-911
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: ADR-051
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 905-911

> ### ADR-076 — Approved-source ingestion and RAG lifecycle
>
> - Context: Policies and semantic products need evidence, version governance and live fact verification.
> - Decision: Scheduled authorized Catalog API and approved policy sources; versioned chunking/embedding metadata; AI-owned exact pgvector retrieval with ACL filters and second check; authoritative live API facts.
> - Alternatives: Shared commerce DB vector tables; Kafka AI consumer; dedicated vector cluster; unreviewed web retrieval.
> - Consequences: Simple ownership and deployments; eventual projection freshness requires reconciliation; ANN/model migration deferred until benchmark.
> - Validation/revisit: AI-T19–24, 39, 47; revisit on demonstrated recall/latency/size limitation. Trace AI-12/17–21/28, ADR-051, FR-AI-031–034/042, NFR-AI-020.
