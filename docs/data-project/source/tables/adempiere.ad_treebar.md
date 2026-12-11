---
title: "ADEMPIERE.AD_TREEBAR"
order: 280
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.245e87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TREEBAR

User Shortcuts

<!-- ekos:manual id="source-adempiere.ad_treebar" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_TREE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_TREE.AD_TREE_ID](../../source/tables/adempiere.ad_tree.md) |  |  |  |
| 2 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 3 | `NODE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `AD_TREEBAR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `ISFAVOURITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `LOGINOPENSEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TREE](../../source/tables/adempiere.ad_tree.md) | AD_TREE_ID → AD_TREE_ID | ADTREE_ADTREEBAR |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTREEBAR |

```mermaid
erDiagram
  ADEMPIERE_AD_TREEBAR {
    NUMBER AD_TREE_ID PK,FK
    NUMBER AD_USER_ID PK,FK
    NUMBER NODE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_TREEBAR_UU
    CHAR ISFAVOURITE
    NUMBER LOGINOPENSEQNO
  }
  ADEMPIERE_AD_TREE {
    NUMBER AD_TREE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER PARENT_COLUMN_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_TREEBAR }o--|| ADEMPIERE_AD_TREE : "AD_TREE_ID"
  ADEMPIERE_AD_TREEBAR }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TREEBAR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TREEBAR](../../target/silver/tables/adempiere__ad_treebar.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TREE_ID` | `ADEMPIERE__AD_TREEBAR.AD_TREE_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_TREEBAR.AD_USER_ID` |  |  |
| `NODE_ID` | `ADEMPIERE__AD_TREEBAR.NODE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TREEBAR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TREEBAR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TREEBAR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TREEBAR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TREEBAR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TREEBAR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TREEBAR.UPDATEDBY` |  |  |
| `AD_TREEBAR_UU` | `ADEMPIERE__AD_TREEBAR.AD_TREEBAR_UU` |  |  |
| `ISFAVOURITE` | `ADEMPIERE__AD_TREEBAR.ISFAVOURITE` |  |  |
| `LOGINOPENSEQNO` | `ADEMPIERE__AD_TREEBAR.LOGINOPENSEQNO` |  |  |
