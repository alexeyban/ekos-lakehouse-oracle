---
title: "ADEMPIERE.M_DEMANDDETAIL"
order: 728
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e34c7b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DEMANDDETAIL

<!-- ekos:manual id="source-adempiere.m_demanddetail" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DEMANDDETAIL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_DEMANDLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_DEMANDLINE.M_DEMANDLINE_ID](../../source/tables/adempiere.m_demandline.md) |  |  |  |
| 10 | `M_FORECASTLINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_FORECASTLINE.M_FORECASTLINE_ID](../../source/tables/adempiere.m_forecastline.md) |  |  |  |
| 11 | `M_REQUISITIONLINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_REQUISITIONLINE.M_REQUISITIONLINE_ID](../../source/tables/adempiere.m_requisitionline.md) |  |  |  |
| 12 | `C_ORDERLINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ORDERLINE.C_ORDERLINE_ID](../../source/tables/adempiere.c_orderline.md) |  |  |  |
| 13 | `M_DEMANDDETAIL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | C_ORDERLINE_ID → C_ORDERLINE_ID | CORDERLINE_MDEMANDDETAIL |
| → references | [ADEMPIERE.M_DEMANDLINE](../../source/tables/adempiere.m_demandline.md) | M_DEMANDLINE_ID → M_DEMANDLINE_ID | MDEMANDLINE_MDEMANDDETAIL |
| → references | [ADEMPIERE.M_FORECASTLINE](../../source/tables/adempiere.m_forecastline.md) | M_FORECASTLINE_ID → M_FORECASTLINE_ID | MFORECASTLINE_MDEMANDDETAIL |
| → references | [ADEMPIERE.M_REQUISITIONLINE](../../source/tables/adempiere.m_requisitionline.md) | M_REQUISITIONLINE_ID → M_REQUISITIONLINE_ID | MREQLINE_MDEMANDDETAIL |

```mermaid
erDiagram
  ADEMPIERE_M_DEMANDDETAIL {
    NUMBER M_DEMANDDETAIL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_DEMANDLINE_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER C_ORDERLINE_ID FK
    VARCHAR2 M_DEMANDDETAIL_UU
  }
  ADEMPIERE_C_ORDERLINE {
    NUMBER C_ORDERLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER REF_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER LINK_ORDERLINE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_M_DEMANDLINE {
    NUMBER M_DEMANDLINE_ID PK
    NUMBER M_DEMAND_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_FORECASTLINE {
    NUMBER M_FORECASTLINE_ID PK
    NUMBER M_FORECAST_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER SALESREP_ID FK
  }
  ADEMPIERE_M_REQUISITIONLINE {
    NUMBER M_REQUISITIONLINE_ID PK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_M_DEMANDDETAIL }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_DEMANDDETAIL }o--|| ADEMPIERE_M_DEMANDLINE : "M_DEMANDLINE_ID"
  ADEMPIERE_M_DEMANDDETAIL }o--o| ADEMPIERE_M_FORECASTLINE : "M_FORECASTLINE_ID"
  ADEMPIERE_M_DEMANDDETAIL }o--o| ADEMPIERE_M_REQUISITIONLINE : "M_REQUISITIONLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "REF_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "LINK_ORDERLINE_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DEMANDDETAIL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_DEMANDDETAIL](../../target/silver/tables/adempiere__m_demanddetail.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DEMANDDETAIL_ID` | `ADEMPIERE__M_DEMANDDETAIL.M_DEMANDDETAIL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DEMANDDETAIL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DEMANDDETAIL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DEMANDDETAIL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DEMANDDETAIL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DEMANDDETAIL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DEMANDDETAIL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DEMANDDETAIL.UPDATEDBY` |  |  |
| `M_DEMANDLINE_ID` | `ADEMPIERE__M_DEMANDDETAIL.M_DEMANDLINE_ID` |  |  |
| `M_FORECASTLINE_ID` | `ADEMPIERE__M_DEMANDDETAIL.M_FORECASTLINE_ID` |  |  |
| `M_REQUISITIONLINE_ID` | `ADEMPIERE__M_DEMANDDETAIL.M_REQUISITIONLINE_ID` |  |  |
| `C_ORDERLINE_ID` | `ADEMPIERE__M_DEMANDDETAIL.C_ORDERLINE_ID` |  |  |
| `M_DEMANDDETAIL_UU` | `ADEMPIERE__M_DEMANDDETAIL.M_DEMANDDETAIL_UU` |  |  |
