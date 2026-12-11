---
title: "Area IMP"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.516c49
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area IMP

4 table(s), 3 in scope.

```mermaid
erDiagram
  IMP_PROCESSOR ||--o{ IMP_PROCESSORPARAMETER : ""
  IMP_PROCESSOR_TYPE ||--o{ IMP_PROCESSOR : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [IMP_PROCESSOR](../../../source/data-model/imp/imp_processor.md) | business | in |  |  |
| `IMP_PROCESSORLOG` | log | out |  |  |
| [IMP_PROCESSORPARAMETER](../../../source/data-model/imp/imp_processorparameter.md) | business | in |  |  |
| [IMP_PROCESSOR_TYPE](../../../source/data-model/imp/imp_processor_type.md) | business | in |  |  |
