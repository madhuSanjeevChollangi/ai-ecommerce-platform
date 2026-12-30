# D0-23 evidence status (sanitized)

Detailed evidence is private.

| Scenarios | Status |
|---|---|
| Repository validators on the working tree and negative fixtures | Run locally; see `scripts/` to reproduce |
| CI workflow | NOT_RUN |
| Secret scan of candidate files (Gitleaks 8.30.1) | Run locally |
| Staged content scan | Completed on the exact staged content; no unresolved secret findings |
| Git history scan | Required on the actual commit history before publication |
| Hosted CI and fresh-checkout validation | Pending |
| Remaining P5 to P7 scenarios | Pending |
