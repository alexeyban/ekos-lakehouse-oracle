---
title: "Area K"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.99a19f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area K

13 table(s), 12 in scope.

```mermaid
erDiagram
  K_CATEGORY ||--o{ K_CATEGORYVALUE : ""
  K_CATEGORY ||--o{ K_ENTRYCATEGORY : ""
  K_CATEGORYVALUE ||--o{ K_ENTRYCATEGORY : ""
  K_ENTRY ||--o{ K_COMMENT : ""
  K_ENTRY ||--o{ K_ENTRYCATEGORY : ""
  K_ENTRY ||--o{ K_ENTRYRELATED : ""
  K_SOURCE ||--o{ K_ENTRY : ""
  K_TOPIC ||--o{ K_ENTRY : ""
  K_TYPE ||--o{ K_TOPIC : ""
  K_INDEX {
  }
  K_INDEXSTOP {
  }
  K_SYNONYM {
  }
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [K_CATEGORY](../../../source/data-model/k/k_category.md) | business | in |  |  |
| [K_CATEGORYVALUE](../../../source/data-model/k/k_categoryvalue.md) | business | in |  |  |
| [K_COMMENT](../../../source/data-model/k/k_comment.md) | business | in |  |  |
| [K_ENTRY](../../../source/data-model/k/k_entry.md) | business | in |  |  |
| [K_ENTRYCATEGORY](../../../source/data-model/k/k_entrycategory.md) | business | in |  |  |
| [K_ENTRYRELATED](../../../source/data-model/k/k_entryrelated.md) | business | in |  |  |
| [K_INDEX](../../../source/data-model/k/k_index.md) | business | in |  |  |
| `K_INDEXLOG` | log | out |  |  |
| [K_INDEXSTOP](../../../source/data-model/k/k_indexstop.md) | business | in |  |  |
| [K_SOURCE](../../../source/data-model/k/k_source.md) | business | in |  |  |
| [K_SYNONYM](../../../source/data-model/k/k_synonym.md) | business | in |  |  |
| [K_TOPIC](../../../source/data-model/k/k_topic.md) | business | in |  |  |
| [K_TYPE](../../../source/data-model/k/k_type.md) | business | in |  |  |
