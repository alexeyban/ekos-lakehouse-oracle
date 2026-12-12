---
title: "Area B"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0f1053
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area B

10 table(s), 10 in scope.

```mermaid
erDiagram
  B_BUYER ||--o{ B_BID : ""
  B_BUYER ||--o{ B_BUYERFUNDS : ""
  B_BUYERFUNDS ||--o{ B_BID : ""
  B_SELLER ||--o{ B_OFFER : ""
  B_SELLER ||--o{ B_SELLERFUNDS : ""
  B_SELLERFUNDS ||--o{ B_OFFER : ""
  B_TOPIC ||--o{ B_BID : ""
  B_TOPIC ||--o{ B_BIDCOMMENT : ""
  B_TOPIC ||--o{ B_OFFER : ""
  B_TOPICCATEGORY ||--o{ B_TOPIC : ""
  B_TOPICTYPE ||--o{ B_TOPIC : ""
  B_TOPICTYPE ||--o{ B_TOPICCATEGORY : ""
```

class: business (all 10 rows).

scope: in (all 10 rows).

| table |
|---|
| [B_BID](../../../source/data-model/b/b_bid.md) |
| [B_BIDCOMMENT](../../../source/data-model/b/b_bidcomment.md) |
| [B_BUYER](../../../source/data-model/b/b_buyer.md) |
| [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) |
| [B_OFFER](../../../source/data-model/b/b_offer.md) |
| [B_SELLER](../../../source/data-model/b/b_seller.md) |
| [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) |
| [B_TOPIC](../../../source/data-model/b/b_topic.md) |
| [B_TOPICCATEGORY](../../../source/data-model/b/b_topiccategory.md) |
| [B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) |
