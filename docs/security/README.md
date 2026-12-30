# Repository security

Sources: [D0-08](../baseline/D0-08.md), [D0-22](../baseline/D0-22.md).

- Keep credentials, keys, local environment files and private material out of the repository.
- `.gitignore` reduces accidents; it does not replace review or scanning.
- Before a commit: review staged names and differences, then scan staged content. Before a push: scan the history to be published.
- The validators include a small pattern check. It is not a secret scanner.

## Secret scanner
Gitleaks **8.30.1** (MIT), from the official [release page](https://github.com/gitleaks/gitleaks/releases/tag/v8.30.1). The maintainer describes the project as feature complete, with security patches only.

| Artifact | SHA-256 |
|---|---|
| gitleaks_8.30.1_windows_x64.zip | `d29144deff3a68aa93ced33dddf84b7fdc26070add4aa0f4513094c8332afc4e` |
| gitleaks_8.30.1_linux_x64.tar.gz | `551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb` |

Verify the checksum before running the binary, keep it outside the repository, then:

```sh
export GITLEAKS=/path/to/gitleaks
bash scripts/bash/scan-secrets.sh             # tracked and unignored files
bash scripts/bash/scan-secrets.sh --staged    # exact staged bytes
bash scripts/bash/scan-secrets.sh --history   # all commits
bash scripts/bash/scan-secrets.sh --self-test
```
Exit code 0 is clean, 1 means findings, 2 means the scan could not run. A clean scan does not prove the absence of private content.
