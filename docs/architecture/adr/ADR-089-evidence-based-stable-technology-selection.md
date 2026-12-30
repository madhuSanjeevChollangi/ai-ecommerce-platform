# ADR-089: Evidence-based stable technology selection

- Status: Candidate
- Recorded status: Review recommendations accepted; precise selection final approval pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 933-939
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-13 gates G1-G7, before D0-24 acceptance
- Related ADRs: none stated in the source record
- Referenced by: none found

## Notes

Precise version selection is still pending. This ADR remains a candidate.

## Source record

Verbatim: D0-13.md lines 933-939

> ### ADR-089 — Evidence-based stable technology selection
>
> - **Context:** Independently choosing the newest releases can produce unsupported platform pairs and unnecessary learning complexity.
> - **Decision:** Use documented maintained stable release families, official compatibility evidence and mandatory gates, with explicit DOC/CANDIDATE/VERIFIED distinction; select exact core candidates in D0-13.
> - **Alternatives:** Latest-everything, fixed legacy tutorial stack, arbitrary weighted numeric ranking.
> - **Consequences:** Reproducible rationale, but evidence expires and runtime validation remains mandatory.
> - **Validation:** G1–G7 and TC13-01–48; §42 sources. **Status:** Review recommendations accepted; precise selection final approval pending.
