# ADR-093: AI model, endpoint and embedding lifecycle

- Status: Candidate
- Recorded status: Candidate model selection, live integration pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 965-971
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: MVP 5
- Related ADRs: none stated in the source record
- Referenced by: none found

## Notes

Model, endpoint and embedding selection remain candidates until their verification gates run.

## Source record

Verbatim: D0-13.md lines 965-971

> ### ADR-093 — AI model, endpoint and embedding lifecycle
>
> - **Context:** Model families, tool-calling support, prices and retention change; provider must not own business authorization.
> - **Decision:** Stable LangChain4j core, separate service, offline fake default; initial gpt-6-luna with explicit Chat Completions reasoning effort none, text-embedding-3-small dimension 1536; live opt-in synthetic, cost/retention/authorization gates. Model or embedding changes evaluated/versioned separately.
> - **Alternatives:** Deprecated model, experimental Responses API by default, model-driven privileged tools, automatic paid-provider fallback.
> - **Consequences:** Provider adapter isolation and low-cost learning, model/API evaluation required; changes may later warrant explicit Responses API integration.
> - **Validation:** TC13-19–24; D0-11 eval/confirmation/data/cost. **Status:** Candidate model selection, live integration pending.
