---
title: "ADEMPIERE.HR_PERIOD"
order: 682
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.054ef3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_PERIOD

<!-- ekos:manual id="source-adempiere.hr_period" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_PERIOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 4 | `C_YEAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_YEAR.C_YEAR_ID](../../source/tables/adempiere.c_year.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DATEACCT` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 9 | `ENDDATE` | `DATE` | null |  |  |  |  |  |  |
| 10 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 11 | `HR_PERIOD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 12 | `HR_YEAR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_YEAR.HR_YEAR_ID](../../source/tables/adempiere.hr_year.md) |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `PERIODACTION` | `VARCHAR2(1 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PERIODNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `PERIODSTATUS` | `VARCHAR2(1 CHAR)` | null |  |  |  |  |  |  |
| 17 | `PROCESSED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `PROCESSING` | `VARCHAR2(1 CHAR)` | null |  |  |  |  |  |  |
| 19 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 20 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 22 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 23 | `HR_PERIOD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | CPERIOD_HRPERIOD |
| → references | [ADEMPIERE.C_YEAR](../../source/tables/adempiere.c_year.md) | C_YEAR_ID → C_YEAR_ID | CYEAR_HRPERIOD |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRPERIOD |
| → references | [ADEMPIERE.HR_YEAR](../../source/tables/adempiere.hr_year.md) | HR_YEAR_ID → HR_YEAR_ID | HRYEAR_HRPERIOD |
| ← referenced by | [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md) | HR_PERIOD_ID → HR_PERIOD_ID | HRPERIOD_HRPROCESS |

```mermaid
erDiagram
  ADEMPIERE_HR_PERIOD {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    NUMBER C_PERIOD_ID FK
    NUMBER C_YEAR_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    DATE DATEACCT
    VARCHAR2 DESCRIPTION
    DATE ENDDATE
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID PK
    NUMBER HR_YEAR_ID FK
    CHAR ISACTIVE
    VARCHAR2 PERIODACTION
    NUMBER PERIODNO
    VARCHAR2 PERIODSTATUS
    CHAR PROCESSED
    VARCHAR2 PROCESSING
    DATE STARTDATE
    DATE UPDATED
    NUMBER AD_CLIENT_ID
    NUMBER UPDATEDBY
    VARCHAR2 HR_PERIOD_UU
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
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
  ADEMPIERE_HR_YEAR {
    NUMBER C_YEAR_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_YEAR_ID PK
  }
  ADEMPIERE_HR_PROCESS {
    NUMBER HR_JOB_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER HR_PROCESS_ID PK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PERIOD }o--o| ADEMPIERE_HR_YEAR : "HR_YEAR_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_YEAR }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_HR_YEAR }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PROCESS }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PERIOD : "HR_PERIOD_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PROCESS : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_PERIOD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_PERIOD](../../target/silver/tables/adempiere__hr_period.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_PERIOD.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_PERIOD.AD_ORG_ID` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__HR_PERIOD.C_PERIOD_ID` |  |  |
| `C_YEAR_ID` | `ADEMPIERE__HR_PERIOD.C_YEAR_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_PERIOD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_PERIOD.CREATEDBY` |  |  |
| `DATEACCT` | `ADEMPIERE__HR_PERIOD.DATEACCT` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_PERIOD.DESCRIPTION` |  |  |
| `ENDDATE` | `ADEMPIERE__HR_PERIOD.ENDDATE` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_PERIOD.HR_PAYROLL_ID` |  |  |
| `HR_PERIOD_ID` | `ADEMPIERE__HR_PERIOD.HR_PERIOD_ID` |  |  |
| `HR_YEAR_ID` | `ADEMPIERE__HR_PERIOD.HR_YEAR_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_PERIOD.ISACTIVE` |  |  |
| `PERIODACTION` | `ADEMPIERE__HR_PERIOD.PERIODACTION` |  |  |
| `PERIODNO` | `ADEMPIERE__HR_PERIOD.PERIODNO` |  |  |
| `PERIODSTATUS` | `ADEMPIERE__HR_PERIOD.PERIODSTATUS` |  |  |
| `PROCESSED` | `ADEMPIERE__HR_PERIOD.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__HR_PERIOD.PROCESSING` |  |  |
| `STARTDATE` | `ADEMPIERE__HR_PERIOD.STARTDATE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_PERIOD.UPDATED` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_PERIOD.AD_CLIENT_ID` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_PERIOD.UPDATEDBY` |  |  |
| `HR_PERIOD_UU` | `ADEMPIERE__HR_PERIOD.HR_PERIOD_UU` |  |  |
