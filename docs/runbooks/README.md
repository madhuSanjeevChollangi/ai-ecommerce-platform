# Runbooks

## Validate the repository
Run `bash scripts/bash/validate-repository.sh` or `scripts/powershell/Validate-Repository.ps1`. Exit code 0 passes, 1 means findings, 2 means the check could not run.

## Baseline mismatch
Stop. Compare the file with its approved original. Restore the approved bytes. Never regenerate the manifest to accept a change.

## Line endings
`.gitattributes` is authoritative. Baseline documents are never converted.

## Recovery
Prefer revert over history rewrite. A push that may have exposed something sensitive follows [SECURITY.md](../../SECURITY.md).

## Initialize a local clone
Set your Git identity for this repository only, keep `core.autocrlf` false, then run the validator before making changes. Do not change global Git configuration for this project.

## Maven build
See [Maven build troubleshooting](maven-build-troubleshooting.md).
