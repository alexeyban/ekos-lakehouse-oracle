---
title: "ADEMPIERE.PP_ORDER_NODE_ASSET"
order: 869
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.26d6f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_ORDER_NODE_ASSET

<!-- ekos:manual id="source-adempiere.pp_order_node_asset" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `PP_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER.PP_ORDER_ID](../../source/tables/adempiere.pp_order.md) |  |  |  |
| 8 | `PP_ORDER_NODE_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `PP_ORDER_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_ID](../../source/tables/adempiere.pp_order_node.md) |  |  |  |
| 10 | `PP_ORDER_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_WORKFLOW_ID](../../source/tables/adempiere.pp_order_workflow.md) |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PP_ORDER_NODE_ASSET_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_PPORDERNODEASSET |
| → references | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | PP_ORDER_NODE_ID → PP_ORDER_NODE_ID | PPORDERNODE_PPORDERNODEASSET |
| → references | [ADEMPIERE.PP_ORDER_WORKFLOW](../../source/tables/adempiere.pp_order_workflow.md) | PP_ORDER_WORKFLOW_ID → PP_ORDER_WORKFLOW_ID | PPORDERWORKFLOW_PPORDERNODEASS |
| → references | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | PP_ORDER_ID → PP_ORDER_ID | PPORDER_PPORDERNODEASSET |

```mermaid
erDiagram
  ADEMPIERE_PP_ORDER_NODE_ASSET {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER A_ASSET_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ASSET_ID PK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PP_ORDER_NODE_ASSET_UU
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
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
  ADEMPIERE_PP_ORDER_WORKFLOW {
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_WORKFLOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID PK
    NUMBER S_RESOURCE_ID FK
  }
  ADEMPIERE_PP_ORDER {
    NUMBER S_RESOURCE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER PP_ORDER_ID PK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PLANNER_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_WORKFLOW_ID FK
  }
  ADEMPIERE_PP_ORDER_NODE_ASSET }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_PP_ORDER_NODE_ASSET }o--|| ADEMPIERE_PP_ORDER_NODE : "PP_ORDER_NODE_ID"
  ADEMPIERE_PP_ORDER_NODE_ASSET }o--|| ADEMPIERE_PP_ORDER_WORKFLOW : "PP_ORDER_WORKFLOW_ID"
  ADEMPIERE_PP_ORDER_NODE_ASSET }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_PP_ORDER_WORKFLOW : "PP_ORDER_WORKFLOW_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_WORKFLOW }o--o| ADEMPIERE_PP_ORDER_NODE : "PP_ORDER_NODE_ID"
  ADEMPIERE_PP_ORDER_WORKFLOW }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_ORDER_NODE_ASSET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_ORDER_NODE_ASSET](../../target/silver/tables/adempiere__pp_order_node_asset.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.AD_ORG_ID` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.A_ASSET_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_ORDER_NODE_ASSET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_ORDER_NODE_ASSET.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_ORDER_NODE_ASSET.ISACTIVE` |  |  |
| `PP_ORDER_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.PP_ORDER_ID` |  |  |
| `PP_ORDER_NODE_ASSET_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.PP_ORDER_NODE_ASSET_ID` |  |  |
| `PP_ORDER_NODE_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.PP_ORDER_NODE_ID` |  |  |
| `PP_ORDER_WORKFLOW_ID` | `ADEMPIERE__PP_ORDER_NODE_ASSET.PP_ORDER_WORKFLOW_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PP_ORDER_NODE_ASSET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_ORDER_NODE_ASSET.UPDATEDBY` |  |  |
| `PP_ORDER_NODE_ASSET_UU` | `ADEMPIERE__PP_ORDER_NODE_ASSET.PP_ORDER_NODE_ASSET_UU` |  |  |
