# ADR-149: Frontend recovery

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 338-340
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 338-340

> ### ADR-149 — Frontend recovery
>
> Status: owner-approved design; implementation NOT_RUN. Context: REST and frontend contracts. Decision: Normalize REST, network, malformed and unknown responses in frontend API layer. Use React Error Boundaries for rendering failures; handle async and event handlers separately. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-21–22.
