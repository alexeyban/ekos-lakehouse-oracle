---
title: "ADEMPIERE.AD_TREE_FAVORITE"
order: 293
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ea00e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TREE_FAVORITE

<!-- ekos:manual id="source-adempiere.ad_tree_favorite" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TREE_FAVORITE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_TREE_FAVORITE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 6 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTREEFAVORITE |
| ← referenced by | [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../source/tables/adempiere.ad_tree_favorite_node.md) | AD_TREE_FAVORITE_ID → AD_TREE_FAVORITE_ID | ADTREEFAVORITE_ADTREEFAVORITEN |

```mermaid
erDiagram
  ADEMPIERE_AD_TREE_FAVORITE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TREE_FAVORITE_ID PK
    VARCHAR2 AD_TREE_FAVORITE_UU
    NUMBER AD_USER_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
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
  ADEMPIERE_AD_TREE_FAVORITE_NODE {
    NUMBER AD_MENU_ID FK
    NUMBER AD_TREE_FAVORITE_ID FK
    NUMBER AD_TREE_FAVORITE_NODE_ID PK
    NUMBER PARENT_ID FK
  }
  ADEMPIERE_AD_TREE_FAVORITE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_TREE_FAVORITE_NODE }o--|| ADEMPIERE_AD_TREE_FAVORITE : "AD_TREE_FAVORITE_ID"
  ADEMPIERE_AD_TREE_FAVORITE_NODE }o--o| ADEMPIERE_AD_TREE_FAVORITE_NODE : "PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TREE_FAVORITE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TREE_FAVORITE](../../target/silver/tables/adempiere__ad_tree_favorite.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TREE_FAVORITE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TREE_FAVORITE.AD_ORG_ID` |  |  |
| `AD_TREE_FAVORITE_ID` | `ADEMPIERE__AD_TREE_FAVORITE.AD_TREE_FAVORITE_ID` |  |  |
| `AD_TREE_FAVORITE_UU` | `ADEMPIERE__AD_TREE_FAVORITE.AD_TREE_FAVORITE_UU` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_TREE_FAVORITE.AD_USER_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_TREE_FAVORITE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TREE_FAVORITE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TREE_FAVORITE.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TREE_FAVORITE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TREE_FAVORITE.UPDATEDBY` |  |  |
