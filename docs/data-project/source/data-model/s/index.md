---
title: "Area S"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.57b252
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area S

10 table(s), 10 in scope.

```mermaid
erDiagram
  S_RESOURCE ||--o{ S_RESOURCEASSIGNMENT : ""
  S_RESOURCE ||--o{ S_RESOURCEUNAVAILABLE : ""
  S_RESOURCEASSIGNMENT ||--o{ S_TIMEEXPENSELINE : ""
  S_RESOURCETYPE ||--o{ S_RESOURCE : ""
  S_TIMEEXPENSE ||--o{ S_TIMEEXPENSELINE : ""
  S_TIMETYPE ||--o{ S_TIMEEXPENSELINE : ""
  S_TRAINING ||--o{ S_TRAINING_CLASS : ""
  S_EXPENSETYPE {
  }
```

class: business (all 10 rows).

scope: in (all 10 rows).

| table |
|---|
| [S_EXPENSETYPE](../../../source/data-model/s/s_expensetype.md) |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) |
| [S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) |
| [S_RESOURCETYPE](../../../source/data-model/s/s_resourcetype.md) |
| [S_RESOURCEUNAVAILABLE](../../../source/data-model/s/s_resourceunavailable.md) |
| [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) |
| [S_TIMETYPE](../../../source/data-model/s/s_timetype.md) |
| [S_TRAINING](../../../source/data-model/s/s_training.md) |
| [S_TRAINING_CLASS](../../../source/data-model/s/s_training_class.md) |
