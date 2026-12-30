# ADR-131: Offset lifecycle, rebalancing and controlled recovery

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 988-996
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 988-996

> ### ADR-131 — Offset lifecycle, rebalancing and controlled recovery
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Missing offsets and rebalances can silently skip or repeat events.
> - **Decision:** Explicit initial/recovery offset approval, established none, no auto-commit, commit after durable effect, safe shutdown/rebalance.
> - **Alternatives not selected:** Default latest for established groups, bulk reset, early acknowledgement.
> - **Consequences / controls:** Fail closed on missing offset, actionable runbooks and supervised recovery.
> - **Traceability:** §§28, 37–38; KAF-T22, T35–40.
