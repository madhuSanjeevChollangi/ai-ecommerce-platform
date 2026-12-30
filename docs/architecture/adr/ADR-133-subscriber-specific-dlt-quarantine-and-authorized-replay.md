# ADR-133: Subscriber-specific DLT, quarantine and authorized replay

- Status: Accepted
- Recorded status: Accepted in D0-17 review; implementation validation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-17](../../baseline/D0-17.md), lines 1008-1016
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 and owning MVP
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-17.md lines 1008-1016

> ### ADR-133 — Subscriber-specific DLT, quarantine and authorized replay
>
> **Status:** Accepted in D0-17 review; implementation validation NOT_RUN.
>
> - **Context:** Poison and lost business events require safe recovery without duplicate effects.
> - **Decision:** Source/subscriber routing, sanitized evidence, confirmed recovery publication, prerequisite guard; authorized targeted replay preserve original IDs.
> - **Alternatives not selected:** Single unscoped DLT, auto-replay, dropping malformed records, new key on replay.
> - **Consequences / controls:** Operator process and audit; blocked uncertain effects, no silent offset skipping.
> - **Traceability:** §§42–47; KAF-T46–48, T53.
