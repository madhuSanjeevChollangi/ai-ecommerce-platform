# ADR-113: Secure AI-assisted Java implementation and review

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 819-826
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: D0-16

## Source record

Verbatim: D0-15.md lines 819-826

> ### ADR-113 — Secure AI-assisted Java implementation and review
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Both runtime agent and coding agent are untrusted decision aids, not authorization authorities.
> - **Decision:** Typed tool registry, trusted identity, deterministic checks, bounded execution, safe logs and provider isolation; explain choices, self-review, run required checks and obtain owner review before merge.
> - **Alternatives considered:** Model-controlled identity, unreviewed changes and unrestricted tool execution rejected.
> - **Consequences:** Safer AI implementation and review evidence; additional independent validation remains required.
> - **Traceability and validation:** JAVA-36–42/50–52; JAVA-T23–30/35–36. D0-08/11/14. All linked implementation evidence remains NOT_RUN.
