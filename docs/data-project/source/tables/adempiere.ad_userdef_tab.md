---
title: "ADEMPIERE.AD_USERDEF_TAB"
order: 303
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.964ab8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_TAB

<!-- ekos:manual id="source-adempiere.ad_userdef_tab" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERDEF_TAB_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USERDEF_WIN_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USERDEF_WIN.AD_USERDEF_WIN_ID](../../source/tables/adempiere.ad_userdef_win.md) |  |  |  |
| 10 | `AD_TAB_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../source/tables/adempiere.ad_tab.md) |  |  |  |
| 11 | `ISMULTIROWONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `ISREADONLY` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `ISSINGLEROW` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `AD_USERDEF_TAB_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `READONLYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `ORDERBYCLAUSE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 22 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 23 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 24 | `ISLOOKUPONLYSELECTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 25 | `ISALLOWADVANCEDLOOKUP` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 26 | `ISHIGHVOLUME` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 27 | `DELETECONFIRMATIONLOGIC` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADUSERDEFTAB |
| → references | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_TAB_ID → AD_TAB_ID | ADTAB_ADUSERDEFTAB |
| → references | [ADEMPIERE.AD_USERDEF_WIN](../../source/tables/adempiere.ad_userdef_win.md) | AD_USERDEF_WIN_ID → AD_USERDEF_WIN_ID | ADUSERDEFWIN_ADUSERDEFTAB |
| ← referenced by | [ADEMPIERE.AD_USERDEF_FIELD](../../source/tables/adempiere.ad_userdef_field.md) | AD_USERDEF_TAB_ID → AD_USERDEF_TAB_ID | ADUSERDEFTAB_ADUSERDEFFIELD |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_TAB {
    NUMBER AD_USERDEF_TAB_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USERDEF_WIN_ID FK
    NUMBER AD_TAB_ID FK
    CHAR ISMULTIROWONLY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISREADONLY
    CHAR ISSINGLEROW
    VARCHAR2 AD_USERDEF_TAB_UU
    VARCHAR2 READONLYLOGIC
    VARCHAR2 WHERECLAUSE
    VARCHAR2 ORDERBYCLAUSE
    NUMBER SEQNO
    NUMBER AD_PROCESS_ID FK
    VARCHAR2 DISPLAYLOGIC
    CHAR ISLOOKUPONLYSELECTION
    CHAR ISALLOWADVANCEDLOOKUP
    CHAR ISHIGHVOLUME
    VARCHAR2 DELETECONFIRMATIONLOGIC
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
  ADEMPIERE_AD_USERDEF_WIN {
    NUMBER AD_USERDEF_WIN_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_WINDOW_ID FK
    VARCHAR2 AD_LANGUAGE FK
  }
  ADEMPIERE_AD_USERDEF_FIELD {
    NUMBER AD_USERDEF_FIELD_ID PK
    NUMBER AD_USERDEF_TAB_ID FK
    NUMBER AD_FIELD_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    NUMBER AD_CHART_ID FK
  }
  ADEMPIERE_AD_USERDEF_TAB }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_USERDEF_TAB }o--|| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_USERDEF_TAB }o--|| ADEMPIERE_AD_USERDEF_WIN : "AD_USERDEF_WIN_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_USERDEF_FIELD }o--|| ADEMPIERE_AD_USERDEF_TAB : "AD_USERDEF_TAB_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_TAB` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_TAB](../../target/silver/tables/adempiere__ad_userdef_tab.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERDEF_TAB_ID` | `ADEMPIERE__AD_USERDEF_TAB.AD_USERDEF_TAB_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_TAB.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_TAB.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_TAB.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_TAB.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_TAB.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_TAB.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_TAB.UPDATEDBY` |  |  |
| `AD_USERDEF_WIN_ID` | `ADEMPIERE__AD_USERDEF_TAB.AD_USERDEF_WIN_ID` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__AD_USERDEF_TAB.AD_TAB_ID` |  |  |
| `ISMULTIROWONLY` | `ADEMPIERE__AD_USERDEF_TAB.ISMULTIROWONLY` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_TAB.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_TAB.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_USERDEF_TAB.HELP` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_USERDEF_TAB.ISREADONLY` |  |  |
| `ISSINGLEROW` | `ADEMPIERE__AD_USERDEF_TAB.ISSINGLEROW` |  |  |
| `AD_USERDEF_TAB_UU` | `ADEMPIERE__AD_USERDEF_TAB.AD_USERDEF_TAB_UU` |  |  |
| `READONLYLOGIC` | `ADEMPIERE__AD_USERDEF_TAB.READONLYLOGIC` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__AD_USERDEF_TAB.WHERECLAUSE` |  |  |
| `ORDERBYCLAUSE` | `ADEMPIERE__AD_USERDEF_TAB.ORDERBYCLAUSE` |  |  |
| `SEQNO` | `ADEMPIERE__AD_USERDEF_TAB.SEQNO` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_USERDEF_TAB.AD_PROCESS_ID` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_USERDEF_TAB.DISPLAYLOGIC` |  |  |
| `ISLOOKUPONLYSELECTION` | `ADEMPIERE__AD_USERDEF_TAB.ISLOOKUPONLYSELECTION` |  |  |
| `ISALLOWADVANCEDLOOKUP` | `ADEMPIERE__AD_USERDEF_TAB.ISALLOWADVANCEDLOOKUP` |  |  |
| `ISHIGHVOLUME` | `ADEMPIERE__AD_USERDEF_TAB.ISHIGHVOLUME` |  |  |
| `DELETECONFIRMATIONLOGIC` | `ADEMPIERE__AD_USERDEF_TAB.DELETECONFIRMATIONLOGIC` |  |  |
