---
title: "ADEMPIERE.CREATE$JAVA$LOB$TABLE"
order: 445
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e1aa1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CREATE$JAVA$LOB$TABLE

<!-- ekos:manual id="source-adempiere.create-java-lob-table" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(700 CHAR)` | null |  |  |  |  |  |  |
| 2 | `LOB` | `BLOB` | null |  |  |  |  |  |  |
| 3 | `LOADTIME` | `DATE` | null |  |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CREATE$JAVA$LOB$TABLE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 8 rows |
| Notes |  |

## Downstream

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` |  |  |  |
| `LOB` |  |  |  |
| `LOADTIME` |  |  |  |
