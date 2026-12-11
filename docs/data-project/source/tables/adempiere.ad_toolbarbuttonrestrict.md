---
title: "ADEMPIERE.AD_TOOLBARBUTTONRESTRICT"
order: 278
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.afc4f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TOOLBARBUTTONRESTRICT

<!-- ekos:manual id="source-adempiere.ad_toolbarbuttonrestrict" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ACTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ROLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 5 | `AD_TOOLBARBUTTON_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TOOLBARBUTTON.AD_TOOLBARBUTTON_ID](../../source/tables/adempiere.ad_toolbarbutton.md) |  |  |  |
| 6 | `AD_TOOLBARBUTTONRESTRICT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 7 | `AD_WINDOW_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 8 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_TOOLBARBUTTONRESTRICT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 15 | `ISEXCLUDE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `AD_TAB_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../source/tables/adempiere.ad_tab.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADTOOLBARBUTTONRESTR |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADTOOLBARBUTTONRESTRICT |
| → references | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_TAB_ID → AD_TAB_ID | ADTAB_ADTOOLBARBUTTONRESTRICT |
| → references | [ADEMPIERE.AD_TOOLBARBUTTON](../../source/tables/adempiere.ad_toolbarbutton.md) | AD_TOOLBARBUTTON_ID → AD_TOOLBARBUTTON_ID | ADTOOLBARBUTTON_ADTOOLBARBUTTO |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADTOOLBARBUTTONRESTRI |

```mermaid
erDiagram
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT {
    CHAR ACTION
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_ROLE_ID FK
    NUMBER AD_TOOLBARBUTTON_ID FK
    NUMBER AD_TOOLBARBUTTONRESTRICT_ID PK
    NUMBER AD_WINDOW_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_TOOLBARBUTTONRESTRICT_UU
    NUMBER AD_PROCESS_ID FK
    CHAR ISEXCLUDE
    NUMBER AD_TAB_ID FK
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_TOOLBARBUTTON {
    NUMBER AD_TOOLBARBUTTON_ID PK
    NUMBER AD_TAB_ID FK
    NUMBER AD_PROCESS_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_TOOLBARBUTTON : "AD_TOOLBARBUTTON_ID"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TOOLBARBUTTON }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TOOLBARBUTTON }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TOOLBARBUTTONRESTRICT](../../target/silver/tables/adempiere__ad_toolbarbuttonrestrict.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ACTION` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.ACTION` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_ROLE_ID` |  |  |
| `AD_TOOLBARBUTTON_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_TOOLBARBUTTON_ID` |  |  |
| `AD_TOOLBARBUTTONRESTRICT_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_TOOLBARBUTTONRESTRICT_ID` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_WINDOW_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.UPDATEDBY` |  |  |
| `AD_TOOLBARBUTTONRESTRICT_UU` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_TOOLBARBUTTONRESTRICT_UU` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_PROCESS_ID` |  |  |
| `ISEXCLUDE` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.ISEXCLUDE` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.AD_TAB_ID` |  |  |
