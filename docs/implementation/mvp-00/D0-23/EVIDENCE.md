# D0-23 evidence status (sanitized)

Detailed evidence is private.

| Scenarios | Status |
|---|---|
| Repository validators and negative fixtures | Passed locally and in hosted CI; see `scripts/` to reproduce |
| First hosted CI run | Passed on the published root commit, including the Bash and PowerShell 7 checks on Linux |
| Secret scan of files (Gitleaks 8.30.1) | Passed locally and in hosted CI |
| Staged content scan | Completed on the exact staged content; no unresolved secret findings |
| Git history scan | Completed on the published history, locally and in hosted CI; no unresolved secret findings |
| Branch and tag protection, required check | Active; merging blocked while the check was pending, failed or cancelled. Direct push, force push, deletion and tag changes not exercised |
| Private vulnerability reporting | Enabled |
| Issues labels, milestones and GitHub Project | Configured |
| Post-merge hosted CI after P6 | Passed |
| Fresh-checkout validation (P7) | Passed on the revision preceding this update: anonymous clone, baseline documents unchanged, validators, self-tests and secret scans. PowerShell 7 and Linux evidence is from hosted CI |
| Acceptance scenarios | T001 to T059 passed, some with recorded limitations and one with an approved deviation |
| Final owner review (T060) | Passed; D0-23 accepted and closed |
