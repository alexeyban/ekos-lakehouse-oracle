---
title: "ADEMPIERE.PP_ORDER_NODE_PRODUCT"
order: 870
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.96f805
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_ORDER_NODE_PRODUCT

<!-- ekos:manual id="source-adempiere.pp_order_node_product" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 6 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 7 | `PP_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER.PP_ORDER_ID](../../source/tables/adempiere.pp_order.md) |  |  |  |
| 8 | `PP_ORDER_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_ID](../../source/tables/adempiere.pp_order_node.md) |  |  |  |
| 9 | `PP_ORDER_NODE_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `PP_ORDER_WORKFLOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_WORKFLOW_ID](../../source/tables/adempiere.pp_order_workflow.md) |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `YIELD` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `ISSUBCONTRACTING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 16 | `QTY` | `NUMBER` | null |  |  |  |  |  |  |
| 17 | `PP_ORDER_NODE_PRODUCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDERNODEPRODUCT |
| → references | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | PP_ORDER_NODE_ID → PP_ORDER_NODE_ID | PPORDERNODE_PPORDERNODEPRODUCT |
| → references | [ADEMPIERE.PP_ORDER_WORKFLOW](../../source/tables/adempiere.pp_order_workflow.md) | PP_ORDER_WORKFLOW_ID → PP_ORDER_WORKFLOW_ID | PPORDERWORKFLOW_PPORDERNODEPRO |
| → references | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | PP_ORDER_ID → PP_ORDER_ID | PPORDER_PPORDERNODEPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_PP_ORDER_NODE_PRODUCT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_NODE_PRODUCT_ID PK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER YIELD
    CHAR ISSUBCONTRACTING
    NUMBER SEQNO
    NUMBER QTY
    VARCHAR2 PP_ORDER_NODE_PRODUCT_UU
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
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
  ADEMPIERE_PP_ORDER_NODE_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_NODE_PRODUCT }o--|| ADEMPIERE_PP_ORDER_NODE : "PP_ORDER_NODE_ID"
  ADEMPIERE_PP_ORDER_NODE_PRODUCT }o--|| ADEMPIERE_PP_ORDER_WORKFLOW : "PP_ORDER_WORKFLOW_ID"
  ADEMPIERE_PP_ORDER_NODE_PRODUCT }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_PP_ORDER_WORKFLOW : "PP_ORDER_WORKFLOW_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_WORKFLOW }o--o| ADEMPIERE_PP_ORDER_NODE : "PP_ORDER_NODE_ID"
  ADEMPIERE_PP_ORDER_WORKFLOW }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_ORDER_NODE_PRODUCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_ORDER_NODE_PRODUCT](../../target/silver/tables/adempiere__pp_order_node_product.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.ISACTIVE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.M_PRODUCT_ID` |  |  |
| `PP_ORDER_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.PP_ORDER_ID` |  |  |
| `PP_ORDER_NODE_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.PP_ORDER_NODE_ID` |  |  |
| `PP_ORDER_NODE_PRODUCT_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.PP_ORDER_NODE_PRODUCT_ID` |  |  |
| `PP_ORDER_WORKFLOW_ID` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.PP_ORDER_WORKFLOW_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.UPDATEDBY` |  |  |
| `YIELD` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.YIELD` |  |  |
| `ISSUBCONTRACTING` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.ISSUBCONTRACTING` |  |  |
| `SEQNO` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.SEQNO` |  |  |
| `QTY` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.QTY` |  |  |
| `PP_ORDER_NODE_PRODUCT_UU` | `ADEMPIERE__PP_ORDER_NODE_PRODUCT.PP_ORDER_NODE_PRODUCT_UU` |  |  |
