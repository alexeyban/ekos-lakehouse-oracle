---
title: "ADEMPIERE.AD_WORKBENCHWINDOW"
order: 336
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e1690e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WORKBENCHWINDOW

<!-- ekos:manual id="source-adempiere.ad_workbenchwindow" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WORKBENCHWINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_WORKBENCH_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WORKBENCH.AD_WORKBENCH_ID](../../source/tables/adempiere.ad_workbench.md) |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ISPRIMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_WINDOW_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../source/tables/adempiere.ad_window.md) |  |  |  |
| 13 | `AD_FORM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../source/tables/adempiere.ad_form.md) |  |  |  |
| 14 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 15 | `AD_TASK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TASK.AD_TASK_ID](../../source/tables/adempiere.ad_task.md) |  |  |  |
| 16 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 17 | `AD_WORKBENCHWINDOW_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md) | AD_FORM_ID → AD_FORM_ID | ADFORM_ADWORKBENCHWINDOW |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADWORKBENCHWINDOW |
| → references | [ADEMPIERE.AD_TASK](../../source/tables/adempiere.ad_task.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ADWORKBENCHWINDOW |
| → references | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_WINDOW_ID → AD_WINDOW_ID | ADWINDOW_ADWORKBENCHWINDOW |
| → references | [ADEMPIERE.AD_WORKBENCH](../../source/tables/adempiere.ad_workbench.md) | AD_WORKBENCH_ID → AD_WORKBENCH_ID | ADWORKBENCH_ADWORKBENCHWINDOW |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADWORKBENCHWINDOW |

```mermaid
erDiagram
  ADEMPIERE_AD_WORKBENCHWINDOW {
    NUMBER AD_WORKBENCHWINDOW_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_WORKBENCH_ID FK
    NUMBER SEQNO
    CHAR ISPRIMARY
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TASK_ID FK
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 AD_WORKBENCHWINDOW_UU
  }
  ADEMPIERE_AD_FORM {
    NUMBER AD_FORM_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_TASK {
    NUMBER AD_TASK_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_WORKBENCH {
    NUMBER AD_WORKBENCH_ID PK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_WORKBENCHWINDOW }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--|| ADEMPIERE_AD_WORKBENCH : "AD_WORKBENCH_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_FORM }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_PROCESS }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WORKBENCH }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WORKBENCHWINDOW` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WORKBENCHWINDOW](../../target/silver/tables/adempiere__ad_workbenchwindow.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WORKBENCHWINDOW_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_WORKBENCHWINDOW_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WORKBENCHWINDOW.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WORKBENCHWINDOW.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WORKBENCHWINDOW.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WORKBENCHWINDOW.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WORKBENCHWINDOW.UPDATEDBY` |  |  |
| `AD_WORKBENCH_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_WORKBENCH_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_WORKBENCHWINDOW.SEQNO` |  |  |
| `ISPRIMARY` | `ADEMPIERE__AD_WORKBENCHWINDOW.ISPRIMARY` |  |  |
| `AD_WINDOW_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_WINDOW_ID` |  |  |
| `AD_FORM_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_FORM_ID` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_PROCESS_ID` |  |  |
| `AD_TASK_ID` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_TASK_ID` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_WORKBENCHWINDOW.ENTITYTYPE` |  |  |
| `AD_WORKBENCHWINDOW_UU` | `ADEMPIERE__AD_WORKBENCHWINDOW.AD_WORKBENCHWINDOW_UU` |  |  |
