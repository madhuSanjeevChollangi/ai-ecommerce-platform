# ADR-095: Dependency security, license and upgrade governance

- Status: Accepted
- Recorded status: Accepted recommendation; policy implementation pending.
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-13](../../baseline/D0-13.md), lines 981-987
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-24 onward
- Related ADRs: none stated in the source record
- Referenced by: none found

## Source record

Verbatim: D0-13.md lines 981-987

> ### ADR-095 — Dependency security, license and upgrade governance
>
> - **Context:** Security patches, lifecycle support, source-available licenses and metered provider behavior evolve.
> - **Decision:** Versioned inventories, SBOM, current advisory/license scans, controlled upgrade PRs, explicit exception approvals, rollback artifacts and test evidence; no unapproved cloud/paid tool.
> - **Alternatives:** Fixed versions forever, auto-upgrade all dependencies, ignore license/cost/compatibility.
> - **Consequences:** Maintained baseline and auditable decisions, requires periodic review and evidence.
> - **Validation:** TC13-06/45–48, §34. **Status:** Accepted recommendation; policy implementation pending.
