---
title: "ADEMPIERE.ASP_TAB"
order: 352
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0babb0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.ASP_TAB

<!-- ekos:manual id="source-adempiere.asp_tab" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_TAB_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../source/tables/adempiere.ad_tab.md) |  |  |  |
| 4 | `ASP_STATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `ALLFIELDS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ASP_TAB_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 13 | `ASP_WINDOW_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.ASP_WINDOW.ASP_WINDOW_ID](../../source/tables/adempiere.asp_window.md) |  |  |  |
| 14 | `ASP_TAB_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_TAB_ID → AD_TAB_ID | ADTAB_ASPTAB |
| → references | [ADEMPIERE.ASP_WINDOW](../../source/tables/adempiere.asp_window.md) | ASP_WINDOW_ID → ASP_WINDOW_ID | ASPWINDOW_ASPTAB |
| ← referenced by | [ADEMPIERE.ASP_FIELD](../../source/tables/adempiere.asp_field.md) | ASP_TAB_ID → ASP_TAB_ID | ASPTAB_ASPFIELD |

```mermaid
erDiagram
  ADEMPIERE_ASP_TAB {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TAB_ID FK
    CHAR ASP_STATUS
    CHAR ALLFIELDS
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER ASP_TAB_ID PK
    NUMBER ASP_WINDOW_ID FK
    VARCHAR2 ASP_TAB_UU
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
  ADEMPIERE_ASP_WINDOW {
    NUMBER AD_WINDOW_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_WINDOW_ID PK
  }
  ADEMPIERE_ASP_FIELD {
    NUMBER AD_FIELD_ID FK
    NUMBER ASP_FIELD_ID PK
    NUMBER ASP_TAB_ID FK
  }
  ADEMPIERE_ASP_TAB }o--|| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_ASP_TAB }o--o| ADEMPIERE_ASP_WINDOW : "ASP_WINDOW_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_ASP_FIELD }o--o| ADEMPIERE_ASP_TAB : "ASP_TAB_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.ASP_TAB` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__ASP_TAB](../../target/silver/tables/adempiere__asp_tab.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__ASP_TAB.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__ASP_TAB.AD_ORG_ID` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__ASP_TAB.AD_TAB_ID` |  |  |
| `ASP_STATUS` | `ADEMPIERE__ASP_TAB.ASP_STATUS` |  |  |
| `ALLFIELDS` | `ADEMPIERE__ASP_TAB.ALLFIELDS` |  |  |
| `CREATED` | `ADEMPIERE__ASP_TAB.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__ASP_TAB.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__ASP_TAB.ISACTIVE` |  |  |
| `PROCESSING` | `ADEMPIERE__ASP_TAB.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__ASP_TAB.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__ASP_TAB.UPDATEDBY` |  |  |
| `ASP_TAB_ID` | `ADEMPIERE__ASP_TAB.ASP_TAB_ID` |  |  |
| `ASP_WINDOW_ID` | `ADEMPIERE__ASP_TAB.ASP_WINDOW_ID` |  |  |
| `ASP_TAB_UU` | `ADEMPIERE__ASP_TAB.ASP_TAB_UU` |  |  |
