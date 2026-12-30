# ADR-136: Topic provisioning, compression and resource governance

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 1038-1046
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 1038-1046

> ### ADR-136 — Topic provisioning, compression and resource governance
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Runtime-created topics, large records and unbounded queues destabilize platform.
> - **Decision:** Infrastructure-managed explicit topics, disable auto-creation, approved retention/size, LZ4 conditional, resource/backpressure limits; profile validation.
> - **Alternatives not selected:** Implicit creation or arbitrary broker/config changes, unconditional compression.
> - **Consequences / controls:** More deliberate setup; native local evidence, Floci capability gate and controlled migrations.
> - **Traceability:** §§55–58, 61; KAF-T40, T54–56, T59.
