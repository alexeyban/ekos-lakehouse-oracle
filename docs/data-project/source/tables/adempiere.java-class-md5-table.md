---
title: "ADEMPIERE.JAVA$CLASS$MD5$TABLE"
order: 688
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f2aebf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE.JAVA$CLASS$MD5$TABLE

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(200 CHAR)` | null |  |  |  |  |  |  |
| 2 | `MD5` | `RAW(16)` | null |  |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.JAVA$CLASS$MD5$TABLE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 9 rows |
| Notes |  |

## Downstream

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` |  |  |  |
| `MD5` |  |  |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="source-adempiere.java-class-md5-table" -->
<!-- Business meaning of this table, known quirks, data owner. -->
<!-- /ekos:manual -->
