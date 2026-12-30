# ADR-111: Bounded concurrency and conditional virtual thread adoption

- Status: Accepted
- Recorded status: Owner accepted in D0-15 review; repository incorporation and implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-15](../../baseline/D0-15.md), lines 801-808
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-15.md lines 801-808

> ### ADR-111 — Bounded concurrency and conditional virtual thread adoption
>
> - **Status:** Owner accepted in D0-15 review; repository incorporation and implementation pending.
> - **Context:** Local resources and downstream capacity must be protected.
> - **Decision:** Conventional bounded execution initially; preserve reactive Gateway; virtual threads only after targeted load/compatibility proof and approval.
> - **Alternatives considered:** Unbounded executors and universal virtual-thread activation rejected.
> - **Consequences:** Predictable resource limits; benchmarks required before changing execution model.
> - **Traceability and validation:** JAVA-33–35; JAVA-T21–22. D0-06/13. All linked implementation evidence remains NOT_RUN.
