---
title: "ADEMPIERE.HR_PAYROLLCONCEPT"
order: 681
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1a0d78
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_PAYROLLCONCEPT

<!-- ekos:manual id="source-adempiere.hr_payrollconcept" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_RULE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_RULE.AD_RULE_ID](../../source/tables/adempiere.ad_rule.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `HR_CONCEPT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.HR_CONCEPT.HR_CONCEPT_ID](../../source/tables/adempiere.hr_concept.md) |  |  |  |
| 7 | `HR_PAYROLLCONCEPT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISDISPLAYED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 11 | `ISINCLUDE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `ISPRINTED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `SEQNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `HR_PAYROLLCONCEPT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_RULE](../../source/tables/adempiere.ad_rule.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_HRPAYROLLCONCEPT |
| → references | [ADEMPIERE.HR_CONCEPT](../../source/tables/adempiere.hr_concept.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRPAYROLLCONCEPT |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRPAYROLLCONCEPT |

```mermaid
erDiagram
  ADEMPIERE_HR_PAYROLLCONCEPT {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    NUMBER AD_RULE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_PAYROLLCONCEPT_ID PK
    NUMBER HR_PAYROLL_ID FK
    CHAR ISACTIVE
    CHAR ISDISPLAYED
    CHAR ISINCLUDE
    CHAR ISPRINTED
    NUMBER SEQNO
    DATE UPDATED
    NUMBER AD_CLIENT_ID
    NUMBER UPDATEDBY
    VARCHAR2 HR_PAYROLLCONCEPT_UU
  }
  ADEMPIERE_AD_RULE {
    NUMBER AD_RULE_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_HR_CONCEPT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_CONCEPT_ID PK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER AD_REFERENCE_ID FK
  }
  ADEMPIERE_HR_PAYROLL {
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER HR_CONTRACT_ID FK
    NUMBER HR_PAYROLL_ID PK
  }
  ADEMPIERE_HR_PAYROLLCONCEPT }o--o| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--|| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_PAYROLLCONCEPT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_PAYROLLCONCEPT](../../target/silver/tables/adempiere__hr_payrollconcept.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_PAYROLLCONCEPT.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_PAYROLLCONCEPT.AD_ORG_ID` |  |  |
| `AD_RULE_ID` | `ADEMPIERE__HR_PAYROLLCONCEPT.AD_RULE_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_PAYROLLCONCEPT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_PAYROLLCONCEPT.CREATEDBY` |  |  |
| `HR_CONCEPT_ID` | `ADEMPIERE__HR_PAYROLLCONCEPT.HR_CONCEPT_ID` |  |  |
| `HR_PAYROLLCONCEPT_ID` | `ADEMPIERE__HR_PAYROLLCONCEPT.HR_PAYROLLCONCEPT_ID` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_PAYROLLCONCEPT.HR_PAYROLL_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_PAYROLLCONCEPT.ISACTIVE` |  |  |
| `ISDISPLAYED` | `ADEMPIERE__HR_PAYROLLCONCEPT.ISDISPLAYED` |  |  |
| `ISINCLUDE` | `ADEMPIERE__HR_PAYROLLCONCEPT.ISINCLUDE` |  |  |
| `ISPRINTED` | `ADEMPIERE__HR_PAYROLLCONCEPT.ISPRINTED` |  |  |
| `SEQNO` | `ADEMPIERE__HR_PAYROLLCONCEPT.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__HR_PAYROLLCONCEPT.UPDATED` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_PAYROLLCONCEPT.AD_CLIENT_ID` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_PAYROLLCONCEPT.UPDATEDBY` |  |  |
| `HR_PAYROLLCONCEPT_UU` | `ADEMPIERE__HR_PAYROLLCONCEPT.HR_PAYROLLCONCEPT_UU` |  |  |
