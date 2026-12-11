---
title: "ADEMPIERE.M_FORECAST"
order: 739
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bd6d23
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_FORECAST

<!-- ekos:manual id="source-adempiere.m_forecast" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_FORECAST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_CALENDAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CALENDAR.C_CALENDAR_ID](../../source/tables/adempiere.c_calendar.md) |  |  |  |
| 14 | `C_YEAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_YEAR.C_YEAR_ID](../../source/tables/adempiere.c_year.md) |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `M_PRICELIST_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 17 | `M_FORECAST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_MFORECAST |
| → references | [ADEMPIERE.C_YEAR](../../source/tables/adempiere.c_year.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_MFORECAST |
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | M_PRICELIST_ID → M_PRICELIST_ID | MPRICELIST_MFORECAST |
| ← referenced by | [ADEMPIERE.M_FORECASTLINE](../../source/tables/adempiere.m_forecastline.md) | M_FORECAST_ID → M_FORECAST_ID | MFORECAST_MFORECASTLINE |
| ← referenced by | [ADEMPIERE.PP_MRP](../../source/tables/adempiere.pp_mrp.md) | M_FORECAST_ID → M_FORECAST_ID | MFORECAST_PPMRP |

```mermaid
erDiagram
  ADEMPIERE_M_FORECAST {
    NUMBER M_FORECAST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISDEFAULT
    NUMBER C_CALENDAR_ID FK
    NUMBER C_YEAR_ID FK
    CHAR PROCESSING
    NUMBER M_PRICELIST_ID FK
    VARCHAR2 M_FORECAST_UU
  }
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_YEAR {
    NUMBER C_YEAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CALENDAR_ID FK
  }
  ADEMPIERE_M_PRICELIST {
    NUMBER M_PRICELIST_ID PK
    NUMBER BASEPRICELIST_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_FORECASTLINE {
    NUMBER M_FORECASTLINE_ID PK
    NUMBER M_FORECAST_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER SALESREP_ID FK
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
  ADEMPIERE_M_FORECAST }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_FORECAST }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_M_FORECAST }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_PRICELIST }o--o| ADEMPIERE_M_PRICELIST : "BASEPRICELIST_ID"
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_M_FORECAST : "M_FORECAST_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_FORECASTLINE : "M_FORECASTLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_FORECAST : "M_FORECAST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_FORECAST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_FORECAST](../../target/silver/tables/adempiere__m_forecast.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_FORECAST_ID` | `ADEMPIERE__M_FORECAST.M_FORECAST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_FORECAST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_FORECAST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_FORECAST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_FORECAST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_FORECAST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_FORECAST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_FORECAST.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_FORECAST.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_FORECAST.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_FORECAST.HELP` |  |  |
| `ISDEFAULT` | `ADEMPIERE__M_FORECAST.ISDEFAULT` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__M_FORECAST.C_CALENDAR_ID` |  |  |
| `C_YEAR_ID` | `ADEMPIERE__M_FORECAST.C_YEAR_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__M_FORECAST.PROCESSING` |  |  |
| `M_PRICELIST_ID` | `ADEMPIERE__M_FORECAST.M_PRICELIST_ID` |  |  |
| `M_FORECAST_UU` | `ADEMPIERE__M_FORECAST.M_FORECAST_UU` |  |  |
