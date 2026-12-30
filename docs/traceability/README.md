# Traceability

Requirement to specification, decision, change, deliverable and check, at area level. Item-level mappings are added by the task that implements them. Nothing below is implemented or verified.

| Area | Requirements and specifications | Decisions | Changes | Deliverable gate | Acceptance checks |
|---|---|---|---|---|---|
| Services and boundaries | D0-01, D0-03 to D0-06 | ADR-001 to ADR-030 | CHG-D09, D14 | D0-24 and MVPs | D0-20; D0-14 repository tests |
| Data and idempotency | D0-02, D0-09 | ADR-063 to ADR-066 | CHG-D09 | D0-27 | D0-09, D0-20 |
| Messaging | D0-10, D0-17 | ADR-067 to ADR-072, ADR-125 to ADR-137 | CHG-D10, D17 | D0-28 | D0-17, D0-20 |
| REST and errors | D0-16, D0-18 | ADR-114 to ADR-124, ADR-138 to ADR-151 | CHG-D16, D18 | D0-24 and MVPs | REST and error tests |
| AI | D0-11 | ADR-045 to ADR-052, ADR-073 to ADR-080 | CHG-D11 | MVP 5-6 | D0-11, D0-20 evaluations |
| Deployment and local AWS | D0-12 | ADR-031 to ADR-038, ADR-081 to ADR-088 | CHG-D12 | D0-25, D0-26 | D0-12 checks, TC13 |
| Technology and Java | D0-13, D0-15 | ADR-089 to ADR-095, ADR-105 to ADR-113 | CHG-D13, D15 | D0-24 | TC13-01 to 48 |
| Observability and testing | D0-19, D0-20 | ADR-152 to ADR-185 | CHG-D19, D20 | D0-32, D0-24 onward | D0-19, D0-20 |
| Repository, Git, configuration | D0-14, D0-21, D0-22 | ADR-096 to ADR-104, ADR-186 to ADR-231 | CHG-D14, D21, D22, D23 | D0-23, D0-30 | [D0-23 criteria](../implementation/mvp-00/D0-23/ACCEPTANCE-CRITERIA.md) |

- [ADR traceability](architecture-decision-traceability.md)
- [Business decisions](business-decision-register.md)
- [Technical validation](technical-validation-register.md)
