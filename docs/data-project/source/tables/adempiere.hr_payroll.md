---
title: "ADEMPIERE.HR_PAYROLL"
order: 680
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f65cea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_PAYROLL

<!-- ekos:manual id="source-adempiere.hr_payroll" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 3 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 4 | `C_CHARGE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CHARGE.C_CHARGE_ID](../../source/tables/adempiere.c_charge.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 8 | `HR_CONTRACT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_CONTRACT.HR_CONTRACT_ID](../../source/tables/adempiere.hr_contract.md) |  |  |  |
| 9 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PAYMENTRULE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `PROCESSED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 17 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `HR_PAYROLL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_HRPAYROLL |
| → references | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_CHARGE_ID → C_CHARGE_ID | CCHARGE_HRPAYROLL |
| → references | [ADEMPIERE.HR_CONTRACT](../../source/tables/adempiere.hr_contract.md) | HR_CONTRACT_ID → HR_CONTRACT_ID | HRCONTRACT_HRPAYROLL |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_CONCEPT](../../source/tables/adempiere.hr_concept.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRCONCEPT |
| ← referenced by | [ADEMPIERE.HR_EMPLOYEE](../../source/tables/adempiere.hr_employee.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HREMPLOYEE |
| ← referenced by | [ADEMPIERE.HR_LIST](../../source/tables/adempiere.hr_list.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRLIST |
| ← referenced by | [ADEMPIERE.HR_PAYROLLCONCEPT](../../source/tables/adempiere.hr_payrollconcept.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRPAYROLLCONCEPT |
| ← referenced by | [ADEMPIERE.HR_PERIOD](../../source/tables/adempiere.hr_period.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRPERIOD |
| ← referenced by | [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRPROCESS |
| ← referenced by | [ADEMPIERE.HR_YEAR](../../source/tables/adempiere.hr_year.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRYEAR |

```mermaid
erDiagram
  ADEMPIERE_HR_PAYROLL {
    VARCHAR2 NAME
    VARCHAR2 VALUE
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_CHARGE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_CONTRACT_ID FK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    CHAR PAYMENTRULE
    CHAR PROCESSED
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER HR_PAYROLL_ID PK
    NUMBER AD_ORG_ID
    VARCHAR2 HR_PAYROLL_UU
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_HR_CONTRACT {
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER HR_CONTRACT_ID PK
  }
  ADEMPIERE_HR_ATTRIBUTE {
    NUMBER AD_RULE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_ATTRIBUTE_ACCT FK
    NUMBER HR_ATTRIBUTE_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_CONCEPT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_CONCEPT_ID PK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER AD_REFERENCE_ID FK
  }
  ADEMPIERE_HR_EMPLOYEE {
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID PK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_LIST {
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_LISTTYPE_ID FK
    NUMBER HR_LIST_ID PK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_PAYROLLCONCEPT {
    NUMBER AD_RULE_ID FK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_PAYROLLCONCEPT_ID PK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_PERIOD {
    NUMBER C_PERIOD_ID FK
    NUMBER C_YEAR_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID PK
    NUMBER HR_YEAR_ID FK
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
  ADEMPIERE_HR_YEAR {
    NUMBER C_YEAR_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_YEAR_ID PK
  }
  ADEMPIERE_HR_PAYROLL }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_HR_PAYROLL }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_HR_PAYROLL }o--|| ADEMPIERE_HR_CONTRACT : "HR_CONTRACT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_EMPLOYEE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PERIOD }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PERIOD }o--o| ADEMPIERE_HR_YEAR : "HR_YEAR_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_PROCESS }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PERIOD : "HR_PERIOD_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PROCESS : "REVERSAL_ID"
  ADEMPIERE_HR_YEAR }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_PAYROLL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_PAYROLL](../../target/silver/tables/adempiere__hr_payroll.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_PAYROLL.NAME` |  |  |
| `VALUE` | `ADEMPIERE__HR_PAYROLL.VALUE` |  |  |
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__HR_PAYROLL.AD_PRINTFORMAT_ID` |  |  |
| `C_CHARGE_ID` | `ADEMPIERE__HR_PAYROLL.C_CHARGE_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_PAYROLL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_PAYROLL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_PAYROLL.DESCRIPTION` |  |  |
| `HR_CONTRACT_ID` | `ADEMPIERE__HR_PAYROLL.HR_CONTRACT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_PAYROLL.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_PAYROLL.ISACTIVE` |  |  |
| `PAYMENTRULE` | `ADEMPIERE__HR_PAYROLL.PAYMENTRULE` |  |  |
| `PROCESSED` | `ADEMPIERE__HR_PAYROLL.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__HR_PAYROLL.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__HR_PAYROLL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_PAYROLL.UPDATEDBY` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_PAYROLL.HR_PAYROLL_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_PAYROLL.AD_ORG_ID` |  |  |
| `HR_PAYROLL_UU` | `ADEMPIERE__HR_PAYROLL.HR_PAYROLL_UU` |  |  |
