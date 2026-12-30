# ADR-068: JSON Schema serialization and AsyncAPI contract governance

- Status: Accepted
- Recorded status: Accepted; implementation not started, validation pending (section-level, D0-10 s38)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-10](../../baseline/D0-10.md), lines 414-414
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 (Kafka foundation), D0-27 for outbox
- Related ADRs: none stated in the source record
- Referenced by: D0-11

## Notes

Contract file locations are refined by D0-14 (canonical contract paths). The D0-14 layout is effective.

## Source record

Verbatim: D0-10.md lines 414-414

> | ADR-068 | JSON Schema serialization and AsyncAPI contract governance | 09–11 | Avro/Protobuf + registry | Readable contracts; CI governance needed | 13–14,34 |

## Referenced source text

The source record is a table row. The decisions and sections it points to follow.

Verbatim: D0-10.md lines 380-380

> | KAFKA-09 | JSON with JSON Schema | §13 |

Verbatim: D0-10.md lines 381-381

> | KAFKA-10 | Version-controlled AsyncAPI | §34 |

Verbatim: D0-10.md lines 382-382

> | KAFKA-11 | Backward-compatible evolution | §14 |

Verbatim: D0-10.md lines 138-140

> ## 13. Serialization and schema governance
>
> JSON + JSON Schema initially; human-readable, lower learning overhead than Avro/Protobuf. Version-controlled AsyncAPI and CI compatibility checks; no dedicated registry initially. Validate producer and consumer fixtures; avoid unsafe polymorphic Java deserialization. Owner approves contract changes; consumers review compatibility.

Verbatim: D0-10.md lines 142-144

> ## 14. Schema evolution and compatibility
>
> Optional additive fields normally compatible; required additions, removal, rename, type or meaning changes breaking; enum expansion requires review. Consumers tolerate compatible unknown fields, reject malformed required data. CI tests old consumer/new producer and new consumer/old producer where rolling deployments require both. Major migration uses parallel contracts and stable operation IDs, not duplicate business effects.

Verbatim: D0-10.md lines 308-310

> ## 34. AsyncAPI and event contract organization
>
> Candidate paths: `contracts/events/common/event-envelope.schema.json`, `contracts/events/inventory/v1/reserve-inventory.schema.json`, `contracts/events/inventory/v1/inventory-reserved.schema.json`, `contracts/events/payment/v1/payment-succeeded.schema.json`, `contracts/asyncapi/{inventory,order,payment}.asyncapi.yaml`. Owner maintains schemas, examples, channel operations, security, keys, versions and consumers. D0-14 finalizes paths; D0-17 implements machine-readable contracts. No shared business entities.
