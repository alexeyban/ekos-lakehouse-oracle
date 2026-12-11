---
title: "Target"
order: 40
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.37c393
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Target

The target is a medallion lakehouse of Apache Iceberg tables.

| Layer | Objects | Page |
|---|---|---|
| Bronze | 849 tables | [Bronze](../target/bronze.md) |
| Silver | 849 models, 0 snapshots | [Silver](../target/silver/index.md) |
| Gold | 4 marts | [Gold](../target/gold/index.md) |

```mermaid
flowchart LR
  bronze_bronze_idem_ADEMPIERE["bronze: bronze_idem_ADEMPIERE<br/>851 object(s)"]
  gold_gold["gold: gold<br/>4 object(s)"]
  silver_ADEMPIERE["silver: ADEMPIERE<br/>849 object(s)"]
  source_ADEMPIERE["source: ADEMPIERE<br/>849 object(s)"]
  bronze_bronze_idem_ADEMPIERE --> silver_ADEMPIERE
  silver_ADEMPIERE --> gold_gold
  source_ADEMPIERE --> bronze_bronze_idem_ADEMPIERE
```
