# ADR-070: Lease-based outbox publication and aggregate ordering

- Status: Accepted
- Recorded status: Accepted; implementation not started, validation pending (section-level, D0-10 s38)
- Representation: verbatim source record
- Implementation: Not started
- Validation: Not run
- Source: [D0-10](../../baseline/D0-10.md), lines 416-416
- Controlled changes: none mapped
- Supersedes: none
- Superseded by: none
- Implementation gate: D0-28 (Kafka foundation), D0-27 for outbox
- Related ADRs: none stated in the source record
- Referenced by: D0-11

## Source record

Verbatim: D0-10.md lines 416-416

> | ADR-070 | Lease-based outbox publication and aggregate ordering | 16–17 | CDC or locks across network | Short transactions; lease recovery and duplicate handling | 19 |

## Referenced source text

The source record is a table row. The decisions and sections it points to follow.

Verbatim: D0-10.md lines 387-387

> | KAFKA-16 | Lease-based polling outbox | §19 |

Verbatim: D0-10.md lines 388-388

> | KAFKA-17 | Required aggregate publication ordering | §19 |

Verbatim: D0-10.md lines 195-197

> ## 19. Transactional Outbox architecture
>
> Atomic business state + outbox insert. Poll every 500ms, claim up to 50 rows via short DB transaction and expiring lease (provisional). Publish outside transaction; mark published only after broker ack using lease ownership/fencing check. Expired leases recover; crash after ack may duplicate. Stable event ID and immutable payload. For strict ordering, claim earliest unresolved record per ordering scope; do not publish later versions until earlier ack is durably recorded. Stale publisher may still send duplicate; consumer state guards required. No DB lock across network. Backoff and alert unresolved backlog; never silently discard committed intent.
