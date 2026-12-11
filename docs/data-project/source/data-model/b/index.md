---
title: "Area B"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.56b78d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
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

| table | class | scope | rows | description |
|---|---|---|---|---|
| [B_BID](../../../source/data-model/b/b_bid.md) | business | in |  |  |
| [B_BIDCOMMENT](../../../source/data-model/b/b_bidcomment.md) | business | in |  |  |
| [B_BUYER](../../../source/data-model/b/b_buyer.md) | business | in |  |  |
| [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) | business | in |  |  |
| [B_OFFER](../../../source/data-model/b/b_offer.md) | business | in |  |  |
| [B_SELLER](../../../source/data-model/b/b_seller.md) | business | in |  |  |
| [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) | business | in |  |  |
| [B_TOPIC](../../../source/data-model/b/b_topic.md) | business | in |  |  |
| [B_TOPICCATEGORY](../../../source/data-model/b/b_topiccategory.md) | business | in |  |  |
| [B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) | business | in |  |  |
