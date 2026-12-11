---
title: "ADEMPIERE.HR_JOB"
order: 674
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c76c3e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_JOB

<!-- ekos:manual id="source-adempiere.hr_job" -->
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
| 6 | `HR_DEPARTMENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.HR_DEPARTMENT.HR_DEPARTMENT_ID](../../source/tables/adempiere.hr_department.md) |  |  |  |
| 7 | `HR_JOB_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISPARENT` | `CHAR(1)` | null |  |  |  |  |  |  |
| 10 | `JOBCANT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `NEXT_JOB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_JOB.HR_JOB_ID](../../source/tables/adempiere.hr_job.md) |  |  |  |
| 12 | `SUPERVISOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 17 | `HR_JOB_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.HR_DEPARTMENT](../../source/tables/adempiere.hr_department.md) | HR_DEPARTMENT_ID → HR_DEPARTMENT_ID | HRDEPARTMENT_HRJOB |
| → references | [ADEMPIERE.HR_JOB](../../source/tables/adempiere.hr_job.md) | NEXT_JOB_ID → HR_JOB_ID | NEXTJOB_HRJOB |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | SUPERVISOR_HRJOB |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_CONCEPT](../../source/tables/adempiere.hr_concept.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HRCONCEPT |
| ← referenced by | [ADEMPIERE.HR_EMPLOYEE](../../source/tables/adempiere.hr_employee.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HREMPLOYEE |
| ← referenced by | [ADEMPIERE.HR_JOB](../../source/tables/adempiere.hr_job.md) | NEXT_JOB_ID → HR_JOB_ID | NEXTJOB_HRJOB |
| ← referenced by | [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HRMOVEMENT |
| ← referenced by | [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HRPROCESS |

```mermaid
erDiagram
  ADEMPIERE_HR_JOB {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID PK
    CHAR ISACTIVE
    CHAR ISPARENT
    NUMBER JOBCANT
    NUMBER NEXT_JOB_ID FK
    NUMBER SUPERVISOR_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 HR_JOB_UU
  }
  ADEMPIERE_HR_DEPARTMENT {
    NUMBER HR_DEPARTMENT_ID PK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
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
  ADEMPIERE_HR_MOVEMENT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_PROCESS_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_MOVEMENT_ID PK
    NUMBER AD_RULE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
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
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_JOB : "NEXT_JOB_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_MOVEMENT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_PROCESS : "HR_PROCESS_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PROCESS : "REVERSAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_JOB` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_JOB](../../target/silver/tables/adempiere__hr_job.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_JOB.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_JOB.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_JOB.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_JOB.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_JOB.DESCRIPTION` |  |  |
| `HR_DEPARTMENT_ID` | `ADEMPIERE__HR_JOB.HR_DEPARTMENT_ID` |  |  |
| `HR_JOB_ID` | `ADEMPIERE__HR_JOB.HR_JOB_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_JOB.ISACTIVE` |  |  |
| `ISPARENT` | `ADEMPIERE__HR_JOB.ISPARENT` |  |  |
| `JOBCANT` | `ADEMPIERE__HR_JOB.JOBCANT` |  |  |
| `NEXT_JOB_ID` | `ADEMPIERE__HR_JOB.NEXT_JOB_ID` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__HR_JOB.SUPERVISOR_ID` |  |  |
| `UPDATED` | `ADEMPIERE__HR_JOB.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_JOB.UPDATEDBY` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_JOB.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__HR_JOB.VALUE` |  |  |
| `HR_JOB_UU` | `ADEMPIERE__HR_JOB.HR_JOB_UU` |  |  |
