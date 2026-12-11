---
title: "ADEMPIERE.S_EXPENSETYPE"
order: 911
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4dc198
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.S_EXPENSETYPE

<!-- ekos:manual id="source-adempiere.s_expensetype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `S_EXPENSETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISINVOICED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_UOM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_UOM.C_UOM_ID](../../source/tables/adempiere.c_uom.md) |  |  |  |
| 14 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 15 | `C_TAXCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAXCATEGORY.C_TAXCATEGORY_ID](../../source/tables/adempiere.c_taxcategory.md) |  |  |  |
| 16 | `S_EXPENSETYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_TAXCATEGORY](../../source/tables/adempiere.c_taxcategory.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_SEXPENSETYPE |
| → references | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | C_UOM_ID → C_UOM_ID | CUOM_SEXPENSETYPE |
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODUCTCATEGORY_SEXPENSETYPE |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | S_EXPENSETYPE_ID → S_EXPENSETYPE_ID | SEXPENSETYPE_MPRODUCT |

```mermaid
erDiagram
  ADEMPIERE_S_EXPENSETYPE {
    NUMBER S_EXPENSETYPE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISINVOICED
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    VARCHAR2 S_EXPENSETYPE_UU
  }
  ADEMPIERE_C_TAXCATEGORY {
    NUMBER C_TAXCATEGORY_ID PK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY {
    NUMBER M_PRODUCT_CATEGORY_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRODUCT_CATEGORY_PARENT_ID FK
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
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_S_EXPENSETYPE }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_S_EXPENSETYPE : "S_EXPENSETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.S_EXPENSETYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__S_EXPENSETYPE](../../target/silver/tables/adempiere__s_expensetype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `S_EXPENSETYPE_ID` | `ADEMPIERE__S_EXPENSETYPE.S_EXPENSETYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__S_EXPENSETYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__S_EXPENSETYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__S_EXPENSETYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__S_EXPENSETYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__S_EXPENSETYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__S_EXPENSETYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__S_EXPENSETYPE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__S_EXPENSETYPE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__S_EXPENSETYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__S_EXPENSETYPE.DESCRIPTION` |  |  |
| `ISINVOICED` | `ADEMPIERE__S_EXPENSETYPE.ISINVOICED` |  |  |
| `C_UOM_ID` | `ADEMPIERE__S_EXPENSETYPE.C_UOM_ID` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__S_EXPENSETYPE.M_PRODUCT_CATEGORY_ID` |  |  |
| `C_TAXCATEGORY_ID` | `ADEMPIERE__S_EXPENSETYPE.C_TAXCATEGORY_ID` |  |  |
| `S_EXPENSETYPE_UU` | `ADEMPIERE__S_EXPENSETYPE.S_EXPENSETYPE_UU` |  |  |
