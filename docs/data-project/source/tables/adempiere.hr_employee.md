---
title: "ADEMPIERE.HR_EMPLOYEE"
order: 673
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bcf737
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_EMPLOYEE

<!-- ekos:manual id="source-adempiere.hr_employee" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CODE` | `VARCHAR2(1 CHAR)` | null |  |  |  |  |  |  |
| 2 | `NAME` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 3 | `C_ACTIVITY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ACTIVITY.C_ACTIVITY_ID](../../source/tables/adempiere.c_activity.md) |  |  |  |
| 4 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ENDDATE` | `DATE` | null |  |  |  |  |  |  |
| 8 | `HR_DEPARTMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_DEPARTMENT.HR_DEPARTMENT_ID](../../source/tables/adempiere.hr_department.md) |  |  |  |
| 9 | `HR_EMPLOYEE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `HR_JOB_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_JOB.HR_JOB_ID](../../source/tables/adempiere.hr_job.md) |  |  |  |
| 11 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `NAME2` | `VARCHAR2(30 CHAR)` | null |  |  |  |  |  |  |
| 14 | `NATIONALCODE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `SSCODE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 16 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 17 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 18 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 19 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 20 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 21 | `IMAGEURL` | `VARCHAR2(120 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `HR_EMPLOYEE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACTIVITY](../../source/tables/adempiere.c_activity.md) | C_ACTIVITY_ID → C_ACTIVITY_ID | CACTIVITY_HREMPLOYEE |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HREMPLOYEE |
| → references | [ADEMPIERE.HR_DEPARTMENT](../../source/tables/adempiere.hr_department.md) | HR_DEPARTMENT_ID → HR_DEPARTMENT_ID | HRDEPARTMENT_HREMPLOYEE |
| → references | [ADEMPIERE.HR_JOB](../../source/tables/adempiere.hr_job.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HREMPLOYEE |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HREMPLOYEE |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | HR_EMPLOYEE_ID → HR_EMPLOYEE_ID | HREMPLOYEE_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_LIST](../../source/tables/adempiere.hr_list.md) | HR_EMPLOYEE_ID → HR_EMPLOYEE_ID | HREMPLOYEE_HRLIST |
| ← referenced by | [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md) | HR_EMPLOYEE_ID → HR_EMPLOYEE_ID | HREMPLOYEE_HRPROCESS |

```mermaid
erDiagram
  ADEMPIERE_HR_EMPLOYEE {
    VARCHAR2 CODE
    VARCHAR2 NAME
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    DATE ENDDATE
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID PK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    CHAR ISACTIVE
    VARCHAR2 NAME2
    VARCHAR2 NATIONALCODE
    VARCHAR2 SSCODE
    DATE STARTDATE
    DATE UPDATED
    NUMBER AD_CLIENT_ID
    NUMBER UPDATEDBY
    NUMBER AD_ORG_ID
    VARCHAR2 IMAGEURL
    VARCHAR2 HR_EMPLOYEE_UU
  }
  ADEMPIERE_C_ACTIVITY {
    NUMBER C_ACTIVITY_ID PK
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_HR_DEPARTMENT {
    NUMBER HR_DEPARTMENT_ID PK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_HR_JOB {
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID PK
    NUMBER NEXT_JOB_ID FK
    NUMBER SUPERVISOR_ID FK
  }
  ADEMPIERE_HR_PAYROLL {
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER HR_CONTRACT_ID FK
    NUMBER HR_PAYROLL_ID PK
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
  ADEMPIERE_HR_LIST {
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_LISTTYPE_ID FK
    NUMBER HR_LIST_ID PK
    NUMBER HR_PAYROLL_ID FK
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
  ADEMPIERE_HR_EMPLOYEE }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_EMPLOYEE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_HR_DEPARTMENT }o--o| ADEMPIERE_C_ACTIVITY : "C_ACTIVITY_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_JOB : "NEXT_JOB_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_PROCESS }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PROCESS : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_EMPLOYEE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_EMPLOYEE](../../target/silver/tables/adempiere__hr_employee.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CODE` | `ADEMPIERE__HR_EMPLOYEE.CODE` |  |  |
| `NAME` | `ADEMPIERE__HR_EMPLOYEE.NAME` |  |  |
| `C_ACTIVITY_ID` | `ADEMPIERE__HR_EMPLOYEE.C_ACTIVITY_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__HR_EMPLOYEE.C_BPARTNER_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_EMPLOYEE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_EMPLOYEE.CREATEDBY` |  |  |
| `ENDDATE` | `ADEMPIERE__HR_EMPLOYEE.ENDDATE` |  |  |
| `HR_DEPARTMENT_ID` | `ADEMPIERE__HR_EMPLOYEE.HR_DEPARTMENT_ID` |  |  |
| `HR_EMPLOYEE_ID` | `ADEMPIERE__HR_EMPLOYEE.HR_EMPLOYEE_ID` |  |  |
| `HR_JOB_ID` | `ADEMPIERE__HR_EMPLOYEE.HR_JOB_ID` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_EMPLOYEE.HR_PAYROLL_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_EMPLOYEE.ISACTIVE` |  |  |
| `NAME2` | `ADEMPIERE__HR_EMPLOYEE.NAME2` |  |  |
| `NATIONALCODE` | `ADEMPIERE__HR_EMPLOYEE.NATIONALCODE` |  |  |
| `SSCODE` | `ADEMPIERE__HR_EMPLOYEE.SSCODE` |  |  |
| `STARTDATE` | `ADEMPIERE__HR_EMPLOYEE.STARTDATE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_EMPLOYEE.UPDATED` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_EMPLOYEE.AD_CLIENT_ID` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_EMPLOYEE.UPDATEDBY` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_EMPLOYEE.AD_ORG_ID` |  |  |
| `IMAGEURL` | `ADEMPIERE__HR_EMPLOYEE.IMAGEURL` |  |  |
| `HR_EMPLOYEE_UU` | `ADEMPIERE__HR_EMPLOYEE.HR_EMPLOYEE_UU` |  |  |
