---
title: "ADEMPIERE.C_YEAR"
order: 639
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ee2d80
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_YEAR

<!-- ekos:manual id="source-adempiere.c_year" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_YEAR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `FISCALYEAR` | `VARCHAR2(10 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_CALENDAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CALENDAR.C_CALENDAR_ID](../../source/tables/adempiere.c_calendar.md) |  |  |  |
| 12 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `C_YEAR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | C_CALENDAR_YEAR |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | C_YEARCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_YEARORG |
| ← referenced by | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_YEAR_ID → C_YEAR_ID | C_YEAR_PERIOD |
| ← referenced by | [ADEMPIERE.HR_PERIOD](../../source/tables/adempiere.hr_period.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_HRPERIOD |
| ← referenced by | [ADEMPIERE.HR_YEAR](../../source/tables/adempiere.hr_year.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_HRYEAR |
| ← referenced by | [ADEMPIERE.M_DEMAND](../../source/tables/adempiere.m_demand.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_MDEMAND |
| ← referenced by | [ADEMPIERE.M_FORECAST](../../source/tables/adempiere.m_forecast.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_MFORECAST |

```mermaid
erDiagram
  ADEMPIERE_C_YEAR {
    NUMBER C_YEAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 FISCALYEAR
    VARCHAR2 DESCRIPTION
    NUMBER C_CALENDAR_ID FK
    CHAR PROCESSING
    VARCHAR2 C_YEAR_UU
  }
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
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
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_HR_PERIOD {
    NUMBER C_PERIOD_ID FK
    NUMBER C_YEAR_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID PK
    NUMBER HR_YEAR_ID FK
  }
  ADEMPIERE_HR_YEAR {
    NUMBER C_YEAR_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_YEAR_ID PK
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
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_PERIOD }o--o| ADEMPIERE_HR_YEAR : "HR_YEAR_ID"
  ADEMPIERE_HR_YEAR }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_M_DEMAND }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_DEMAND }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_M_FORECAST }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_FORECAST }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_YEAR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_YEAR](../../target/silver/tables/adempiere__c_year.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_YEAR_ID` | `ADEMPIERE__C_YEAR.C_YEAR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_YEAR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_YEAR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_YEAR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_YEAR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_YEAR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_YEAR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_YEAR.UPDATEDBY` |  |  |
| `FISCALYEAR` | `ADEMPIERE__C_YEAR.FISCALYEAR` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_YEAR.DESCRIPTION` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__C_YEAR.C_CALENDAR_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__C_YEAR.PROCESSING` |  |  |
| `C_YEAR_UU` | `ADEMPIERE__C_YEAR.C_YEAR_UU` |  |  |
