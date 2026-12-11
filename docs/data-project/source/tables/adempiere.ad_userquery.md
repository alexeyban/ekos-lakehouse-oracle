---
title: "ADEMPIERE.AD_USERQUERY"
order: 309
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bcd9a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERQUERY

<!-- ekos:manual id="source-adempiere.ad_userquery" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERQUERY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 13 | `CODE` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `AD_TAB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../source/tables/adempiere.ad_tab.md) |  |  |  |
| 15 | `AD_USERQUERY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `AD_WINDOW_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 17 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 18 | `ISDEFAULT` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADUSERQUERY |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADUSERQUERY |
| → references | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_TAB_ID → AD_TAB_ID | ADTAB_ADUSERQUERY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERQUERY |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADUSERQUERY |

```mermaid
erDiagram
  ADEMPIERE_AD_USERQUERY {
    NUMBER AD_USERQUERY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_USER_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 CODE
    NUMBER AD_TAB_ID FK
    VARCHAR2 AD_USERQUERY_UU
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_ROLE_ID FK
    CHAR ISDEFAULT
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_TAB {
    NUMBER AD_TAB_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMNSORTORDER_ID FK
    NUMBER AD_COLUMNSORTYESNO_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER PARENT_COLUMN_ID FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_USERQUERY }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERQUERY }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_USERQUERY }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_USERQUERY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERQUERY }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERQUERY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERQUERY](../../target/silver/tables/adempiere__ad_userquery.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERQUERY_ID` | `ADEMPIERE__AD_USERQUERY.AD_USERQUERY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERQUERY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERQUERY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERQUERY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERQUERY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERQUERY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERQUERY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERQUERY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_USERQUERY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERQUERY.DESCRIPTION` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERQUERY.AD_USER_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_USERQUERY.AD_TABLE_ID` |  |  |
| `CODE` | `ADEMPIERE__AD_USERQUERY.CODE` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__AD_USERQUERY.AD_TAB_ID` |  |  |
| `AD_USERQUERY_UU` | `ADEMPIERE__AD_USERQUERY.AD_USERQUERY_UU` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_USERQUERY.AD_WINDOW_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_USERQUERY.AD_ROLE_ID` |  |  |
| `ISDEFAULT` | `ADEMPIERE__AD_USERQUERY.ISDEFAULT` |  |  |
