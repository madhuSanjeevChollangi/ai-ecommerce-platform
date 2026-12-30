# ADR-109: Application transaction boundaries and persistence coding

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 783-790
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 783-790

> ### ADR-109 — Application transaction boundaries and persistence coding
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Retries and distributed failures must not create duplicate business effects.
> - **Decision:** Local application use-case transactions, stable operation identities, constraints, outbox/inbox, post-commit acknowledgement and separate provider reconciliation.
> - **Alternatives considered:** Long network transactions and distributed ACID across services rejected.
> - **Consequences:** Atomic local effects but eventual cross-service consistency; crash/retry and concurrency evidence essential.
> - **Traceability and validation:** JAVA-20–21/24–27; JAVA-T14–18/22. D0-09/10. All linked implementation evidence remains NOT_RUN.
