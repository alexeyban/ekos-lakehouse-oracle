---
title: "ADEMPIERE.M_PRODUCT_PO"
order: 787
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cbbbba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCT_PO

<!-- ekos:manual id="source-adempiere.m_product_po" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 2 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISCURRENTVENDOR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `C_UOM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 12 | `C_CURRENCY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 13 | `PRICELIST` | `NUMBER` | null | yes |  |  |  |  |  |
| 14 | `PRICEPO` | `NUMBER` | null | yes |  |  |  |  |  |
| 15 | `PRICEEFFECTIVE` | `DATE` | null |  |  |  |  |  |  |
| 16 | `PRICELASTPO` | `NUMBER` | null | yes |  |  |  |  |  |
| 17 | `PRICELASTINV` | `NUMBER` | null | yes |  |  |  |  |  |
| 18 | `VENDORPRODUCTNO` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `UPC` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 20 | `VENDORCATEGORY` | `VARCHAR2(30 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `DISCONTINUED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 22 | `DISCONTINUEDBY` | `DATE` | null |  |  |  |  |  |  |
| 23 | `ORDER_MIN` | `NUMBER` | null | yes |  |  |  |  |  |
| 24 | `ORDER_PACK` | `NUMBER` | null | yes |  |  |  |  |  |
| 25 | `COSTPERORDER` | `NUMBER` | null | yes |  |  |  |  |  |
| 26 | `DELIVERYTIME_PROMISED` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 27 | `DELIVERYTIME_ACTUAL` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 28 | `QUALITYRATING` | `NUMBER` | null |  |  |  |  |  |  |
| 29 | `ROYALTYAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 30 | `MANUFACTURER` | `VARCHAR2(30 CHAR)` | null | yes |  |  |  |  |  |
| 31 | `DISCONTINUEDAT` | `DATE` | null | yes |  |  |  |  |  |
| 32 | `M_PRODUCT_PO_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_MPRODUCTPO |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BUSPARTNER_M_PRODUCT_PO |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | C_UOM_M_PRODUCT_PO |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | M_PRODUCTPO_CLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | M_PRODUCTPO_ORG |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | M_PRODUCT_PRODUCTPO |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCT_PO {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISCURRENTVENDOR
    NUMBER C_UOM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER PRICELIST
    NUMBER PRICEPO
    DATE PRICEEFFECTIVE
    NUMBER PRICELASTPO
    NUMBER PRICELASTINV
    VARCHAR2 VENDORPRODUCTNO
    VARCHAR2 UPC
    VARCHAR2 VENDORCATEGORY
    CHAR DISCONTINUED
    DATE DISCONTINUEDBY
    NUMBER ORDER_MIN
    NUMBER ORDER_PACK
    NUMBER COSTPERORDER
    NUMBER DELIVERYTIME_PROMISED
    NUMBER DELIVERYTIME_ACTUAL
    NUMBER QUALITYRATING
    NUMBER ROYALTYAMT
    VARCHAR2 MANUFACTURER
    DATE DISCONTINUEDAT
    VARCHAR2 M_PRODUCT_PO_UU
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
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
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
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
  ADEMPIERE_M_PRODUCT_PO }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PRODUCT_PO }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_CURRENCY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CURRENCY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_ORG : "AD_ORGBP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCT_PO` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 29 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCT_PO](../../target/silver/tables/adempiere__m_product_po.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCT_PO.M_PRODUCT_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__M_PRODUCT_PO.C_BPARTNER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCT_PO.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCT_PO.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCT_PO.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCT_PO.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCT_PO.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCT_PO.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCT_PO.UPDATEDBY` |  |  |
| `ISCURRENTVENDOR` | `ADEMPIERE__M_PRODUCT_PO.ISCURRENTVENDOR` |  |  |
| `C_UOM_ID` | `ADEMPIERE__M_PRODUCT_PO.C_UOM_ID` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__M_PRODUCT_PO.C_CURRENCY_ID` |  |  |
| `PRICELIST` | `ADEMPIERE__M_PRODUCT_PO.PRICELIST` |  |  |
| `PRICEPO` | `ADEMPIERE__M_PRODUCT_PO.PRICEPO` |  |  |
| `PRICEEFFECTIVE` | `ADEMPIERE__M_PRODUCT_PO.PRICEEFFECTIVE` |  |  |
| `PRICELASTPO` | `ADEMPIERE__M_PRODUCT_PO.PRICELASTPO` |  |  |
| `PRICELASTINV` | `ADEMPIERE__M_PRODUCT_PO.PRICELASTINV` |  |  |
| `VENDORPRODUCTNO` | `ADEMPIERE__M_PRODUCT_PO.VENDORPRODUCTNO` |  |  |
| `UPC` | `ADEMPIERE__M_PRODUCT_PO.UPC` |  |  |
| `VENDORCATEGORY` | `ADEMPIERE__M_PRODUCT_PO.VENDORCATEGORY` |  |  |
| `DISCONTINUED` | `ADEMPIERE__M_PRODUCT_PO.DISCONTINUED` |  |  |
| `DISCONTINUEDBY` | `ADEMPIERE__M_PRODUCT_PO.DISCONTINUEDBY` |  |  |
| `ORDER_MIN` | `ADEMPIERE__M_PRODUCT_PO.ORDER_MIN` |  |  |
| `ORDER_PACK` | `ADEMPIERE__M_PRODUCT_PO.ORDER_PACK` |  |  |
| `COSTPERORDER` | `ADEMPIERE__M_PRODUCT_PO.COSTPERORDER` |  |  |
| `DELIVERYTIME_PROMISED` | `ADEMPIERE__M_PRODUCT_PO.DELIVERYTIME_PROMISED` |  |  |
| `DELIVERYTIME_ACTUAL` | `ADEMPIERE__M_PRODUCT_PO.DELIVERYTIME_ACTUAL` |  |  |
| `QUALITYRATING` | `ADEMPIERE__M_PRODUCT_PO.QUALITYRATING` |  |  |
| `ROYALTYAMT` | `ADEMPIERE__M_PRODUCT_PO.ROYALTYAMT` |  |  |
| `MANUFACTURER` | `ADEMPIERE__M_PRODUCT_PO.MANUFACTURER` |  |  |
| `DISCONTINUEDAT` | `ADEMPIERE__M_PRODUCT_PO.DISCONTINUEDAT` |  |  |
| `M_PRODUCT_PO_UU` | `ADEMPIERE__M_PRODUCT_PO.M_PRODUCT_PO_UU` |  |  |
