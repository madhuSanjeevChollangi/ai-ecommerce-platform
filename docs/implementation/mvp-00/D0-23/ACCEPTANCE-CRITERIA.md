# D0-23 acceptance criteria (public summary)

60 scenarios, INIT-T001 to INIT-T060, grouped by phase.

| Scenarios | Phase | Expected outcome |
|---|---|---|
| T001-T006 | P0 | Read-only preflight finds tools, root safety and scope; nothing changes |
| T007-T012 | P2 | Safe local initialization on an unborn main; local identity only; unsafe paths stop |
| T013-T018 | P1 | Baseline digests verified, altered copies detected, publication classified, ADR inventory unique and complete |
| T019-T024 | P2-P4 | Required content and license present; templates, indexes and scope verified |
| T025-T030 | P3 | Assistant instructions loaded and verified; progressive context; conflicts stop work; no unauthorized writes |
| T031-T036 | P4 | Ignore rules, secret scanning (including failure), history and line endings verified on both platforms |
| T037-T042 | P3-P6 | Real fail-closed CI with safe triggers and permissions |
| T043-T048 | P5 | Reviewed, authorized first commit and push to the intended empty remote |
| T049-T054 | P6 | Branch and tag protection, real required check, owner-controlled settings |
| T055-T060 | P7 | Fresh clone passes; evidence complete; owner acceptance before D0-24 |

A scenario passes only with real evidence. NOT_RUN and BLOCKED are never passes.
