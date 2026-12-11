---
title: "ADEMPIERE.AD_TREENODE"
order: 281
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.42a78d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TREENODE

Generic TreeNodes

<!-- ekos:manual id="source-adempiere.ad_treenode" -->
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
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PARENT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 12 | `AD_TREENODE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREENODE |

```mermaid
erDiagram
  ADEMPIERE_AD_TREENODE {
    NUMBER AD_TREE_ID PK,FK
    NUMBER NODE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER PARENT_ID
    NUMBER SEQNO
    VARCHAR2 AD_TREENODE_UU
  }
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_AD_TREENODE }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TREENODE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 406 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_TREENODE](../../target/silver/tables/adempiere__ad_treenode.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TREE_ID` | `ADEMPIERE__AD_TREENODE.AD_TREE_ID` |  |  |
| `NODE_ID` | `ADEMPIERE__AD_TREENODE.NODE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TREENODE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TREENODE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TREENODE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TREENODE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TREENODE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TREENODE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TREENODE.UPDATEDBY` |  |  |
| `PARENT_ID` | `ADEMPIERE__AD_TREENODE.PARENT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_TREENODE.SEQNO` |  |  |
| `AD_TREENODE_UU` | `ADEMPIERE__AD_TREENODE.AD_TREENODE_UU` |  |  |
