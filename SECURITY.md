# Security

**Private reporting channel: not yet configured.** Do not post vulnerability details in public issues, pull requests or discussions.

The intended channel is GitHub private vulnerability reporting, to be enabled and verified after the repository exists. Once it is, use **Security > Report a vulnerability** and include the affected file or component, impact, and reproduction steps with synthetic data. Until then, open an issue that only asks for a private contact, with no technical details.

## If a secret is exposed
1. Stop publishing or merging.
2. Revoke or rotate the credential first.
3. Assess exposure, assuming public copies may persist.
4. Clean up only with owner authorization; record what happened without repeating the value.

Use synthetic data only. See [secret hygiene](docs/security/README.md).
