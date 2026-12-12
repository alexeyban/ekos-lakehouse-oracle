---
title: "Distribution"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.9344b3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Distribution

The distribution area groups 2 core entities described in this guide; 2 other business table(s) of the area are in the reference.

## Core entities

- [Distribution Order](../../guide/entities/dd_order.md) — 64 column(s)
- [Network Distribution](../../guide/entities/dd_networkdistribution.md) — 20 column(s)

```mermaid
flowchart LR
  DD_ORDER["Distribution Order"]
  DD_NETWORKDISTRIBUTION["Network Distribution"]
```

An arrow points from a record to the records that refer to it.

## Other tables (tier 2 and 3)

The area's every table, with its columns and keys: [Distribution](../../source/data-model/dd/index.md).
