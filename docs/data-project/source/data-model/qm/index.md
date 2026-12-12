---
title: "Area QM"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7a3d41
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area QM

2 table(s), 2 in scope.

```mermaid
erDiagram
  QM_SPECIFICATION ||--o{ QM_SPECIFICATIONLINE : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) | business | in |  |  |
| [QM_SPECIFICATIONLINE](../../../source/data-model/qm/qm_specificationline.md) | business | in |  |  |
