# Contributing

Workflow: GitHub Flow with trunk-based principles ([D0-21](docs/baseline/D0-21.md)). One protected `main`; short task branches named `type/scope/task-id-short-description`.

- Every change traces to a task, requirement or ADR.
- Conventional Commits; squash merge.
- Solo phase: owner self-review is recorded as evidence, not as an independent approval.
- The `repository-validation` check must pass; a skipped or missing check is not a pass.
- No force push, history rewrite or direct push without explicit owner authorization.
- Never edit `docs/baseline/`; propose a controlled change instead.
- Run `bash scripts/bash/validate-repository.sh` (or the PowerShell script) before asking for review.

AI assistants follow [AGENTS.md](AGENTS.md). Declare AI-assisted changes in the pull request.

## Templates and reporting
Open work with the issue templates and describe changes with the pull request template. Report checks as PASS, FAIL, NOT_RUN or BLOCKED. Report vulnerabilities only as described in [SECURITY.md](SECURITY.md).
