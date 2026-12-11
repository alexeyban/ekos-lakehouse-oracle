---
title: "ADEMPIERE.AD_TREENODEU1"
order: 289
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c9a7cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TREENODEU1

User Defined Tree Nodes 3

<!-- ekos:manual id="source-adempiere.ad_treenodeu1" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_TREE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 2 | `NODE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `PARENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_TREENODEU1_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODEU1 |

```mermaid
erDiagram
  ADEMPIERE_AD_TREENODEU1 {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER UPDATEDBY
    DATE UPDATED
    NUMBER PARENT_ID
    NUMBER SEQNO
    VARCHAR2 AD_TREENODEU1_UU
  }
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_AD_TREENODEU1 }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TREENODEU1` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TREENODEU1](../../target/silver/tables/adempiere__ad_treenodeu1.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TREE_ID` | `ADEMPIERE__AD_TREENODEU1.AD_TREE_ID` |  |  |
| `NODE_ID` | `ADEMPIERE__AD_TREENODEU1.NODE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TREENODEU1.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TREENODEU1.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TREENODEU1.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TREENODEU1.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TREENODEU1.CREATEDBY` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TREENODEU1.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TREENODEU1.UPDATED` |  |  |
| `PARENT_ID` | `ADEMPIERE__AD_TREENODEU1.PARENT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_TREENODEU1.SEQNO` |  |  |
| `AD_TREENODEU1_UU` | `ADEMPIERE__AD_TREENODEU1.AD_TREENODEU1_UU` |  |  |
