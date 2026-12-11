---
title: "ADEMPIERE.HR_YEAR"
order: 684
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.006eeb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_YEAR

<!-- ekos:manual id="source-adempiere.hr_year" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_YEAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_YEAR.C_YEAR_ID](../../source/tables/adempiere.c_year.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 7 | `HR_YEAR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NETDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PROCESSED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 11 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `QTY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `HR_YEAR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_YEAR](../../source/tables/adempiere.c_year.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_HRYEAR |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRYEAR |
| ← referenced by | [ADEMPIERE.HR_PERIOD](../../source/tables/adempiere.hr_period.md) | HR_YEAR_ID → HR_YEAR_ID | HRYEAR_HRPERIOD |

```mermaid
erDiagram
  ADEMPIERE_HR_YEAR {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_YEAR_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_YEAR_ID PK
    CHAR ISACTIVE
    NUMBER NETDAYS
    CHAR PROCESSED
    CHAR PROCESSING
    NUMBER QTY
    DATE STARTDATE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 HR_YEAR_UU
  }
  ADEMPIERE_C_YEAR {
    NUMBER C_YEAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CALENDAR_ID FK
  }
  ADEMPIERE_HR_PAYROLL {
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER HR_CONTRACT_ID FK
    NUMBER HR_PAYROLL_ID PK
  }
  ADEMPIERE_HR_PERIOD {
    NUMBER C_PERIOD_ID FK
    NUMBER C_YEAR_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID PK
    NUMBER HR_YEAR_ID FK
  }
  ADEMPIERE_HR_YEAR }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_YEAR }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PERIOD }o--o| ADEMPIERE_HR_YEAR : "HR_YEAR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_YEAR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_YEAR](../../target/silver/tables/adempiere__hr_year.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__HR_YEAR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_YEAR.AD_ORG_ID` |  |  |
| `C_YEAR_ID` | `ADEMPIERE__HR_YEAR.C_YEAR_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_YEAR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_YEAR.CREATEDBY` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_YEAR.HR_PAYROLL_ID` |  |  |
| `HR_YEAR_ID` | `ADEMPIERE__HR_YEAR.HR_YEAR_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_YEAR.ISACTIVE` |  |  |
| `NETDAYS` | `ADEMPIERE__HR_YEAR.NETDAYS` |  |  |
| `PROCESSED` | `ADEMPIERE__HR_YEAR.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__HR_YEAR.PROCESSING` |  |  |
| `QTY` | `ADEMPIERE__HR_YEAR.QTY` |  |  |
| `STARTDATE` | `ADEMPIERE__HR_YEAR.STARTDATE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_YEAR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_YEAR.UPDATEDBY` |  |  |
| `HR_YEAR_UU` | `ADEMPIERE__HR_YEAR.HR_YEAR_UU` |  |  |
