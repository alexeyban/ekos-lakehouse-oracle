---
title: "ADEMPIERE.AD_TREE_FAVORITE_NODE"
order: 294
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.edadec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TREE_FAVORITE_NODE

<!-- ekos:manual id="source-adempiere.ad_tree_favorite_node" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_MENU_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_MENU.AD_MENU_ID](../../source/tables/adempiere.ad_menu.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_TREE_FAVORITE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TREE_FAVORITE.AD_TREE_FAVORITE_ID](../../source/tables/adempiere.ad_tree_favorite.md) |  |  |  |
| 5 | `AD_TREE_FAVORITE_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `AD_TREE_FAVORITE_NODE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISCOLLAPSIBLE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(120 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `PARENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_NODE_ID](../../source/tables/adempiere.ad_tree_favorite_node.md) |  |  |  |
| 14 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `ISFAVOURITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `LOGINOPENSEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_MENU](../../source/tables/adempiere.ad_menu.md) | AD_MENU_ID → AD_MENU_ID | ADMENU_ADTREEFAVORITENODE |
| → references | [ADEMPIERE.AD_TREE_FAVORITE](../../source/tables/adempiere.ad_tree_favorite.md) | AD_TREE_FAVORITE_ID → AD_TREE_FAVORITE_ID | ADTREEFAVORITE_ADTREEFAVORITEN |
| → references | [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../source/tables/adempiere.ad_tree_favorite_node.md) | PARENT_ID → AD_TREE_FAVORITE_NODE_ID | PARENT_ADTREEFAVORITENODE |
| ← referenced by | [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../source/tables/adempiere.ad_tree_favorite_node.md) | PARENT_ID → AD_TREE_FAVORITE_NODE_ID | PARENT_ADTREEFAVORITENODE |

```mermaid
erDiagram
  ADEMPIERE_AD_TREE_FAVORITE_NODE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_MENU_ID FK
    NUMBER AD_ORG_ID
    NUMBER AD_TREE_FAVORITE_ID FK
    NUMBER AD_TREE_FAVORITE_NODE_ID PK
    VARCHAR2 AD_TREE_FAVORITE_NODE_UU
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISCOLLAPSIBLE
    CHAR ISSUMMARY
    VARCHAR2 NAME
    NUMBER PARENT_ID FK
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISFAVOURITE
    NUMBER LOGINOPENSEQNO
  }
  ADEMPIERE_AD_MENU {
    NUMBER AD_MENU_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_WORKBENCH_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_TREE_FAVORITE {
    NUMBER AD_TREE_FAVORITE_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_TREE_FAVORITE_NODE }o--o| ADEMPIERE_AD_MENU : "AD_MENU_ID"
  ADEMPIERE_AD_TREE_FAVORITE_NODE }o--|| ADEMPIERE_AD_TREE_FAVORITE : "AD_TREE_FAVORITE_ID"
  ADEMPIERE_AD_TREE_FAVORITE_NODE }o--o| ADEMPIERE_AD_TREE_FAVORITE_NODE : "PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TREE_FAVORITE_NODE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 24 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_TREE_FAVORITE_NODE](../../target/silver/tables/adempiere__ad_tree_favorite_node.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.AD_CLIENT_ID` |  |  |
| `AD_MENU_ID` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.AD_MENU_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.AD_ORG_ID` |  |  |
| `AD_TREE_FAVORITE_ID` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_ID` |  |  |
| `AD_TREE_FAVORITE_NODE_ID` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_NODE_ID` |  |  |
| `AD_TREE_FAVORITE_NODE_UU` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_NODE_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.ISACTIVE` |  |  |
| `ISCOLLAPSIBLE` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.ISCOLLAPSIBLE` |  |  |
| `ISSUMMARY` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.ISSUMMARY` |  |  |
| `NAME` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.NAME` |  |  |
| `PARENT_ID` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.PARENT_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.UPDATEDBY` |  |  |
| `ISFAVOURITE` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.ISFAVOURITE` |  |  |
| `LOGINOPENSEQNO` | `ADEMPIERE__AD_TREE_FAVORITE_NODE.LOGINOPENSEQNO` |  |  |
