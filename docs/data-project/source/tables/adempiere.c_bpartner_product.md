---
title: "ADEMPIERE.C_BPARTNER_PRODUCT"
order: 471
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.eb0163
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BPARTNER_PRODUCT

<!-- ekos:manual id="source-adempiere.c_bpartner_product" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 2 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `SHELFLIFEMINPCT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `SHELFLIFEMINDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `QUALITYRATING` | `NUMBER` | null |  |  |  |  |  |  |
| 14 | `VENDORPRODUCTNO` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 15 | `VENDORCATEGORY` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 16 | `MANUFACTURER` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 17 | `ISMANUFACTURER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `C_BPARTNER_PRODUCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPPRODUCT |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_CBPPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_C_BPARTNER_PRODUCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER SHELFLIFEMINPCT
    NUMBER SHELFLIFEMINDAYS
    NUMBER QUALITYRATING
    VARCHAR2 VENDORPRODUCTNO
    VARCHAR2 VENDORCATEGORY
    VARCHAR2 MANUFACTURER
    CHAR ISMANUFACTURER
    VARCHAR2 C_BPARTNER_PRODUCT_UU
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
  ADEMPIERE_C_BPARTNER_PRODUCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER_PRODUCT }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BPARTNER_PRODUCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_BPARTNER_PRODUCT](../../target/silver/tables/adempiere__c_bpartner_product.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BPARTNER_ID` | `ADEMPIERE__C_BPARTNER_PRODUCT.C_BPARTNER_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__C_BPARTNER_PRODUCT.M_PRODUCT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BPARTNER_PRODUCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BPARTNER_PRODUCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BPARTNER_PRODUCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BPARTNER_PRODUCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BPARTNER_PRODUCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BPARTNER_PRODUCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BPARTNER_PRODUCT.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BPARTNER_PRODUCT.DESCRIPTION` |  |  |
| `SHELFLIFEMINPCT` | `ADEMPIERE__C_BPARTNER_PRODUCT.SHELFLIFEMINPCT` |  |  |
| `SHELFLIFEMINDAYS` | `ADEMPIERE__C_BPARTNER_PRODUCT.SHELFLIFEMINDAYS` |  |  |
| `QUALITYRATING` | `ADEMPIERE__C_BPARTNER_PRODUCT.QUALITYRATING` |  |  |
| `VENDORPRODUCTNO` | `ADEMPIERE__C_BPARTNER_PRODUCT.VENDORPRODUCTNO` |  |  |
| `VENDORCATEGORY` | `ADEMPIERE__C_BPARTNER_PRODUCT.VENDORCATEGORY` |  |  |
| `MANUFACTURER` | `ADEMPIERE__C_BPARTNER_PRODUCT.MANUFACTURER` |  |  |
| `ISMANUFACTURER` | `ADEMPIERE__C_BPARTNER_PRODUCT.ISMANUFACTURER` |  |  |
| `C_BPARTNER_PRODUCT_UU` | `ADEMPIERE__C_BPARTNER_PRODUCT.C_BPARTNER_PRODUCT_UU` |  |  |
