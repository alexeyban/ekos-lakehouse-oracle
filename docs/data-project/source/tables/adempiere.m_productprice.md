---
title: "ADEMPIERE.M_PRODUCTPRICE"
order: 780
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.45ef1d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCTPRICE

<!-- ekos:manual id="source-adempiere.m_productprice" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRICELIST_VERSION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRICELIST_VERSION.M_PRICELIST_VERSION_ID](../../source/tables/adempiere.m_pricelist_version.md) |  |  |  |
| 2 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PRICELIST` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 11 | `PRICESTD` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PRICELIMIT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_PRODUCTPRICE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `M_PRODUCTPRICE_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRICELIST_VERSION](../../source/tables/adempiere.m_pricelist_version.md) | M_PRICELIST_VERSION_ID → M_PRICELIST_VERSION_ID | MPRICELISTVER_MPRODUCTPRICE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MPRODUCTPRICE |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCTPRICE {
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER PRICELIST
    NUMBER PRICESTD
    NUMBER PRICELIMIT
    VARCHAR2 M_PRODUCTPRICE_UU
    NUMBER M_PRODUCTPRICE_ID PK
  }
  ADEMPIERE_M_PRICELIST_VERSION {
    NUMBER M_PRICELIST_VERSION_ID PK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER M_PRICELIST_VERSION_BASE_ID FK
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
  ADEMPIERE_M_PRODUCTPRICE }o--|| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_ID"
  ADEMPIERE_M_PRODUCTPRICE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRICELIST_VERSION }o--o| ADEMPIERE_M_PRICELIST_VERSION : "M_PRICELIST_VERSION_BASE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCTPRICE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCTPRICE](../../target/silver/tables/adempiere__m_productprice.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRICELIST_VERSION_ID` | `ADEMPIERE__M_PRODUCTPRICE.M_PRICELIST_VERSION_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_PRODUCTPRICE.M_PRODUCT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCTPRICE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCTPRICE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCTPRICE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCTPRICE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCTPRICE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCTPRICE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCTPRICE.UPDATEDBY` |  |  |
| `PRICELIST` | `ADEMPIERE__M_PRODUCTPRICE.PRICELIST` |  |  |
| `PRICESTD` | `ADEMPIERE__M_PRODUCTPRICE.PRICESTD` |  |  |
| `PRICELIMIT` | `ADEMPIERE__M_PRODUCTPRICE.PRICELIMIT` |  |  |
| `M_PRODUCTPRICE_UU` | `ADEMPIERE__M_PRODUCTPRICE.M_PRODUCTPRICE_UU` |  |  |
| `M_PRODUCTPRICE_ID` | `ADEMPIERE__M_PRODUCTPRICE.M_PRODUCTPRICE_ID` |  |  |
