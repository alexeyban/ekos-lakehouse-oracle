---
title: "ADEMPIERE.M_COMMODITYSHIPMENT"
order: 720
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ac516c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_COMMODITYSHIPMENT

<!-- ekos:manual id="source-adempiere.m_commodityshipment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `EXPORTLICENSENUM` | `VARCHAR2(30 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `HARMONIZEDCODE` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `M_COMMODITYSHIPMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 13 | `M_COMMODITYSHIPMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `COUNTRYOFMANUFACTURE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | COUNTRYOFMANUFACTURE_ID → C_COUNTRY_ID | COUNTRYOFMANUFACTURE_MCOMMODIT |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOMMODITYSHIPMENT |

```mermaid
erDiagram
  ADEMPIERE_M_COMMODITYSHIPMENT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 EXPORTLICENSENUM
    VARCHAR2 HARMONIZEDCODE
    CHAR ISACTIVE
    NUMBER M_PRODUCT_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_COMMODITYSHIPMENT_ID PK
    VARCHAR2 M_COMMODITYSHIPMENT_UU
    NUMBER COUNTRYOFMANUFACTURE_ID FK
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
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
  ADEMPIERE_M_COMMODITYSHIPMENT }o--|| ADEMPIERE_C_COUNTRY : "COUNTRYOFMANUFACTURE_ID"
  ADEMPIERE_M_COMMODITYSHIPMENT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_COMMODITYSHIPMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_COMMODITYSHIPMENT](../../target/silver/tables/adempiere__m_commodityshipment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_COMMODITYSHIPMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_COMMODITYSHIPMENT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_COMMODITYSHIPMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_COMMODITYSHIPMENT.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_COMMODITYSHIPMENT.DESCRIPTION` |  |  |
| `EXPORTLICENSENUM` | `ADEMPIERE__M_COMMODITYSHIPMENT.EXPORTLICENSENUM` |  |  |
| `HARMONIZEDCODE` | `ADEMPIERE__M_COMMODITYSHIPMENT.HARMONIZEDCODE` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_COMMODITYSHIPMENT.ISACTIVE` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_COMMODITYSHIPMENT.M_PRODUCT_ID` |  |  |
| `UPDATED` | `ADEMPIERE__M_COMMODITYSHIPMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_COMMODITYSHIPMENT.UPDATEDBY` |  |  |
| `M_COMMODITYSHIPMENT_ID` | `ADEMPIERE__M_COMMODITYSHIPMENT.M_COMMODITYSHIPMENT_ID` |  |  |
| `M_COMMODITYSHIPMENT_UU` | `ADEMPIERE__M_COMMODITYSHIPMENT.M_COMMODITYSHIPMENT_UU` |  |  |
| `COUNTRYOFMANUFACTURE_ID` | `ADEMPIERE__M_COMMODITYSHIPMENT.COUNTRYOFMANUFACTURE_ID` |  |  |
