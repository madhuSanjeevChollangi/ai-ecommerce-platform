# ADR-080: Versioned AI evaluation and deterministic release gates

- Status: Accepted
- Recorded status: Owner-approved recommendation, pending implementation/verification (section-level, D0-11 s47)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-11](../../baseline/D0-11.md), lines 937-943
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5-6
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-11.md lines 937-943

> ### ADR-080 — Versioned AI evaluation and deterministic release gates
>
> - Context: LLM output varies and aggregate quality alone can hide safety failures.
> - Decision: Maintain versioned synthetic fixtures, expected tool and business results, adversarial cases plus RAG/confirmation/failure suites; deterministic hard gates, optional calibrated model judging for subjective relevance; offline CI and separate opt-in live evaluation.
> - Alternatives: Manual spot checks only; LLM judge as sole gate; unversioned evaluation.
> - Consequences: Repeatable regression evidence and clear limits; dataset maintenance and live-run cost. No statistical guarantee of universal safety.
> - Validation/revisit: AI-T07–17, 19–24, 28–36, 46–48; expand on defects and new tools. Trace AI-35/36, NFR-AI-005–008/017/020, NFR-QA-007.
