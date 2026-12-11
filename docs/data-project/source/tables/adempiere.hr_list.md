---
title: "ADEMPIERE.HR_LIST"
order: 675
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.10628f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_LIST

<!-- ekos:manual id="source-adempiere.hr_list" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 6 | `HR_DEPARTMENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_DEPARTMENT.HR_DEPARTMENT_ID](../../source/tables/adempiere.hr_department.md) |  |  |  |
| 7 | `HR_EMPLOYEE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_EMPLOYEE.HR_EMPLOYEE_ID](../../source/tables/adempiere.hr_employee.md) |  |  |  |
| 8 | `HR_LISTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_LISTTYPE.HR_LISTTYPE_ID](../../source/tables/adempiere.hr_listtype.md) |  |  |  |
| 9 | `HR_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISEMPLOYEE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 16 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 18 | `HR_LIST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.HR_DEPARTMENT](../../source/tables/adempiere.hr_department.md) | HR_DEPARTMENT_ID → HR_DEPARTMENT_ID | HRDEPARTMENT_HRLIST |
| → references | [ADEMPIERE.HR_EMPLOYEE](../../source/tables/adempiere.hr_employee.md) | HR_EMPLOYEE_ID → HR_EMPLOYEE_ID | HREMPLOYEE_HRLIST |
| → references | [ADEMPIERE.HR_LISTTYPE](../../source/tables/adempiere.hr_listtype.md) | HR_LISTTYPE_ID → HR_LISTTYPE_ID | HRLISTTYPE_HRLIST |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRLIST |
| ← referenced by | [ADEMPIERE.HR_LISTVERSION](../../source/tables/adempiere.hr_listversion.md) | HR_LISTBASE_ID → HR_LIST_ID | HRLISTBASE_HRLISTVERSION |
| ← referenced by | [ADEMPIERE.HR_LISTVERSION](../../source/tables/adempiere.hr_listversion.md) | HR_LIST_ID → HR_LIST_ID | HRLIST_HRLISTVERSION |

```mermaid
erDiagram
  ADEMPIERE_HR_LIST {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_LISTTYPE_ID FK
    NUMBER HR_LIST_ID PK
    NUMBER HR_PAYROLL_ID FK
    CHAR ISACTIVE
    CHAR ISEMPLOYEE
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 HR_LIST_UU
  }
  ADEMPIERE_HR_DEPARTMENT {
    NUMBER HR_DEPARTMENT_ID PK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_HR_EMPLOYEE {
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID PK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_LISTTYPE {
    NUMBER HR_LISTTYPE_ID PK
  }
  ADEMPIERE_HR_PAYROLL {
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER HR_CONTRACT_ID FK
    NUMBER HR_PAYROLL_ID PK
  }
  ADEMPIERE_HR_LISTVERSION {
    NUMBER HR_LISTBASE_ID FK
    NUMBER HR_LISTVERSION_ID PK
    NUMBER HR_LIST_ID FK
  }
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_LISTTYPE : "HR_LISTTYPE_ID"
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_EMPLOYEE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_LISTVERSION }o--o| ADEMPIERE_HR_LIST : "HR_LISTBASE_ID"
  ADEMPIERE_HR_LISTVERSION }o--|| ADEMPIERE_HR_LIST : "HR_LIST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_LIST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_LIST](../../target/silver/tables/adempiere__hr_list.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_LIST.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_LIST.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_LIST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_LIST.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_LIST.DESCRIPTION` |  |  |
| `HR_DEPARTMENT_ID` | `ADEMPIERE__HR_LIST.HR_DEPARTMENT_ID` |  |  |
| `HR_EMPLOYEE_ID` | `ADEMPIERE__HR_LIST.HR_EMPLOYEE_ID` |  |  |
| `HR_LISTTYPE_ID` | `ADEMPIERE__HR_LIST.HR_LISTTYPE_ID` |  |  |
| `HR_LIST_ID` | `ADEMPIERE__HR_LIST.HR_LIST_ID` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_LIST.HR_PAYROLL_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_LIST.ISACTIVE` |  |  |
| `ISEMPLOYEE` | `ADEMPIERE__HR_LIST.ISEMPLOYEE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_LIST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_LIST.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__HR_LIST.VALIDFROM` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_LIST.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__HR_LIST.VALUE` |  |  |
| `HR_LIST_UU` | `ADEMPIERE__HR_LIST.HR_LIST_UU` |  |  |
