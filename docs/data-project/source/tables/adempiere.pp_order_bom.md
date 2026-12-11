---
title: "ADEMPIERE.PP_ORDER_BOM"
order: 862
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9b1d97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_ORDER_BOM

<!-- ekos:manual id="source-adempiere.pp_order_bom" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `BOMTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 4 | `BOMUSE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 5 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 6 | `COPYFROM` | `CHAR(1)` | null |  |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 10 | `DOCUMENTNO` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 14 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 15 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `PP_ORDER_BOM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 17 | `PP_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PP_ORDER.PP_ORDER_ID](../../source/tables/adempiere.pp_order.md) |  |  |  |
| 18 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `REVISION` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 20 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 22 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 23 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 24 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 25 | `VALUE` | `VARCHAR2(80 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 26 | `PP_ORDER_BOM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_PPORDERBOM |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_PPORDERB |
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCHANGENOTICE_PPORDERBOM |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_PPORDERBOM |
| → references | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | PP_ORDER_ID → PP_ORDER_ID | PPORDER_PPORDERBOM |
| ← referenced by | [ADEMPIERE.PP_ORDER_BOMLINE](../../source/tables/adempiere.pp_order_bomline.md) | PP_ORDER_BOM_ID → PP_ORDER_BOM_ID | PPORDERBOM_PPORDERBOMLINE |
| ← referenced by | [ADEMPIERE.PP_ORDER_BOM_TRL](../../source/tables/adempiere.pp_order_bom_trl.md) | PP_ORDER_BOM_ID → PP_ORDER_BOM_ID | PPORDERBOM_PPORDERBOMTRL |

```mermaid
erDiagram
  ADEMPIERE_PP_ORDER_BOM {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    CHAR BOMTYPE
    CHAR BOMUSE
    NUMBER C_UOM_ID FK
    CHAR COPYFROM
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 DOCUMENTNO
    VARCHAR2 HELP
    CHAR ISACTIVE
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_ORDER_BOM_ID PK
    NUMBER PP_ORDER_ID FK
    CHAR PROCESSING
    VARCHAR2 REVISION
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    DATE VALIDTO
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 PP_ORDER_BOM_UU
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_CHANGENOTICE {
    NUMBER M_CHANGENOTICE_ID PK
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
  ADEMPIERE_PP_ORDER_BOMLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_ORDER_BOMLINE_ID PK
    NUMBER PP_ORDER_BOM_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_PP_ORDER_BOM_TRL {
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER PP_ORDER_BOM_ID PK,FK
  }
  ADEMPIERE_PP_ORDER_BOM }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER_BOM }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER_BOM }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_PP_ORDER_BOM }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_BOM }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_PP_ORDER_BOM : "PP_ORDER_BOM_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_ORDER_BOM_TRL }o--|| ADEMPIERE_PP_ORDER_BOM : "PP_ORDER_BOM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_ORDER_BOM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_ORDER_BOM](../../target/silver/tables/adempiere__pp_order_bom.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__PP_ORDER_BOM.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_ORDER_BOM.AD_ORG_ID` |  |  |
| `BOMTYPE` | `ADEMPIERE__PP_ORDER_BOM.BOMTYPE` |  |  |
| `BOMUSE` | `ADEMPIERE__PP_ORDER_BOM.BOMUSE` |  |  |
| `C_UOM_ID` | `ADEMPIERE__PP_ORDER_BOM.C_UOM_ID` |  |  |
| `COPYFROM` | `ADEMPIERE__PP_ORDER_BOM.COPYFROM` |  |  |
| `CREATED` | `ADEMPIERE__PP_ORDER_BOM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_ORDER_BOM.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PP_ORDER_BOM.DESCRIPTION` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__PP_ORDER_BOM.DOCUMENTNO` |  |  |
| `HELP` | `ADEMPIERE__PP_ORDER_BOM.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_ORDER_BOM.ISACTIVE` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__PP_ORDER_BOM.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__PP_ORDER_BOM.M_CHANGENOTICE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__PP_ORDER_BOM.M_PRODUCT_ID` |  |  |
| `PP_ORDER_BOM_ID` | `ADEMPIERE__PP_ORDER_BOM.PP_ORDER_BOM_ID` |  |  |
| `PP_ORDER_ID` | `ADEMPIERE__PP_ORDER_BOM.PP_ORDER_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__PP_ORDER_BOM.PROCESSING` |  |  |
| `REVISION` | `ADEMPIERE__PP_ORDER_BOM.REVISION` |  |  |
| `UPDATED` | `ADEMPIERE__PP_ORDER_BOM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_ORDER_BOM.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__PP_ORDER_BOM.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__PP_ORDER_BOM.VALIDTO` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PP_ORDER_BOM.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__PP_ORDER_BOM.VALUE` |  |  |
| `PP_ORDER_BOM_UU` | `ADEMPIERE__PP_ORDER_BOM.PP_ORDER_BOM_UU` |  |  |
