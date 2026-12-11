---
title: "ADEMPIERE.AD_TASK"
order: 273
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e52d72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TASK

<!-- ekos:manual id="source-adempiere.ad_task" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_TASK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ACCESSLEVEL` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `OS_COMMAND` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 15 | `ISSERVERPROCESS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `AD_TASK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `AD_CTXHELP_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_CTXHELP.AD_CTXHELP_ID](../../source/tables/adempiere.ad_ctxhelp.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CTXHELP](../../source/tables/adempiere.ad_ctxhelp.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADTASK |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADTASK |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | TASKCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | TASKORG |
| ← referenced by | [ADEMPIERE.AD_MENU](../../source/tables/adempiere.ad_menu.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ADMENU |
| ← referenced by | [ADEMPIERE.AD_TASKINSTANCE](../../source/tables/adempiere.ad_taskinstance.md) | AD_TASK_ID → AD_TASK_ID | AD_TASK_TASKINSTANCE |
| ← referenced by | [ADEMPIERE.AD_TASK_ACCESS](../../source/tables/adempiere.ad_task_access.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ADTASKACCESS |
| ← referenced by | [ADEMPIERE.AD_TASK_TRL](../../source/tables/adempiere.ad_task_trl.md) | AD_TASK_ID → AD_TASK_ID | AD_TASKTRL |
| ← referenced by | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ADWFNODE |
| ← referenced by | [ADEMPIERE.AD_WORKBENCHWINDOW](../../source/tables/adempiere.ad_workbenchwindow.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ADWORKBENCHWINDOW |
| ← referenced by | [ADEMPIERE.ASP_CLIENTEXCEPTION](../../source/tables/adempiere.asp_clientexception.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ASPCLIENTEXCEPTION |
| ← referenced by | [ADEMPIERE.ASP_TASK](../../source/tables/adempiere.asp_task.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_ASPTASK |
| ← referenced by | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | AD_TASK_ID → AD_TASK_ID | ADTASK_PPORDERNODE |

```mermaid
erDiagram
  ADEMPIERE_AD_TASK {
    NUMBER AD_TASK_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ACCESSLEVEL
    VARCHAR2 OS_COMMAND
    VARCHAR2 ENTITYTYPE FK
    CHAR ISSERVERPROCESS
    VARCHAR2 AD_TASK_UU
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_CTXHELP {
    NUMBER AD_CTXHELP_ID PK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_AD_TASKINSTANCE {
    NUMBER AD_TASKINSTANCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TASK_ID FK
  }
  ADEMPIERE_AD_TASK_ACCESS {
    NUMBER AD_TASK_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_TASK_TRL {
    NUMBER AD_TASK_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_AD_WF_NODE {
    NUMBER AD_WF_NODE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_WORKBENCHWINDOW {
    NUMBER AD_WORKBENCHWINDOW_ID PK
    NUMBER AD_WORKBENCH_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TASK_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_ASP_CLIENTEXCEPTION {
    NUMBER AD_FIELD_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_PROCESS_PARA_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER ASP_CLIENTEXCEPTION_ID PK
  }
  ADEMPIERE_ASP_TASK {
    NUMBER AD_TASK_ID FK
    NUMBER ASP_LEVEL_ID FK
    NUMBER ASP_TASK_ID PK
  }
  ADEMPIERE_PP_ORDER_NODE {
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_BPARTNER_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID PK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER WORKFLOW_ID FK
  }
  ADEMPIERE_AD_TASK }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MENU }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MENU }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_MENU }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MENU }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TASK_TRL }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_WORKBENCHWINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_ASP_CLIENTEXCEPTION }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_ASP_CLIENTEXCEPTION }o--o| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_ASP_TASK }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_PP_ORDER_NODE }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TASK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TASK](../../target/silver/tables/adempiere__ad_task.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TASK_ID` | `ADEMPIERE__AD_TASK.AD_TASK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TASK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TASK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TASK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TASK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TASK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TASK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TASK.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_TASK.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_TASK.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_TASK.HELP` |  |  |
| `ACCESSLEVEL` | `ADEMPIERE__AD_TASK.ACCESSLEVEL` |  |  |
| `OS_COMMAND` | `ADEMPIERE__AD_TASK.OS_COMMAND` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_TASK.ENTITYTYPE` |  |  |
| `ISSERVERPROCESS` | `ADEMPIERE__AD_TASK.ISSERVERPROCESS` |  |  |
| `AD_TASK_UU` | `ADEMPIERE__AD_TASK.AD_TASK_UU` |  |  |
| `AD_CTXHELP_ID` | `ADEMPIERE__AD_TASK.AD_CTXHELP_ID` |  |  |
