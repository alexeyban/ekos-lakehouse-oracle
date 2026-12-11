---
title: "ADEMPIERE.M_COSTHISTORY"
order: 724
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.182233
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_COSTHISTORY

<!-- ekos:manual id="source-adempiere.m_costhistory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 7 | `M_COSTDETAIL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_COSTDETAIL.M_COSTDETAIL_ID](../../source/tables/adempiere.m_costdetail.md) |  |  |  |
| 8 | `M_COSTELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_COSTELEMENT.M_COSTELEMENT_ID](../../source/tables/adempiere.m_costelement.md) |  |  |  |
| 9 | `M_COSTHISTORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `M_COSTHISTORY_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `M_COSTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_COSTTYPE.M_COSTTYPE_ID](../../source/tables/adempiere.m_costtype.md) |  |  |  |
| 12 | `NEWCAMT` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `NEWCOSTPRICE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 14 | `NEWCQTY` | `NUMBER` | null |  |  |  |  |  |  |
| 15 | `NEWQTY` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 16 | `OLDCAMT` | `NUMBER` | null |  |  |  |  |  |  |
| 17 | `OLDCOSTPRICE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 18 | `OLDCQTY` | `NUMBER` | null |  |  |  |  |  |  |
| 19 | `OLDQTY` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 20 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 22 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_MCOSTHIS |
| → references | [ADEMPIERE.M_COSTDETAIL](../../source/tables/adempiere.m_costdetail.md) | M_COSTDETAIL_ID → M_COSTDETAIL_ID | MCOSTDETAIL_MCOSTHISTORY |
| → references | [ADEMPIERE.M_COSTELEMENT](../../source/tables/adempiere.m_costelement.md) | M_COSTELEMENT_ID → M_COSTELEMENT_ID | MCOSTELEMENT_MCOSTHISTORY |
| → references | [ADEMPIERE.M_COSTTYPE](../../source/tables/adempiere.m_costtype.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_MCOSTHISTORY |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOSTHISTORY |

```mermaid
erDiagram
  ADEMPIERE_M_COSTHISTORY {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTDETAIL_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_COSTHISTORY_ID PK
    VARCHAR2 M_COSTHISTORY_UU
    NUMBER M_COSTTYPE_ID FK
    NUMBER NEWCAMT
    NUMBER NEWCOSTPRICE
    NUMBER NEWCQTY
    NUMBER NEWQTY
    NUMBER OLDCAMT
    NUMBER OLDCOSTPRICE
    NUMBER OLDCQTY
    NUMBER OLDQTY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_COSTDETAIL {
    NUMBER M_COSTDETAIL_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_MOVEMENTLINE_ID FK
    NUMBER M_INVENTORYLINE_ID FK
    NUMBER M_PRODUCTIONLINE_ID FK
    NUMBER C_PROJECTISSUE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_MATCHINV_ID FK
  }
  ADEMPIERE_M_COSTELEMENT {
    NUMBER M_COSTELEMENT_ID PK
  }
  ADEMPIERE_M_COSTTYPE {
    NUMBER M_COSTTYPE_ID PK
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
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_COSTDETAIL : "M_COSTDETAIL_ID"
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_COSTELEMENT : "M_COSTELEMENT_ID"
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_COSTHISTORY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_COSTELEMENT : "M_COSTELEMENT_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_COSTHISTORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_COSTHISTORY](../../target/silver/tables/adempiere__m_costhistory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_COSTHISTORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_COSTHISTORY.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_COSTHISTORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_COSTHISTORY.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_COSTHISTORY.ISACTIVE` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_COSTHISTORY.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_COSTDETAIL_ID` | `ADEMPIERE__M_COSTHISTORY.M_COSTDETAIL_ID` |  |  |
| `M_COSTELEMENT_ID` | `ADEMPIERE__M_COSTHISTORY.M_COSTELEMENT_ID` |  |  |
| `M_COSTHISTORY_ID` | `ADEMPIERE__M_COSTHISTORY.M_COSTHISTORY_ID` |  |  |
| `M_COSTHISTORY_UU` | `ADEMPIERE__M_COSTHISTORY.M_COSTHISTORY_UU` |  |  |
| `M_COSTTYPE_ID` | `ADEMPIERE__M_COSTHISTORY.M_COSTTYPE_ID` |  |  |
| `NEWCAMT` | `ADEMPIERE__M_COSTHISTORY.NEWCAMT` |  |  |
| `NEWCOSTPRICE` | `ADEMPIERE__M_COSTHISTORY.NEWCOSTPRICE` |  |  |
| `NEWCQTY` | `ADEMPIERE__M_COSTHISTORY.NEWCQTY` |  |  |
| `NEWQTY` | `ADEMPIERE__M_COSTHISTORY.NEWQTY` |  |  |
| `OLDCAMT` | `ADEMPIERE__M_COSTHISTORY.OLDCAMT` |  |  |
| `OLDCOSTPRICE` | `ADEMPIERE__M_COSTHISTORY.OLDCOSTPRICE` |  |  |
| `OLDCQTY` | `ADEMPIERE__M_COSTHISTORY.OLDCQTY` |  |  |
| `OLDQTY` | `ADEMPIERE__M_COSTHISTORY.OLDQTY` |  |  |
| `UPDATED` | `ADEMPIERE__M_COSTHISTORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_COSTHISTORY.UPDATEDBY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_COSTHISTORY.M_PRODUCT_ID` |  |  |
