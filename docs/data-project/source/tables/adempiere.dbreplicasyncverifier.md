---
title: "ADEMPIERE.DBREPLICASYNCVERIFIER"
order: 640
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e27e8c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.DBREPLICASYNCVERIFIER

<!-- ekos:manual id="source-adempiere.dbreplicasyncverifier" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `LASTUPDATE` | `DATE` | null |  |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.DBREPLICASYNCVERIFIER` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__DBREPLICASYNCVERIFIER](../../target/silver/tables/adempiere__dbreplicasyncverifier.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `LASTUPDATE` | `ADEMPIERE__DBREPLICASYNCVERIFIER.LASTUPDATE` |  |  |
