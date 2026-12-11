---
title: "ADEMPIERE.M_BP_PRICE"
order: 717
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.58ab32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_BP_PRICE

<!-- ekos:manual id="source-adempiere.m_bp_price" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_BP_PRICE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `BREAKVALUE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 5 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 6 | `COMMENTS` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DISCOUNT` | `NUMBER` | null | yes |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 12 | `PRICELIMIT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 13 | `PRICELIST` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 14 | `PRICESTD` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 15 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `VALIDFROM` | `DATE` | null | yes |  |  |  |  |  |
| 18 | `VALIDTO` | `DATE` | null | yes |  |  |  |  |  |
| 19 | `PRICEOVERRIDETYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 20 | `ISNETPRICE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 21 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 22 | `M_BP_PRICE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MBPPRICE |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_MBPPRICE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MBPPRICE |

```mermaid
erDiagram
  ADEMPIERE_M_BP_PRICE {
    NUMBER M_BP_PRICE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER BREAKVALUE
    NUMBER C_BPARTNER_ID FK
    VARCHAR2 COMMENTS
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER DISCOUNT
    CHAR ISACTIVE
    NUMBER M_PRODUCT_ID FK
    NUMBER PRICELIMIT
    NUMBER PRICELIST
    NUMBER PRICESTD
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    DATE VALIDTO
    CHAR PRICEOVERRIDETYPE
    CHAR ISNETPRICE
    NUMBER C_CURRENCY_ID FK
    VARCHAR2 M_BP_PRICE_UU
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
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
  ADEMPIERE_M_BP_PRICE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_BP_PRICE }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_M_BP_PRICE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_BP_PRICE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_BP_PRICE](../../target/silver/tables/adempiere__m_bp_price.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_BP_PRICE_ID` | `ADEMPIERE__M_BP_PRICE.M_BP_PRICE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_BP_PRICE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_BP_PRICE.AD_ORG_ID` |  |  |
| `BREAKVALUE` | `ADEMPIERE__M_BP_PRICE.BREAKVALUE` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__M_BP_PRICE.C_BPARTNER_ID` |  |  |
| `COMMENTS` | `ADEMPIERE__M_BP_PRICE.COMMENTS` |  |  |
| `CREATED` | `ADEMPIERE__M_BP_PRICE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_BP_PRICE.CREATEDBY` |  |  |
| `DISCOUNT` | `ADEMPIERE__M_BP_PRICE.DISCOUNT` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_BP_PRICE.ISACTIVE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_BP_PRICE.M_PRODUCT_ID` |  |  |
| `PRICELIMIT` | `ADEMPIERE__M_BP_PRICE.PRICELIMIT` |  |  |
| `PRICELIST` | `ADEMPIERE__M_BP_PRICE.PRICELIST` |  |  |
| `PRICESTD` | `ADEMPIERE__M_BP_PRICE.PRICESTD` |  |  |
| `UPDATED` | `ADEMPIERE__M_BP_PRICE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_BP_PRICE.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__M_BP_PRICE.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__M_BP_PRICE.VALIDTO` |  |  |
| `PRICEOVERRIDETYPE` | `ADEMPIERE__M_BP_PRICE.PRICEOVERRIDETYPE` |  |  |
| `ISNETPRICE` | `ADEMPIERE__M_BP_PRICE.ISNETPRICE` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__M_BP_PRICE.C_CURRENCY_ID` |  |  |
| `M_BP_PRICE_UU` | `ADEMPIERE__M_BP_PRICE.M_BP_PRICE_UU` |  |  |
