---
title: "ADEMPIERE.AD_WF_BLOCK"
order: 320
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e3430b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WF_BLOCK

<!-- ekos:manual id="source-adempiere.ad_wf_block" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WF_BLOCK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOW_ID](../../source/tables/adempiere.ad_workflow.md) |  |  |  |
| 12 | `AD_WF_BLOCK_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_WORKFLOW_ID → AD_WORKFLOW_ID | ADWORKFLOW_ADWFBLOCK |
| ← referenced by | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_BLOCK_ID → AD_WF_BLOCK_ID | ADWFBLOCK_ADWFNODE |
| ← referenced by | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | AD_WF_BLOCK_ID → AD_WF_BLOCK_ID | ADWFBLOCK_PPORDERNODE |

```mermaid
erDiagram
  ADEMPIERE_AD_WF_BLOCK {
    NUMBER AD_WF_BLOCK_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_WORKFLOW_ID FK
    VARCHAR2 AD_WF_BLOCK_UU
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
  ADEMPIERE_AD_WF_BLOCK }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WF_BLOCK : "AD_WF_BLOCK_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WORKFLOW : "WORKFLOW_ID"
  ADEMPIERE_PP_ORDER_NODE }o--o| ADEMPIERE_AD_WF_BLOCK : "AD_WF_BLOCK_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_PP_ORDER_NODE }o--o| ADEMPIERE_AD_WORKFLOW : "WORKFLOW_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WF_BLOCK` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WF_BLOCK](../../target/silver/tables/adempiere__ad_wf_block.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WF_BLOCK_ID` | `ADEMPIERE__AD_WF_BLOCK.AD_WF_BLOCK_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WF_BLOCK.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WF_BLOCK.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WF_BLOCK.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WF_BLOCK.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WF_BLOCK.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WF_BLOCK.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WF_BLOCK.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_WF_BLOCK.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WF_BLOCK.DESCRIPTION` |  |  |
| `AD_WORKFLOW_ID` | `ADEMPIERE__AD_WF_BLOCK.AD_WORKFLOW_ID` |  |  |
| `AD_WF_BLOCK_UU` | `ADEMPIERE__AD_WF_BLOCK.AD_WF_BLOCK_UU` |  |  |
