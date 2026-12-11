---
title: "ADEMPIERE.M_REPLENISH"
order: 800
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fa5584
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_REPLENISH

<!-- ekos:manual id="source-adempiere.m_replenish" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 2 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `REPLENISHTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `LEVEL_MIN` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `LEVEL_MAX` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `M_WAREHOUSESOURCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 14 | `M_LOCATOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_LOCATOR.M_LOCATOR_ID](../../source/tables/adempiere.m_locator.md) |  |  |  |
| 15 | `M_REPLENISH_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `QTYBATCHSIZE` | `NUMBER` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) | M_LOCATOR_ID → M_LOCATOR_ID | MLOCATOR_MREPLENISH |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSESOURCE_ID → M_WAREHOUSE_ID | MWAREHOUSESOURCE_MREPLENISH |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | M_PRODUCT_REPLENISH |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | M_WAREHOUSE_REPLENISH |

```mermaid
erDiagram
  ADEMPIERE_M_REPLENISH {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_WAREHOUSE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR REPLENISHTYPE
    NUMBER LEVEL_MIN
    NUMBER LEVEL_MAX
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_LOCATOR_ID FK
    VARCHAR2 M_REPLENISH_UU
    NUMBER QTYBATCHSIZE
  }
  ADEMPIERE_M_LOCATOR {
    NUMBER M_LOCATOR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_LOCATORTYPE_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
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
  ADEMPIERE_M_REPLENISH }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_REPLENISH }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_REPLENISH }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_REPLENISH }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_LOCATOR : "M_RESERVELOCATOR_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_REPLENISH` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 19 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_REPLENISH](../../target/silver/tables/adempiere__m_replenish.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCT_ID` | `ADEMPIERE__M_REPLENISH.M_PRODUCT_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__M_REPLENISH.M_WAREHOUSE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_REPLENISH.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_REPLENISH.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_REPLENISH.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_REPLENISH.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_REPLENISH.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_REPLENISH.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_REPLENISH.UPDATEDBY` |  |  |
| `REPLENISHTYPE` | `ADEMPIERE__M_REPLENISH.REPLENISHTYPE` |  |  |
| `LEVEL_MIN` | `ADEMPIERE__M_REPLENISH.LEVEL_MIN` |  |  |
| `LEVEL_MAX` | `ADEMPIERE__M_REPLENISH.LEVEL_MAX` |  |  |
| `M_WAREHOUSESOURCE_ID` | `ADEMPIERE__M_REPLENISH.M_WAREHOUSESOURCE_ID` |  |  |
| `M_LOCATOR_ID` | `ADEMPIERE__M_REPLENISH.M_LOCATOR_ID` |  |  |
| `M_REPLENISH_UU` | `ADEMPIERE__M_REPLENISH.M_REPLENISH_UU` |  |  |
| `QTYBATCHSIZE` | `ADEMPIERE__M_REPLENISH.QTYBATCHSIZE` |  |  |
