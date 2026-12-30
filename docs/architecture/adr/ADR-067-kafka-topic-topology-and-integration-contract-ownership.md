# ADR-067: Kafka topic topology and integration contract ownership

- Status: Accepted
- Recorded status: Accepted; implementation not started, validation pending (section-level, D0-10 s38)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-10](../../baseline/D0-10.md), lines 413-413
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 (Kafka foundation), D0-27 for outbox
- Related ADRs: none stated in the source record
- Referenced by: D0-11

## Notes

Contract file locations are refined by D0-14 (canonical contract paths). The D0-14 layout is effective.

## Source record

Verbatim: D0-10.md lines 413-413

> | ADR-067 | Kafka topic topology and integration contract ownership | 05–07 | Global/per-event topics | Balanced ownership; explicit routing and ACLs | 8–10 |

## Referenced source text

The source record is a table row. The decisions and sections it points to follow.

Verbatim: D0-10.md lines 376-376

> | KAFKA-05 | Domain/category topics | §8 |

Verbatim: D0-10.md lines 377-377

> | KAFKA-06 | Explicit topic/contract ownership | §9 |

Verbatim: D0-10.md lines 378-378

> | KAFKA-07 | Incremental topic provisioning | §9 |

Verbatim: D0-10.md lines 79-81

> ## 8. Topic naming and ownership
>
> `ecommerce.<domain>.<category>.v<major>`; category commands or events. Domain owner governs schema, authorized producers and consumers. Separate environments by broker/configuration. Compatible changes stay on same topic; incompatible major changes require parallel migration and deduplication continuity. Explicit provisioning; disable automatic topic creation where supported.

Verbatim: D0-10.md lines 83-98

> ## 9. Topic inventory
>
> | Topic | Owner | Producer | Consumer | Earliest MVP |
> | --- | --- | --- | --- | --- |
> | ecommerce.customer.events.v1 | Customer | Customer | Only approved subscribers | 1 |
> | ecommerce.catalog.events.v1 | Catalog | Catalog | Only approved subscribers | 1 |
> | ecommerce.cart.events.v1 | Cart | Cart | Only approved subscribers | 2 |
> | ecommerce.inventory.commands.v1 | Inventory | Order | Inventory | 3 |
> | ecommerce.inventory.events.v1 | Inventory | Inventory | Order | 3 |
> | ecommerce.order.events.v1 | Order | Order | Cart; Notification from MVP4 | 3 |
> | ecommerce.payment.commands.v1 | Payment | Order | Payment | 4 |
> | ecommerce.payment.events.v1 | Payment | Payment | Order; Notification only if justified | 4 |
> | ecommerce.notification.events.v1 | Notification | Notification | Only approved subscribers | 4 |
> | ecommerce.fulfillment.events.v1 | Order | Order | Notification | 4 |
>
> Ten candidate topics; defer unused topics. Payment-to-notification subscription is conditional per D0-06 §6; avoid duplicate customer notices.

Verbatim: D0-10.md lines 100-113

> ## 10. Event and command catalog
>
> | Owner | Commands | Events |
> | --- | --- | --- |
> | Customer | — | CustomerProfileCreated, CustomerProfileUpdated, CustomerSuspended |
> | Catalog | — | ProductCreated, ProductUpdated, ProductDeactivated, SKUPriceChanged |
> | Cart | — | CartUpdated, PurchasedCartItemsRemoved |
> | Inventory | ReserveInventory, CommitInventory, ReleaseInventory, RestoreInventory | InventoryReserved, InventoryReservationRejected, InventoryCommitted, InventoryReleased, InventoryReservationExpired, InventoryRestored, InventoryOperationRejected, StockAdjusted |
> | Order | — | OrderCreated, OrderConfirmed, OrderRejected, OrderCancelled, OrderCancellationRequested, OrderStatusChanged |
> | Payment | ProcessPayment, ReconcilePayment, RefundPayment | PaymentSucceeded, PaymentFailed, PaymentOutcomeUnknown, PaymentActionRequired, RefundSucceeded, RefundFailed, RefundOutcomeUnknown |
> | Notification | — | NotificationDelivered, NotificationDeliveryFailed |
> | Fulfillment | — | ShipmentCreated, ShipmentDispatched, ShipmentDelivered, ShipmentCancelled |
>
> 43 candidate types (7 commands, 36 events). Publish only required facts. Inventory commands carry order, reservation/operation identity and applicable SKU quantities; outcomes carry reservation and result/reason. Payment commands carry authorized payment reference, order, amount/currency and operation identity; outcomes carry verified provider reference and result, never card data. Order outcomes carry order ID, state and purchased-line references when needed. Other events carry minimal owner identity, state/version and changed fields. Exact field schemas and requiredness are D0-17/service LLD work.
