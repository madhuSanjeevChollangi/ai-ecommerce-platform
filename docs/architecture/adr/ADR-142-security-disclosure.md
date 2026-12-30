# ADR-142: Security disclosure

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 310-312
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 310-312

> ### ADR-142 — Security disclosure
>
> Status: owner-approved design; implementation NOT_RUN. Context: Security and data integrity. Decision: Use consistent safe account recovery and protected-resource responses. Preserve WWW-Authenticate, Allow and applicable Retry-After. Validate trusted identity, scope, ownership and state; no anonymous privileged fallback. Use consistent 404 concealment where approved; do not confuse invalid authentication with missing resource. Never expose secrets, card data, raw prompts, SQL or sensitive payloads. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-23–27.
