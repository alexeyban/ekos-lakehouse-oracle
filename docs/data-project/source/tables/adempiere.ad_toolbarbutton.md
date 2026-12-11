---
title: "ADEMPIERE.AD_TOOLBARBUTTON"
order: 277
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8d8af7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TOOLBARBUTTON

<!-- ekos:manual id="source-adempiere.ad_toolbarbutton" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ACTIONCLASSNAME` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | nationalid |  |
| 2 | `ACTIONNAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_TOOLBARBUTTON_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `CLASSNAME` | `VARCHAR2(255 CHAR)` | null |  |  |  |  | nationalid |  |
| 7 | `COMPONENTNAME` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 8 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISCUSTOMIZATION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `KEYSTROKE_KEYCODE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `KEYSTROKE_MODIFIERS` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `AD_TOOLBARBUTTON_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `ACTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `AD_TAB_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../source/tables/adempiere.ad_tab.md) |  |  |  |
| 20 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 21 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 23 | `ISADVANCEDBUTTON` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 24 | `ISADDSEPARATOR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 26 | `ISSHOWMORE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 27 | `READONLYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 28 | `PRESSEDLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADTOOLBARBUTTON |
| → references | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_TAB_ID → AD_TAB_ID | ADTAB_ADTOOLBARBUTTON |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADTOOLBARBUTTON |
| ← referenced by | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT](../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | AD_TOOLBARBUTTON_ID → AD_TOOLBARBUTTON_ID | ADTOOLBARBUTTON_ADTOOLBARBUTTO |

```mermaid
erDiagram
  ADEMPIERE_AD_TOOLBARBUTTON {
    VARCHAR2 ACTIONCLASSNAME
    VARCHAR2 ACTIONNAME
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TOOLBARBUTTON_ID PK
    VARCHAR2 CLASSNAME
    VARCHAR2 COMPONENTNAME
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISCUSTOMIZATION
    NUMBER KEYSTROKE_KEYCODE
    NUMBER KEYSTROKE_MODIFIERS
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AD_TOOLBARBUTTON_UU
    CHAR ACTION
    NUMBER AD_TAB_ID FK
    NUMBER AD_PROCESS_ID FK
    VARCHAR2 DISPLAYLOGIC
    NUMBER SEQNO
    CHAR ISADVANCEDBUTTON
    CHAR ISADDSEPARATOR
    VARCHAR2 ENTITYTYPE FK
    CHAR ISSHOWMORE
    VARCHAR2 READONLYLOGIC
    VARCHAR2 PRESSEDLOGIC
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT {
    NUMBER AD_ROLE_ID FK
    NUMBER AD_TOOLBARBUTTON_ID FK
    NUMBER AD_TOOLBARBUTTONRESTRICT_ID PK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TAB_ID FK
  }
  ADEMPIERE_AD_TOOLBARBUTTON }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TOOLBARBUTTON }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_TOOLBARBUTTON }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_PROCESS }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_TOOLBARBUTTONRESTRICT }o--o| ADEMPIERE_AD_TOOLBARBUTTON : "AD_TOOLBARBUTTON_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTON` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TOOLBARBUTTON](../../target/silver/tables/adempiere__ad_toolbarbutton.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ACTIONCLASSNAME` | `ADEMPIERE__AD_TOOLBARBUTTON.ACTIONCLASSNAME` |  |  |
| `ACTIONNAME` | `ADEMPIERE__AD_TOOLBARBUTTON.ACTIONNAME` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TOOLBARBUTTON.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TOOLBARBUTTON.AD_ORG_ID` |  |  |
| `AD_TOOLBARBUTTON_ID` | `ADEMPIERE__AD_TOOLBARBUTTON.AD_TOOLBARBUTTON_ID` |  |  |
| `CLASSNAME` | `ADEMPIERE__AD_TOOLBARBUTTON.CLASSNAME` |  |  |
| `COMPONENTNAME` | `ADEMPIERE__AD_TOOLBARBUTTON.COMPONENTNAME` |  |  |
| `CREATED` | `ADEMPIERE__AD_TOOLBARBUTTON.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TOOLBARBUTTON.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TOOLBARBUTTON.ISACTIVE` |  |  |
| `ISCUSTOMIZATION` | `ADEMPIERE__AD_TOOLBARBUTTON.ISCUSTOMIZATION` |  |  |
| `KEYSTROKE_KEYCODE` | `ADEMPIERE__AD_TOOLBARBUTTON.KEYSTROKE_KEYCODE` |  |  |
| `KEYSTROKE_MODIFIERS` | `ADEMPIERE__AD_TOOLBARBUTTON.KEYSTROKE_MODIFIERS` |  |  |
| `NAME` | `ADEMPIERE__AD_TOOLBARBUTTON.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TOOLBARBUTTON.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TOOLBARBUTTON.UPDATEDBY` |  |  |
| `AD_TOOLBARBUTTON_UU` | `ADEMPIERE__AD_TOOLBARBUTTON.AD_TOOLBARBUTTON_UU` |  |  |
| `ACTION` | `ADEMPIERE__AD_TOOLBARBUTTON.ACTION` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__AD_TOOLBARBUTTON.AD_TAB_ID` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_TOOLBARBUTTON.AD_PROCESS_ID` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_TOOLBARBUTTON.DISPLAYLOGIC` |  |  |
| `SEQNO` | `ADEMPIERE__AD_TOOLBARBUTTON.SEQNO` |  |  |
| `ISADVANCEDBUTTON` | `ADEMPIERE__AD_TOOLBARBUTTON.ISADVANCEDBUTTON` |  |  |
| `ISADDSEPARATOR` | `ADEMPIERE__AD_TOOLBARBUTTON.ISADDSEPARATOR` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_TOOLBARBUTTON.ENTITYTYPE` |  |  |
| `ISSHOWMORE` | `ADEMPIERE__AD_TOOLBARBUTTON.ISSHOWMORE` |  |  |
| `READONLYLOGIC` | `ADEMPIERE__AD_TOOLBARBUTTON.READONLYLOGIC` |  |  |
| `PRESSEDLOGIC` | `ADEMPIERE__AD_TOOLBARBUTTON.PRESSEDLOGIC` |  |  |
