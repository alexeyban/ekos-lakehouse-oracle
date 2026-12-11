---
title: "ADEMPIERE.AD_TAB_CUSTOMIZATION"
order: 271
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c6bf09
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TAB_CUSTOMIZATION

<!-- ekos:manual id="source-adempiere.ad_tab_customization" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TAB_CUSTOMIZATION_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 4 | `AD_TAB_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../source/tables/adempiere.ad_tab.md) |  |  |  |
| 5 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `CUSTOM` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_TAB_CUSTOMIZATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `ISDISPLAYEDGRID` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `ISQUICKFORM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `ISAUTOHIDEEMPTYCOLUMN` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_TAB_ID → AD_TAB_ID | ADTAB_ADTABCUSTOMIZATION |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTABCUSTOMIZATION |

```mermaid
erDiagram
  ADEMPIERE_AD_TAB_CUSTOMIZATION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TAB_CUSTOMIZATION_ID PK
    NUMBER AD_TAB_ID FK
    NUMBER AD_USER_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 CUSTOM
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_TAB_CUSTOMIZATION_UU
    CHAR ISDISPLAYEDGRID
    CHAR ISQUICKFORM
    CHAR ISAUTOHIDEEMPTYCOLUMN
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
  ADEMPIERE_AD_TAB_CUSTOMIZATION }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_TAB_CUSTOMIZATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TAB_CUSTOMIZATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TAB_CUSTOMIZATION](../../target/silver/tables/adempiere__ad_tab_customization.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.AD_ORG_ID` |  |  |
| `AD_TAB_CUSTOMIZATION_ID` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.AD_TAB_CUSTOMIZATION_ID` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.AD_TAB_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.AD_USER_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.CREATEDBY` |  |  |
| `CUSTOM` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.CUSTOM` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.UPDATEDBY` |  |  |
| `AD_TAB_CUSTOMIZATION_UU` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.AD_TAB_CUSTOMIZATION_UU` |  |  |
| `ISDISPLAYEDGRID` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.ISDISPLAYEDGRID` |  |  |
| `ISQUICKFORM` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.ISQUICKFORM` |  |  |
| `ISAUTOHIDEEMPTYCOLUMN` | `ADEMPIERE__AD_TAB_CUSTOMIZATION.ISAUTOHIDEEMPTYCOLUMN` |  |  |
