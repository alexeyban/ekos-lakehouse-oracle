---
title: "ADEMPIERE.M_STORAGERESERVATION"
order: 822
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.068c99
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_STORAGERESERVATION

<!-- ekos:manual id="source-adempiere.m_storagereservation" -->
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
| 7 | `ISSOTRX` | `CHAR(1)` | NOT NULL | yes | PK |  |  |  |  |
| 8 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 9 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 10 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `M_STORAGERESERVATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_MSTORARE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MSTORAGERESERVATION |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_MSTORAGERESERVATION |

```mermaid
erDiagram
  ADEMPIERE_M_STORAGERESERVATION {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE DATELASTINVENTORY
    CHAR ISACTIVE
    CHAR ISSOTRX PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_WAREHOUSE_ID PK,FK
    NUMBER QTY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 M_STORAGERESERVATION_UU
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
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
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_M_STORAGERESERVATION }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_STORAGERESERVATION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_STORAGERESERVATION }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_STORAGERESERVATION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 2 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_STORAGERESERVATION](../../target/silver/tables/adempiere__m_storagereservation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_STORAGERESERVATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_STORAGERESERVATION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_STORAGERESERVATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_STORAGERESERVATION.CREATEDBY` |  |  |
| `DATELASTINVENTORY` | `ADEMPIERE__M_STORAGERESERVATION.DATELASTINVENTORY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_STORAGERESERVATION.ISACTIVE` |  |  |
| `ISSOTRX` | `ADEMPIERE__M_STORAGERESERVATION.ISSOTRX` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_STORAGERESERVATION.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_STORAGERESERVATION.M_PRODUCT_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__M_STORAGERESERVATION.M_WAREHOUSE_ID` |  |  |
| `QTY` | `ADEMPIERE__M_STORAGERESERVATION.QTY` |  |  |
| `UPDATED` | `ADEMPIERE__M_STORAGERESERVATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_STORAGERESERVATION.UPDATEDBY` |  |  |
| `M_STORAGERESERVATION_UU` | `ADEMPIERE__M_STORAGERESERVATION.M_STORAGERESERVATION_UU` |  |  |
