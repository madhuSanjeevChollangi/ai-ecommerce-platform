# Implementation workflow

1. Read `AGENTS.md` and [INDEX](INDEX.md).
2. Inspect the working tree and the current phase state; do not assume an earlier authorization still applies.
3. Pick only the sources, ADRs and changes the task needs.
4. Fill in [TASK-TEMPLATE](TASK-TEMPLATE.md) and request the needed permission.
5. Implement and run the checks that really exist.
6. Self-review the diff, record evidence and the next action.
7. Stop for owner review.

## Checks available now
```sh
bash scripts/bash/validate-repository.sh            # validate the repository
bash scripts/bash/validate-repository.sh --self-test
bash scripts/bash/scan-secrets.sh                    # needs the pinned scanner
```
PowerShell: `scripts/powershell/Validate-Repository.ps1` and `-SelfTest`.

## Lookup example
Task: "design the Order Service consumer." Read: D0-05 (ownership), D0-09 (transactions), D0-10 and D0-17 (topics, retry), D0-15, D0-18, D0-20, and ADR-064, ADR-065, ADR-129, ADR-132. Do not load the other documents.

Checkpoint to leave behind: task ID, sources used, files changed, checks and results, open questions, next step.

## Rollback
Before the first commit there is no Git history to return to: list created and changed files in the task evidence.
