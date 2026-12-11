---
title: "ADEMPIERE.PP_WF_NODE_PRODUCT"
order: 880
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cad77b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_WF_NODE_PRODUCT

<!-- ekos:manual id="source-adempiere.pp_wf_node_product" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 2 | `CONFIGURATIONLEVEL` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 3 | `AD_WF_NODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../source/tables/adempiere.ad_wf_node.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 8 | `PP_WF_NODE_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `QTY` | `NUMBER` | null |  |  |  |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `ISSUBCONTRACTING` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `YIELD` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 17 | `PP_WF_NODE_PRODUCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_WF_NODE_ID → AD_WF_NODE_ID | ADWFNODE_PPWFNODEPRODUCT |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_PPWFNODEPRODUCT |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPWFNODEPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_PP_WF_NODE_PRODUCT {
    VARCHAR2 ENTITYTYPE FK
    CHAR CONFIGURATIONLEVEL
    NUMBER AD_WF_NODE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_WF_NODE_PRODUCT_ID PK
    NUMBER QTY
    NUMBER SEQNO
    DATE UPDATED
    NUMBER AD_CLIENT_ID
    NUMBER UPDATEDBY
    NUMBER AD_ORG_ID
    CHAR ISSUBCONTRACTING
    NUMBER YIELD
    VARCHAR2 PP_WF_NODE_PRODUCT_UU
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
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
  ADEMPIERE_PP_WF_NODE_PRODUCT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_PP_WF_NODE_PRODUCT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_PP_WF_NODE_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_WF_NODE_PRODUCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_WF_NODE_PRODUCT](../../target/silver/tables/adempiere__pp_wf_node_product.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ENTITYTYPE` | `ADEMPIERE__PP_WF_NODE_PRODUCT.ENTITYTYPE` |  |  |
| `CONFIGURATIONLEVEL` | `ADEMPIERE__PP_WF_NODE_PRODUCT.CONFIGURATIONLEVEL` |  |  |
| `AD_WF_NODE_ID` | `ADEMPIERE__PP_WF_NODE_PRODUCT.AD_WF_NODE_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_WF_NODE_PRODUCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_WF_NODE_PRODUCT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_WF_NODE_PRODUCT.ISACTIVE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__PP_WF_NODE_PRODUCT.M_PRODUCT_ID` |  |  |
| `PP_WF_NODE_PRODUCT_ID` | `ADEMPIERE__PP_WF_NODE_PRODUCT.PP_WF_NODE_PRODUCT_ID` |  |  |
| `QTY` | `ADEMPIERE__PP_WF_NODE_PRODUCT.QTY` |  |  |
| `SEQNO` | `ADEMPIERE__PP_WF_NODE_PRODUCT.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__PP_WF_NODE_PRODUCT.UPDATED` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PP_WF_NODE_PRODUCT.AD_CLIENT_ID` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_WF_NODE_PRODUCT.UPDATEDBY` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_WF_NODE_PRODUCT.AD_ORG_ID` |  |  |
| `ISSUBCONTRACTING` | `ADEMPIERE__PP_WF_NODE_PRODUCT.ISSUBCONTRACTING` |  |  |
| `YIELD` | `ADEMPIERE__PP_WF_NODE_PRODUCT.YIELD` |  |  |
| `PP_WF_NODE_PRODUCT_UU` | `ADEMPIERE__PP_WF_NODE_PRODUCT.PP_WF_NODE_PRODUCT_UU` |  |  |
