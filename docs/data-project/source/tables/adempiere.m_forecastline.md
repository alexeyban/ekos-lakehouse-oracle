---
title: "ADEMPIERE.M_FORECASTLINE"
order: 740
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5a7049
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_FORECASTLINE

<!-- ekos:manual id="source-adempiere.m_forecastline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_FORECASTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_FORECAST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_FORECAST.M_FORECAST_ID](../../source/tables/adempiere.m_forecast.md) |  |  |  |
| 10 | `C_PERIOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 13 | `QTYCALCULATED` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 15 | `DATEPROMISED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 16 | `SALESREP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 17 | `M_FORECASTLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | CPERIOD_MFORECASTLINE |
| → references | [ADEMPIERE.M_FORECAST](../../source/tables/adempiere.m_forecast.md) | M_FORECAST_ID → M_FORECAST_ID | MFORECAST_MFORECASTLINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MFORECASTLINE |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_MFORECASTLINE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | SALESREP_MFORECASTLINE |
| ← referenced by | [ADEMPIERE.M_DEMANDDETAIL](../../source/tables/adempiere.m_demanddetail.md) | M_FORECASTLINE_ID → M_FORECASTLINE_ID | MFORECASTLINE_MDEMANDDETAIL |
| ← referenced by | [ADEMPIERE.PP_MRP](../../source/tables/adempiere.pp_mrp.md) | M_FORECASTLINE_ID → M_FORECASTLINE_ID | MFORECASTLINE_PPMRP |

```mermaid
erDiagram
  ADEMPIERE_M_FORECASTLINE {
    NUMBER M_FORECASTLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_FORECAST_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER QTY
    NUMBER M_PRODUCT_ID FK
    NUMBER QTYCALCULATED
    NUMBER M_WAREHOUSE_ID FK
    DATE DATEPROMISED
    NUMBER SALESREP_ID FK
    VARCHAR2 M_FORECASTLINE_UU
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_M_FORECAST {
    NUMBER M_FORECAST_ID PK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_YEAR_ID FK
    NUMBER M_PRICELIST_ID FK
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
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_M_DEMANDDETAIL {
    NUMBER M_DEMANDDETAIL_ID PK
    NUMBER M_DEMANDLINE_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER C_ORDERLINE_ID FK
  }
  ADEMPIERE_PP_MRP {
    NUMBER C_BPARTNER_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_FORECAST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_MRP_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER DD_ORDERLINE_ID FK
  }
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_M_FORECAST : "M_FORECAST_ID"
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_FORECASTLINE }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_DEMANDDETAIL }o--o| ADEMPIERE_M_FORECASTLINE : "M_FORECASTLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_FORECASTLINE : "M_FORECASTLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_FORECAST : "M_FORECAST_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_MRP }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_FORECASTLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_FORECASTLINE](../../target/silver/tables/adempiere__m_forecastline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_FORECASTLINE_ID` | `ADEMPIERE__M_FORECASTLINE.M_FORECASTLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_FORECASTLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_FORECASTLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_FORECASTLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_FORECASTLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_FORECASTLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_FORECASTLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_FORECASTLINE.UPDATEDBY` |  |  |
| `M_FORECAST_ID` | `ADEMPIERE__M_FORECASTLINE.M_FORECAST_ID` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__M_FORECASTLINE.C_PERIOD_ID` |  |  |
| `QTY` | `ADEMPIERE__M_FORECASTLINE.QTY` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_FORECASTLINE.M_PRODUCT_ID` |  |  |
| `QTYCALCULATED` | `ADEMPIERE__M_FORECASTLINE.QTYCALCULATED` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__M_FORECASTLINE.M_WAREHOUSE_ID` |  |  |
| `DATEPROMISED` | `ADEMPIERE__M_FORECASTLINE.DATEPROMISED` |  |  |
| `SALESREP_ID` | `ADEMPIERE__M_FORECASTLINE.SALESREP_ID` |  |  |
| `M_FORECASTLINE_UU` | `ADEMPIERE__M_FORECASTLINE.M_FORECASTLINE_UU` |  |  |
