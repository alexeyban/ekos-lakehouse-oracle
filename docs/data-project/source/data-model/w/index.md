---
title: "Area W"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a2cf1b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area W

11 table(s), 11 in scope.

```mermaid
erDiagram
  W_BASKET ||--o{ W_BASKETLINE : ""
  W_CLICKCOUNT ||--o{ W_ADVERTISEMENT : ""
  W_CLICKCOUNT ||--o{ W_CLICK : ""
  W_COUNTERCOUNT ||--o{ W_ADVERTISEMENT : ""
  W_COUNTERCOUNT ||--o{ W_COUNTER : ""
  W_MAILMSG ||--o{ W_MAILMSG_TRL : ""
  W_STORE ||--o{ W_MAILMSG : ""
  W_STORE ||--o{ W_STORE_TRL : ""
```

scope: in (all 11 rows).

| table | class |
|---|---|
| [W_ADVERTISEMENT](../../../source/data-model/w/w_advertisement.md) | business |
| [W_BASKET](../../../source/data-model/w/w_basket.md) | business |
| [W_BASKETLINE](../../../source/data-model/w/w_basketline.md) | business |
| [W_CLICK](../../../source/data-model/w/w_click.md) | business |
| [W_CLICKCOUNT](../../../source/data-model/w/w_clickcount.md) | business |
| [W_COUNTER](../../../source/data-model/w/w_counter.md) | business |
| [W_COUNTERCOUNT](../../../source/data-model/w/w_countercount.md) | business |
| [W_MAILMSG](../../../source/data-model/w/w_mailmsg.md) | business |
| [W_MAILMSG_TRL](../../../source/data-model/w/w_mailmsg_trl.md) | translation |
| [W_STORE](../../../source/data-model/w/w_store.md) | business |
| [W_STORE_TRL](../../../source/data-model/w/w_store_trl.md) | translation |
