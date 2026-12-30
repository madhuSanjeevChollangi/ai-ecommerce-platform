# Maven interview questions

| Question | Point to make |
|---|---|
| Aggregator or parent? | Reactor membership versus inherited configuration; they can be different files |
| What does importing a BOM add? | Managed versions only, no dependencies |
| Why did my version override not reach a plugin? | Plugins resolve in their own classloader; override the plugin's dependencies |
| Surefire or Failsafe? | Unit versus integration phases, and failing after teardown |
| How do you make builds reproducible? | Pinned tools and versions, fixed output timestamp, compare hashes of repeat builds |
| Is an SBOM a security check? | No. It is an inventory; a scanner evaluates it, and it may omit build tools |
| When may a vulnerability be ignored? | Only narrowly, with an owner, a reason and an expiry that is enforced |
