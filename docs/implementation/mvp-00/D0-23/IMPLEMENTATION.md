# D0-23 Repository initialization (public task summary)

The authoritative specification is private. This summary states scope and state.

| Phase | Scope | State |
|---|---|---|
| P0 | Read-only preflight | Done |
| P1 | Private baseline verification and publication review | Accepted with limitations |
| P2 | Local Git initialization and protection files | Accepted |
| P3 | Governance, ADRs, traceability, assistant instructions, validators | Accepted with limitations |
| P4 | Local validation, secret scanning, staging review | Accepted by the owner: local staging and staged-content security validation completed; deferred requirements remain open |
| P5 | First commit, remote creation, first push | Accepted by the owner: the root commit is published |
| P6 | Branch protection and real CI verification | Accepted by the owner with documented limitations: protection active; status pull request squash-merged by the owner; post-merge CI passed |
| P7 | Fresh-clone verification and final acceptance | Completed; D0-23 accepted and closed |

Out of scope: Maven modules (D0-24), application and infrastructure code.

## Current state

- Protection of `main` and release tags is active.
- The one-time unprotected bootstrap window (BOOTSTRAP-001) is closed.
- The P6-only deviation that allowed assistant-performed repository administration is closed. No standing administration or merge authority exists.

## After D0-23

D0-23 is accepted and closed. The build foundation is tracked in [D0-24](../D0-24/IMPLEMENTATION.md).
