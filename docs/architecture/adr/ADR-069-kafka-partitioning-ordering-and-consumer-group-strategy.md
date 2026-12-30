# ADR-069: Kafka partitioning, ordering and consumer group strategy

- Status: Accepted
- Recorded status: Accepted; implementation not started, validation pending (section-level, D0-10 s38)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-10](../../baseline/D0-10.md), lines 415-415
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 (Kafka foundation), D0-27 for outbox
- Related ADRs: none stated in the source record
- Referenced by: D0-11

## Source record

Verbatim: D0-10.md lines 415-415

> | ADR-069 | Kafka partitioning, ordering and consumer group strategy | 12–14,26 | Global ordering or random keys | Parallelism with state guards; topology changes managed | 15–16,26 |

## Referenced source text

The source record is a table row. The decisions and sections it points to follow.

Verbatim: D0-10.md lines 383-383

> | KAFKA-12 | Aggregate/workflow partition keys | §15 |

Verbatim: D0-10.md lines 384-384

> | KAFKA-13 | Stable consumer groups | §16 |

Verbatim: D0-10.md lines 385-385

> | KAFKA-14 | Record-oriented consumption | §22 |

Verbatim: D0-10.md lines 397-397

> | KAFKA-26 | State/version validation | §26 |

Verbatim: D0-10.md lines 146-160

> ## 15. Partitioning and ordering
>
> | Topic family | Key |
> | --- | --- |
> | Customer | customerId |
> | Catalog | productId |
> | Cart | cartId |
> | Inventory checkout commands/outcomes | orderId |
> | Order | orderId |
> | Payment | orderId |
> | Notification | notificationId |
> | Fulfillment | orderId |
> | Stock adjustments | stable inventory identity |
>
> Ordering only within partition; no cross-topic guarantee. Multi-SKU reservation atomic in PostgreSQL; different orders may contend on same SKU. Partition expansion can change routing; plan drain/migration or validate state/version guards. Outbox ordering scope must match required contract ordering.

Verbatim: D0-10.md lines 162-164

> ## 16. Consumer group architecture
>
> Stable groups: `order-inventory-events-v1`, `order-payment-events-v1`, `inventory-commands-v1`, `payment-commands-v1`, `cart-order-events-v1`, `notification-order-events-v1`, `notification-fulfillment-events-v1`. Conditional payment notification group only when required. Replicas share partitions; independent groups each receive stream. Stable inbox handler identity independent of pod and deployment version. Concurrency bounded by partitions/resources.

Verbatim: D0-10.md lines 241-243

> ## 26. Duplicate and stale event handling
>
> Check event ID/fingerprint, operation ID, expected business state and applicable version. Matching duplicate acknowledges without effect; conflicting fingerprint quarantines. Older version cannot revert state; gap in contiguous stream defers/reconciles. Filtered subscriptions may legitimately skip aggregate versions. Do not order by timestamps alone. Reject illegal Saga transitions and reconcile unknown outcomes.
