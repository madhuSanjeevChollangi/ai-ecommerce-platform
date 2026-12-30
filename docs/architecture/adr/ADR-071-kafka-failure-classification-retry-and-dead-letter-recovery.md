# ADR-071: Kafka failure classification, retry and dead-letter recovery

- Status: Accepted
- Recorded status: Accepted; implementation not started, validation pending (section-level, D0-10 s38)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-10](../../baseline/D0-10.md), lines 417-417
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 (Kafka foundation), D0-27 for outbox
- Related ADRs: none stated in the source record
- Referenced by: D0-11

## Source record

Verbatim: D0-10.md lines 417-417

> | ADR-071 | Kafka failure classification, retry and dead-letter recovery | 21–25,32 | Unbounded retry or shared DLT | Bounded recovery; operator audit and ordering trade-offs | 23–25 |

## Referenced source text

The source record is a table row. The decisions and sections it points to follow.

Verbatim: D0-10.md lines 392-392

> | KAFKA-21 | Business versus technical failure classification | §23 |

Verbatim: D0-10.md lines 393-393

> | KAFKA-22 | Bounded short retries and durable delayed recovery | §23 |

Verbatim: D0-10.md lines 394-394

> | KAFKA-23 | Consumer-specific DLT | §24 |

Verbatim: D0-10.md lines 395-395

> | KAFKA-24 | DLT ack before original ack | §24 |

Verbatim: D0-10.md lines 396-396

> | KAFKA-25 | Stable retry/replay/compensation identities | §25 |

Verbatim: D0-10.md lines 403-403

> | KAFKA-32 | Authorized service-owned replay | §25 |

Verbatim: D0-10.md lines 229-231

> ## 23. Retry and delayed recovery
>
> Transient DB/network errors: short blocking retry 250ms initial, 3 additional attempts, multiplier 2, jitter where supported; fit poll and end-to-end budgets. Longer recovery via durable service/Saga work. Retry topics only for handlers tolerating reordering; preserve identity, bound attempts and total age. Business rejections publish outcomes; unknown payment reconciles, not generic retry. Invalid schema/unauthorized/conflicting payload quarantine. Broker outage retains outbox.

Verbatim: D0-10.md lines 233-235

> ## 24. Dead-letter topic architecture
>
> Consumer-specific naming: `ecommerce.inventory.commands.v1.inventory-handler.dlt`, `ecommerce.order.events.v1.notification-handler.dlt`, `ecommerce.payment.events.v1.order-handler.dlt`. Preserve original event/operation identity, source topic/partition/offset, failure classification, attempt count, timestamps and safe diagnostic metadata. Restrict payload access; redact diagnostics. Require durable DLT ack before original offset advancement; DLT publish failure leaves original unacknowledged. Duplicate DLT records possible; dedup recovery actions.

Verbatim: D0-10.md lines 237-239

> ## 25. Controlled event replay
>
> Authorized operator investigates, fixes cause, checks event age, operation state, schema and dedup protection; records approval/reason, replays bounded batch with original identity, monitors outcome and audits. No deleting inbox or resetting offsets to force live effects. Corrected message new event ID with linked original and same operation ID where same effect. Projection rebuild uses isolated derived state and separate consumer identity. Restore databases in isolation and reconcile provider outcomes before reopening writes.
