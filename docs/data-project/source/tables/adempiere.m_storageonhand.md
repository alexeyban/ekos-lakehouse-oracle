---
title: "ADEMPIERE.M_STORAGEONHAND"
order: 821
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8d2eac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_STORAGEONHAND

<!-- ekos:manual id="source-adempiere.m_storageonhand" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DATELASTINVENTORY` | `DATE` | null | yes |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 8 | `M_LOCATOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_LOCATOR.M_LOCATOR_ID](../../source/tables/adempiere.m_locator.md) |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `QTYONHAND` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `M_STORAGEONHAND_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `DATEMATERIALPOLICY` | `DATE` | NOT NULL | yes | PK |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_MSTORAOH |
| → references | [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) | M_LOCATOR_ID → M_LOCATOR_ID | MLOCATOR_MSTORAGEONHAND |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MSTORAGEONHAND |

```mermaid
erDiagram
  ADEMPIERE_M_STORAGEONHAND {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE DATELASTINVENTORY
    CHAR ISACTIVE
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_LOCATOR_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER QTYONHAND
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_STORAGEONHAND_UU
    DATE DATEMATERIALPOLICY PK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_LOCATOR {
    NUMBER M_LOCATOR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_LOCATORTYPE_ID FK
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
  ADEMPIERE_M_STORAGEONHAND }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_STORAGEONHAND }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_STORAGEONHAND }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_STORAGEONHAND` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 20 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_STORAGEONHAND](../../target/silver/tables/adempiere__m_storageonhand.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_STORAGEONHAND.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_STORAGEONHAND.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_STORAGEONHAND.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_STORAGEONHAND.CREATEDBY` |  |  |
| `DATELASTINVENTORY` | `ADEMPIERE__M_STORAGEONHAND.DATELASTINVENTORY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_STORAGEONHAND.ISACTIVE` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_STORAGEONHAND.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_LOCATOR_ID` | `ADEMPIERE__M_STORAGEONHAND.M_LOCATOR_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_STORAGEONHAND.M_PRODUCT_ID` |  |  |
| `QTYONHAND` | `ADEMPIERE__M_STORAGEONHAND.QTYONHAND` |  |  |
| `UPDATED` | `ADEMPIERE__M_STORAGEONHAND.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_STORAGEONHAND.UPDATEDBY` |  |  |
| `M_STORAGEONHAND_UU` | `ADEMPIERE__M_STORAGEONHAND.M_STORAGEONHAND_UU` |  |  |
| `DATEMATERIALPOLICY` | `ADEMPIERE__M_STORAGEONHAND.DATEMATERIALPOLICY` |  |  |
