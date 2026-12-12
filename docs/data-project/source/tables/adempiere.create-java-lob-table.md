---
title: "ADEMPIERE.CREATE$JAVA$LOB$TABLE"
order: 445
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.216021
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE.CREATE$JAVA$LOB$TABLE

## Columns

| # | Column | Type | Null |
|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(700 CHAR)` | null |
| 2 | `LOB` | `BLOB` | null |
| 3 | `LOADTIME` | `DATE` | null |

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

| Column |
|---|
| `NAME` |
| `LOB` |
| `LOADTIME` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="source-adempiere.create-java-lob-table" -->
<!-- Business meaning of this table, known quirks, data owner. -->
<!-- /ekos:manual -->
