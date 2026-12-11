---
title: "ADEMPIERE.M_PERPETUALINV"
order: 768
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.22f0ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PERPETUALINV

<!-- ekos:manual id="source-adempiere.m_perpetualinv" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PERPETUALINV_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `NOINVENTORYCOUNT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  | Number of Inventory Counts per Year |
| 12 | `NOPRODUCTCOUNT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  | Number of times to count each product per year |
| 13 | `COUNTHIGHMOVEMENT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  | Count Proecucts with high movement every time |
| 14 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 16 | `DATENEXTRUN` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 17 | `NUMBEROFRUNS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `M_PRODUCT_CATEGORY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRODUCT_CATEGORY.M_PRODUCT_CATEGORY_ID](../../source/tables/adempiere.m_product_category.md) |  |  |  |
| 19 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 20 | `M_PERPETUALINV_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md) | M_PRODUCT_CATEGORY_ID → M_PRODUCT_CATEGORY_ID | MPRODCATEGORY_MPERPETUALINV |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_MPERPETUALINV |
| ← referenced by | [ADEMPIERE.M_INVENTORY](../../source/tables/adempiere.m_inventory.md) | M_PERPETUALINV_ID → M_PERPETUALINV_ID | MPERPETUALINV_MINVENTORY |

```mermaid
erDiagram
  ADEMPIERE_M_PERPETUALINV {
    NUMBER M_PERPETUALINV_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER NOINVENTORYCOUNT "Number of Inventory Counts per Year"
    NUMBER NOPRODUCTCOUNT "Number of times to count each product per year"
    CHAR COUNTHIGHMOVEMENT "Count Proecucts with high movement every time"
    CHAR PROCESSING
    DATE DATELASTRUN
    DATE DATENEXTRUN
    NUMBER NUMBEROFRUNS
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_WAREHOUSE_ID FK
    VARCHAR2 M_PERPETUALINV_UU
  }
  ADEMPIERE_M_PRODUCT_CATEGORY {
    NUMBER M_PRODUCT_CATEGORY_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRODUCT_CATEGORY_PARENT_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_M_INVENTORY {
    NUMBER M_INVENTORY_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PERPETUALINV_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_PERPETUALINV }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_ID"
  ADEMPIERE_M_PERPETUALINV }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY }o--o| ADEMPIERE_M_PRODUCT_CATEGORY : "M_PRODUCT_CATEGORY_PARENT_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_M_PERPETUALINV : "M_PERPETUALINV_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_M_INVENTORY : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PERPETUALINV` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PERPETUALINV](../../target/silver/tables/adempiere__m_perpetualinv.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PERPETUALINV_ID` | `ADEMPIERE__M_PERPETUALINV.M_PERPETUALINV_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PERPETUALINV.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PERPETUALINV.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PERPETUALINV.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PERPETUALINV.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PERPETUALINV.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PERPETUALINV.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PERPETUALINV.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_PERPETUALINV.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_PERPETUALINV.DESCRIPTION` |  |  |
| `NOINVENTORYCOUNT` | `ADEMPIERE__M_PERPETUALINV.NOINVENTORYCOUNT` |  |  |
| `NOPRODUCTCOUNT` | `ADEMPIERE__M_PERPETUALINV.NOPRODUCTCOUNT` |  |  |
| `COUNTHIGHMOVEMENT` | `ADEMPIERE__M_PERPETUALINV.COUNTHIGHMOVEMENT` |  |  |
| `PROCESSING` | `ADEMPIERE__M_PERPETUALINV.PROCESSING` |  |  |
| `DATELASTRUN` | `ADEMPIERE__M_PERPETUALINV.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__M_PERPETUALINV.DATENEXTRUN` |  |  |
| `NUMBEROFRUNS` | `ADEMPIERE__M_PERPETUALINV.NUMBEROFRUNS` |  |  |
| `M_PRODUCT_CATEGORY_ID` | `ADEMPIERE__M_PERPETUALINV.M_PRODUCT_CATEGORY_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__M_PERPETUALINV.M_WAREHOUSE_ID` |  |  |
| `M_PERPETUALINV_UU` | `ADEMPIERE__M_PERPETUALINV.M_PERPETUALINV_UU` |  |  |
