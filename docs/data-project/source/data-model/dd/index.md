---
title: "Area DD"
order: 8
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7a4431
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area DD

4 table(s), 4 in scope.

```mermaid
erDiagram
  DD_NETWORKDISTRIBUTION ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
  DD_ORDER ||--o{ DD_ORDERLINE : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) | business | in |  |  |
| [DD_NETWORKDISTRIBUTIONLINE](../../../source/data-model/dd/dd_networkdistributionline.md) | business | in |  |  |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | business | in |  |  |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | business | in |  |  |
