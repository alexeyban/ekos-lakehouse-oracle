---
title: "ADEMPIERE.AD_CTXHELP"
order: 127
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.815a43
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CTXHELP

<!-- ekos:manual id="source-adempiere.ad_ctxhelp" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_CTXHELP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 3 | `AD_CTXHELP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 4 | `AD_FORM_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `AD_PROCESS_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 7 | `AD_TAB_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 8 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CTXTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `AD_INFOWINDOW_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `AD_WORKFLOW_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 18 | `AD_TASK_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 19 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_CTXHELPMSG](../../source/tables/adempiere.ad_ctxhelpmsg.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADCTXHELPMSG |
| ← referenced by | [ADEMPIERE.AD_CTXHELPSUGGESTION](../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADCTXHELPSUGGESTION |
| ← referenced by | [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADFORM |
| ← referenced by | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADINFOWINDOW |
| ← referenced by | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADPROCESS |
| ← referenced by | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADTAB |
| ← referenced by | [ADEMPIERE.AD_TASK](../../source/tables/adempiere.ad_task.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADTASK |
| ← referenced by | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADWFNODE |
| ← referenced by | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADWORKFLOW |

```mermaid
erDiagram
  ADEMPIERE_AD_CTXHELP {
    NUMBER AD_CLIENT_ID
    NUMBER AD_CTXHELP_ID PK
    VARCHAR2 AD_CTXHELP_UU
    NUMBER AD_FORM_ID
    NUMBER AD_ORG_ID
    NUMBER AD_PROCESS_ID
    NUMBER AD_TAB_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR CTXTYPE
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_INFOWINDOW_ID
    NUMBER AD_WORKFLOW_ID
    NUMBER AD_TASK_ID
    NUMBER AD_TABLE_ID
  }
  ADEMPIERE_AD_CTXHELPMSG {
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID PK
  }
  ADEMPIERE_AD_CTXHELPSUGGESTION {
    NUMBER AD_CTXHELPSUGGESTION_ID PK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_USERCLIENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_FORM {
    NUMBER AD_FORM_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_INFOWINDOW {
    NUMBER AD_INFOWINDOW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_AD_TASK {
    NUMBER AD_TASK_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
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
  ADEMPIERE_AD_WORKFLOW {
    NUMBER AD_WORKFLOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_CTXHELPMSG }o--|| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CTXHELPMSG : "AD_CTXHELPMSG_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_FORM }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_INFOWINDOW }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_TASK }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WORKFLOW : "WORKFLOW_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CTXHELP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_CTXHELP](../../target/silver/tables/adempiere__ad_ctxhelp.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CTXHELP.AD_CLIENT_ID` |  |  |
| `AD_CTXHELP_ID` | `ADEMPIERE__AD_CTXHELP.AD_CTXHELP_ID` |  |  |
| `AD_CTXHELP_UU` | `ADEMPIERE__AD_CTXHELP.AD_CTXHELP_UU` |  |  |
| `AD_FORM_ID` | `ADEMPIERE__AD_CTXHELP.AD_FORM_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CTXHELP.AD_ORG_ID` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_CTXHELP.AD_PROCESS_ID` |  |  |
| `AD_TAB_ID` | `ADEMPIERE__AD_CTXHELP.AD_TAB_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_CTXHELP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CTXHELP.CREATEDBY` |  |  |
| `CTXTYPE` | `ADEMPIERE__AD_CTXHELP.CTXTYPE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_CTXHELP.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CTXHELP.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_CTXHELP.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CTXHELP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CTXHELP.UPDATEDBY` |  |  |
| `AD_INFOWINDOW_ID` | `ADEMPIERE__AD_CTXHELP.AD_INFOWINDOW_ID` |  |  |
| `AD_WORKFLOW_ID` | `ADEMPIERE__AD_CTXHELP.AD_WORKFLOW_ID` |  |  |
| `AD_TASK_ID` | `ADEMPIERE__AD_CTXHELP.AD_TASK_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_CTXHELP.AD_TABLE_ID` |  |  |
