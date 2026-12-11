---
title: "ADEMPIERE.M_DEMAND"
order: 727
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.21d3df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DEMAND

<!-- ekos:manual id="source-adempiere.m_demand" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DEMAND_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 16 | `M_DEMAND_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_MDEMAND |
| → references | [ADEMPIERE.C_YEAR](../../source/tables/adempiere.c_year.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_MDEMAND |
| ← referenced by | [ADEMPIERE.M_DEMANDLINE](../../source/tables/adempiere.m_demandline.md) | M_DEMAND_ID → M_DEMAND_ID | MDEMAND_MDEMANDLINE |

```mermaid
erDiagram
  ADEMPIERE_M_DEMAND {
    NUMBER M_DEMAND_ID PK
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
    VARCHAR2 M_DEMAND_UU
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
  ADEMPIERE_M_DEMANDLINE {
    NUMBER M_DEMANDLINE_ID PK
    NUMBER M_DEMAND_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_DEMAND }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_DEMAND }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_M_DEMANDLINE }o--|| ADEMPIERE_M_DEMAND : "M_DEMAND_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DEMAND` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_DEMAND](../../target/silver/tables/adempiere__m_demand.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DEMAND_ID` | `ADEMPIERE__M_DEMAND.M_DEMAND_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DEMAND.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DEMAND.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DEMAND.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DEMAND.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DEMAND.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DEMAND.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DEMAND.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_DEMAND.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_DEMAND.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_DEMAND.HELP` |  |  |
| `ISDEFAULT` | `ADEMPIERE__M_DEMAND.ISDEFAULT` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__M_DEMAND.C_CALENDAR_ID` |  |  |
| `C_YEAR_ID` | `ADEMPIERE__M_DEMAND.C_YEAR_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__M_DEMAND.PROCESSING` |  |  |
| `M_DEMAND_UU` | `ADEMPIERE__M_DEMAND.M_DEMAND_UU` |  |  |
