# ADR-140: Problem Details and codes

- Status: Accepted
- Recorded status: owner-approved design; implementation NOT_RUN.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-18](../../baseline/D0-18.md), lines 302-304
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: Owning MVP
- Related ADRs: none stated in the source record
- Referenced by: D0-19

## Source record

Verbatim: D0-18.md lines 302-304

> ### ADR-140 — Problem Details and codes
>
> Status: owner-approved design; implementation NOT_RUN. Context: REST and frontend contracts. Decision: Use RFC 9457 application/problem+json for applicable REST failures. Preserve D0-16 status and required headers; never return 200 merely to conceal a request failure. Use uppercase snake case domain-owned codes; never derive from exception class names. Document owner, category, type URI, status, safe message, retry, severity, recovery and requirement links. Use the explicit mapping below; classify by context rather than exception type alone. Alternative: generic centralized handling without contextual ownership or recovery; rejected because it obscures semantics and weakens isolation. Consequence: service-specific implementation and contract/failure tests required. Trace: ERR-11–15.
