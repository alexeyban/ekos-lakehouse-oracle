---
title: "ADEMPIERE.W_BASKETLINE"
order: 940
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c6c83b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_BASKETLINE

<!-- ekos:manual id="source-adempiere.w_basketline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_BASKETLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `W_BASKET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.W_BASKET.W_BASKET_ID](../../source/tables/adempiere.w_basket.md) |  |  |  |
| 10 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PRICE` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `PRODUCT` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 15 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 16 | `W_BASKETLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_WBASKETLINE |
| → references | [ADEMPIERE.W_BASKET](../../source/tables/adempiere.w_basket.md) | W_BASKET_ID → W_BASKET_ID | WBASKET_WBASKETLINE |

```mermaid
erDiagram
  ADEMPIERE_W_BASKETLINE {
    NUMBER W_BASKETLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER W_BASKET_ID FK
    NUMBER LINE
    NUMBER QTY
    NUMBER PRICE
    VARCHAR2 PRODUCT
    VARCHAR2 DESCRIPTION
    NUMBER M_PRODUCT_ID FK
    VARCHAR2 W_BASKETLINE_UU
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
  ADEMPIERE_W_BASKET {
    NUMBER W_BASKET_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_BASKETLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_W_BASKETLINE }o--|| ADEMPIERE_W_BASKET : "W_BASKET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_BASKETLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_BASKETLINE](../../target/silver/tables/adempiere__w_basketline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_BASKETLINE_ID` | `ADEMPIERE__W_BASKETLINE.W_BASKETLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_BASKETLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_BASKETLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_BASKETLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_BASKETLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_BASKETLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_BASKETLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_BASKETLINE.UPDATEDBY` |  |  |
| `W_BASKET_ID` | `ADEMPIERE__W_BASKETLINE.W_BASKET_ID` |  |  |
| `LINE` | `ADEMPIERE__W_BASKETLINE.LINE` |  |  |
| `QTY` | `ADEMPIERE__W_BASKETLINE.QTY` |  |  |
| `PRICE` | `ADEMPIERE__W_BASKETLINE.PRICE` |  |  |
| `PRODUCT` | `ADEMPIERE__W_BASKETLINE.PRODUCT` |  |  |
| `DESCRIPTION` | `ADEMPIERE__W_BASKETLINE.DESCRIPTION` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__W_BASKETLINE.M_PRODUCT_ID` |  |  |
| `W_BASKETLINE_UU` | `ADEMPIERE__W_BASKETLINE.W_BASKETLINE_UU` |  |  |
