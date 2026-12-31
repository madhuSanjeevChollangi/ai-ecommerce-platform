# Learning path and interview notes

Non-authoritative. Sources are linked; the baseline wins.

| Topic | Question to be able to answer | Read |
|---|---|---|
| Monorepo vs polyrepo | Why one repository with independent builds? | ADR-006, ADR-015 |
| Database per service | What do you give up without cross-service joins? | ADR-026, D0-09 |
| Outbox and Inbox | Why is at-least-once plus idempotency enough, and when is it not? | ADR-021, ADR-022, ADR-064 |
| Saga | How do you handle an unknown payment outcome? | ADR-020, ADR-055, ADR-134 |
| Agentic AI safety | Why can the model never hold authority? | ADR-049, ADR-078 |
| Immutable baselines | How do you change an approved decision without editing it? | ADR-101, ADR-222 |
| Supply chain | Why pin actions by commit SHA and verify checksums? | ADR-197 |

Add a short note per topic after implementing it: what you chose, what you rejected, what surprised you.

## Maven (D0-24)

- [Maven fundamentals](java/maven-fundamentals.md)
- [Multi-module builds](java/maven-multi-module-builds.md)
- [Interview questions](interview-preparation/maven-interview-questions.md)
