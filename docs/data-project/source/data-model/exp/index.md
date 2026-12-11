---
title: "Area EXP"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.44c409
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area EXP

5 table(s), 5 in scope.

```mermaid
erDiagram
  EXP_FORMAT ||--o{ EXP_FORMATLINE : ""
  EXP_PROCESSOR ||--o{ EXP_PROCESSORPARAMETER : ""
  EXP_PROCESSOR_TYPE ||--o{ EXP_PROCESSOR : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [EXP_FORMAT](../../../source/data-model/exp/exp_format.md) | business | in |  |  |
| [EXP_FORMATLINE](../../../source/data-model/exp/exp_formatline.md) | business | in |  |  |
| [EXP_PROCESSOR](../../../source/data-model/exp/exp_processor.md) | business | in |  |  |
| [EXP_PROCESSORPARAMETER](../../../source/data-model/exp/exp_processorparameter.md) | business | in |  |  |
| [EXP_PROCESSOR_TYPE](../../../source/data-model/exp/exp_processor_type.md) | business | in |  |  |
