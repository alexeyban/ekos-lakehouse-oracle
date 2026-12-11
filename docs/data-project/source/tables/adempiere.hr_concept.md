---
title: "ADEMPIERE.HR_CONCEPT"
order: 668
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.74ea70
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_CONCEPT

<!-- ekos:manual id="source-adempiere.hr_concept" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ACCOUNTSIGN` | `CHAR(1)` | null |  |  |  |  |  |  |
| 2 | `ISREADWRITE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 3 | `ISRECEIPT` | `CHAR(1)` | null |  |  |  |  |  |  |
| 4 | `ISPAID` | `CHAR(1)` | null |  |  |  |  |  |  |
| 5 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 6 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 7 | `HR_CONCEPT_CATEGORY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.HR_CONCEPT_CATEGORY.HR_CONCEPT_CATEGORY_ID](../../source/tables/adempiere.hr_concept_category.md) |  |  |  |
| 8 | `HR_CONCEPT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `HR_DEPARTMENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_DEPARTMENT.HR_DEPARTMENT_ID](../../source/tables/adempiere.hr_department.md) |  |  |  |
| 10 | `HR_JOB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_JOB.HR_JOB_ID](../../source/tables/adempiere.hr_job.md) |  |  |  |
| 11 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `ISEMPLOYEE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `ISPRINTED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `ISREGISTERED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `TYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 18 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 19 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 20 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 21 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 22 | `ISDEFAULT` | `CHAR(1)` | null |  |  |  |  |  |  |
| 23 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 24 | `COLUMNTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 25 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 26 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 27 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 28 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 29 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 30 | `HR_CONCEPT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_HRCONCEPT |
| → references | [ADEMPIERE.HR_CONCEPT_CATEGORY](../../source/tables/adempiere.hr_concept_category.md) | HR_CONCEPT_CATEGORY_ID → HR_CONCEPT_CATEGORY_ID | HRCONCEPTCATEGORY_HRCONCEPT |
| → references | [ADEMPIERE.HR_DEPARTMENT](../../source/tables/adempiere.hr_department.md) | HR_DEPARTMENT_ID → HR_DEPARTMENT_ID | HRDEPARTMENT_HRCONCEPT |
| → references | [ADEMPIERE.HR_JOB](../../source/tables/adempiere.hr_job.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HRCONCEPT |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRCONCEPT |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_CONCEPT_ACCT](../../source/tables/adempiere.hr_concept_acct.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRCONCEPTACCT |
| ← referenced by | [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRMOVEMENT |
| ← referenced by | [ADEMPIERE.HR_PAYROLLCONCEPT](../../source/tables/adempiere.hr_payrollconcept.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRPAYROLLCONCEPT |

```mermaid
erDiagram
  ADEMPIERE_HR_CONCEPT {
    CHAR ACCOUNTSIGN
    CHAR ISREADWRITE
    CHAR ISRECEIPT
    CHAR ISPAID
    VARCHAR2 VALUE
    VARCHAR2 NAME
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_CONCEPT_ID PK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    CHAR ISACTIVE
    NUMBER AD_CLIENT_ID
    CHAR ISEMPLOYEE
    CHAR ISPRINTED
    CHAR ISREGISTERED
    CHAR TYPE
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    DATE VALIDTO
    CHAR ISDEFAULT
    NUMBER AD_ORG_ID
    CHAR COLUMNTYPE
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER AD_REFERENCE_ID FK
    NUMBER SEQNO
    VARCHAR2 HR_CONCEPT_UU
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_HR_CONCEPT_CATEGORY {
    NUMBER HR_CONCEPT_ACCT FK
    NUMBER HR_CONCEPT_CATEGORY_ID PK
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
  ADEMPIERE_HR_CONCEPT_ACCT {
    NUMBER C_BP_GROUP_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER HR_CONCEPT_ACCT_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_REVENUE_ACCT FK
    NUMBER HR_EXPENSE_ACCT FK
    NUMBER C_ACCTSCHEMA_ID FK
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
  ADEMPIERE_HR_PAYROLLCONCEPT {
    NUMBER AD_RULE_ID FK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_PAYROLLCONCEPT_ID PK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_CONCEPT_CATEGORY : "HR_CONCEPT_CATEGORY_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_JOB : "NEXT_JOB_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_CONCEPT_CATEGORY : "HR_CONCEPT_CATEGORY_ID"
  ADEMPIERE_HR_MOVEMENT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_CONCEPT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_CONCEPT](../../target/silver/tables/adempiere__hr_concept.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ACCOUNTSIGN` | `ADEMPIERE__HR_CONCEPT.ACCOUNTSIGN` |  |  |
| `ISREADWRITE` | `ADEMPIERE__HR_CONCEPT.ISREADWRITE` |  |  |
| `ISRECEIPT` | `ADEMPIERE__HR_CONCEPT.ISRECEIPT` |  |  |
| `ISPAID` | `ADEMPIERE__HR_CONCEPT.ISPAID` |  |  |
| `VALUE` | `ADEMPIERE__HR_CONCEPT.VALUE` |  |  |
| `NAME` | `ADEMPIERE__HR_CONCEPT.NAME` |  |  |
| `HR_CONCEPT_CATEGORY_ID` | `ADEMPIERE__HR_CONCEPT.HR_CONCEPT_CATEGORY_ID` |  |  |
| `HR_CONCEPT_ID` | `ADEMPIERE__HR_CONCEPT.HR_CONCEPT_ID` |  |  |
| `HR_DEPARTMENT_ID` | `ADEMPIERE__HR_CONCEPT.HR_DEPARTMENT_ID` |  |  |
| `HR_JOB_ID` | `ADEMPIERE__HR_CONCEPT.HR_JOB_ID` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_CONCEPT.HR_PAYROLL_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_CONCEPT.ISACTIVE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_CONCEPT.AD_CLIENT_ID` |  |  |
| `ISEMPLOYEE` | `ADEMPIERE__HR_CONCEPT.ISEMPLOYEE` |  |  |
| `ISPRINTED` | `ADEMPIERE__HR_CONCEPT.ISPRINTED` |  |  |
| `ISREGISTERED` | `ADEMPIERE__HR_CONCEPT.ISREGISTERED` |  |  |
| `TYPE` | `ADEMPIERE__HR_CONCEPT.TYPE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_CONCEPT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_CONCEPT.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__HR_CONCEPT.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__HR_CONCEPT.VALIDTO` |  |  |
| `ISDEFAULT` | `ADEMPIERE__HR_CONCEPT.ISDEFAULT` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_CONCEPT.AD_ORG_ID` |  |  |
| `COLUMNTYPE` | `ADEMPIERE__HR_CONCEPT.COLUMNTYPE` |  |  |
| `CREATED` | `ADEMPIERE__HR_CONCEPT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_CONCEPT.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_CONCEPT.DESCRIPTION` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__HR_CONCEPT.AD_REFERENCE_ID` |  |  |
| `SEQNO` | `ADEMPIERE__HR_CONCEPT.SEQNO` |  |  |
| `HR_CONCEPT_UU` | `ADEMPIERE__HR_CONCEPT.HR_CONCEPT_UU` |  |  |
