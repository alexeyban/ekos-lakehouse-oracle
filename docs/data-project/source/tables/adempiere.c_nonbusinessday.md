---
title: "ADEMPIERE.C_NONBUSINESSDAY"
order: 549
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e93359
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_NONBUSINESSDAY

<!-- ekos:manual id="source-adempiere.c_nonbusinessday" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_NONBUSINESSDAY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 10 | `DATE1` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `C_CALENDAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CALENDAR.C_CALENDAR_ID](../../source/tables/adempiere.c_calendar.md) |  |  |  |
| 12 | `C_NONBUSINESSDAY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `C_COUNTRY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | C_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRY_CNONBUSINESSDAY |
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | C_CALENDARNONBUSINESSDAY |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | C_NONBUSINESDAYSCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | C_NONBUSINESDAYSORG |

```mermaid
erDiagram
  ADEMPIERE_C_NONBUSINESSDAY {
    NUMBER C_NONBUSINESSDAY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    DATE DATE1
    NUMBER C_CALENDAR_ID FK
    VARCHAR2 C_NONBUSINESSDAY_UU
    NUMBER C_COUNTRY_ID FK
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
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
  ADEMPIERE_C_NONBUSINESSDAY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_NONBUSINESSDAY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_NONBUSINESSDAY](../../target/silver/tables/adempiere__c_nonbusinessday.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_NONBUSINESSDAY_ID` | `ADEMPIERE__C_NONBUSINESSDAY.C_NONBUSINESSDAY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_NONBUSINESSDAY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_NONBUSINESSDAY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_NONBUSINESSDAY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_NONBUSINESSDAY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_NONBUSINESSDAY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_NONBUSINESSDAY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_NONBUSINESSDAY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_NONBUSINESSDAY.NAME` |  |  |
| `DATE1` | `ADEMPIERE__C_NONBUSINESSDAY.DATE1` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__C_NONBUSINESSDAY.C_CALENDAR_ID` |  |  |
| `C_NONBUSINESSDAY_UU` | `ADEMPIERE__C_NONBUSINESSDAY.C_NONBUSINESSDAY_UU` |  |  |
| `C_COUNTRY_ID` | `ADEMPIERE__C_NONBUSINESSDAY.C_COUNTRY_ID` |  |  |
