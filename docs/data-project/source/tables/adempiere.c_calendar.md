---
title: "ADEMPIERE.C_CALENDAR"
order: 482
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.03ca4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CALENDAR

<!-- ekos:manual id="source-adempiere.c_calendar" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CALENDAR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_CALENDAR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | C_CALENDARCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_CALENDARORG |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_ADORGINFO |
| ← referenced by | [ADEMPIERE.C_NONBUSINESSDAY](../../source/tables/adempiere.c_nonbusinessday.md) | C_CALENDAR_ID → C_CALENDAR_ID | C_CALENDARNONBUSINESSDAY |
| ← referenced by | [ADEMPIERE.C_YEAR](../../source/tables/adempiere.c_year.md) | C_CALENDAR_ID → C_CALENDAR_ID | C_CALENDAR_YEAR |
| ← referenced by | [ADEMPIERE.M_DEMAND](../../source/tables/adempiere.m_demand.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_MDEMAND |
| ← referenced by | [ADEMPIERE.M_FORECAST](../../source/tables/adempiere.m_forecast.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_MFORECAST |
| ← referenced by | [ADEMPIERE.PA_REPORT](../../source/tables/adempiere.pa_report.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_PAREPORT |
| ← referenced by | [ADEMPIERE.PA_REPORTCUBE](../../source/tables/adempiere.pa_reportcube.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_PAREPORTCUBE |

```mermaid
erDiagram
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 C_CALENDAR_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_CLIENTINFO {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_ACCTSCHEMA1_ID FK
    NUMBER C_UOM_VOLUME_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_TIME_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER M_PRODUCTFREIGHT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER LOGO_ID FK
    NUMBER LOGOREPORT_ID FK
    NUMBER LOGOWEB_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
    NUMBER STORAGEARCHIVE_ID FK
    NUMBER C_CHARGEFREIGHT_ID FK
    NUMBER STORAGEIMAGE_ID FK
  }
  ADEMPIERE_AD_ORGINFO {
    NUMBER AD_ORG_ID PK,FK
    NUMBER C_LOCATION_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER PARENT_ORG_ID FK
    NUMBER AD_ORGTYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER TRANSFERBANK_ID FK
    NUMBER TRANSFERCASHBOOK_ID FK
    NUMBER DROPSHIP_WAREHOUSE_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER LOGO_ID FK
  }
  ADEMPIERE_C_NONBUSINESSDAY {
    NUMBER C_NONBUSINESSDAY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_COUNTRY_ID FK
  }
  ADEMPIERE_C_YEAR {
    NUMBER C_YEAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CALENDAR_ID FK
  }
  ADEMPIERE_M_DEMAND {
    NUMBER M_DEMAND_ID PK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_M_FORECAST {
    NUMBER M_FORECAST_ID PK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_YEAR_ID FK
    NUMBER M_PRICELIST_ID FK
  }
  ADEMPIERE_PA_REPORT {
    NUMBER PA_REPORT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER PA_REPORTCUBE_ID FK
  }
  ADEMPIERE_PA_REPORTCUBE {
    NUMBER C_CALENDAR_ID FK
    NUMBER PA_REPORTCUBE_ID PK
  }
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_ORG : "PARENT_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_DEMAND }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_DEMAND }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_M_FORECAST }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_FORECAST }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_PA_REPORTCUBE : "PA_REPORTCUBE_ID"
  ADEMPIERE_PA_REPORTCUBE }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CALENDAR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CALENDAR](../../target/silver/tables/adempiere__c_calendar.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CALENDAR_ID` | `ADEMPIERE__C_CALENDAR.C_CALENDAR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CALENDAR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CALENDAR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CALENDAR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CALENDAR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CALENDAR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CALENDAR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CALENDAR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_CALENDAR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CALENDAR.DESCRIPTION` |  |  |
| `C_CALENDAR_UU` | `ADEMPIERE__C_CALENDAR.C_CALENDAR_UU` |  |  |
