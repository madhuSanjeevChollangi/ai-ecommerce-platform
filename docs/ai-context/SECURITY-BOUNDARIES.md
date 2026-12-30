# Security boundaries

| Class | Handling |
|---|---|
| Public | Approved baseline, ADRs, public registers, code and docs in this repository |
| Private | Implementation specifications D0-23 and D0-24, governance records, execution evidence; kept outside the repository |
| Secret | Credentials, keys, tokens; never stored, printed or sent to an assistant |

- Provider calls: offline by default; live use is opt-in, synthetic and budgeted.
- AWS: explicit local endpoints and synthetic credentials only; block real destinations.
- Publication: review content and staged files before any commit or push. Ignore rules are not a security control.
- Scan with `scripts/bash/scan-secrets.sh` (Gitleaks 8.30.1) before any commit or push. See [security](../security/README.md).
