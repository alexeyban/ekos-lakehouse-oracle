---
title: "ADEMPIERE.HR_CONCEPT_CATEGORY"
order: 670
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6a4d7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_CONCEPT_CATEGORY

<!-- ekos:manual id="source-adempiere.hr_concept_category" -->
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
| 6 | `HR_CONCEPT_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 7 | `HR_CONCEPT_CATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISDEFAULT` | `CHAR(1)` | null |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HR_CONCEPT_CATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | HR_CONCEPT_ACCT → C_VALIDCOMBINATION_ID | HRCONCEPT_HRCONCEPTCATEGORY |
| ← referenced by | [ADEMPIERE.HR_CONCEPT](../../source/tables/adempiere.hr_concept.md) | HR_CONCEPT_CATEGORY_ID → HR_CONCEPT_CATEGORY_ID | HRCONCEPTCATEGORY_HRCONCEPT |
| ← referenced by | [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md) | HR_CONCEPT_CATEGORY_ID → HR_CONCEPT_CATEGORY_ID | HRCONCEPTCATEGORY_HRMOVEMENT |

```mermaid
erDiagram
  ADEMPIERE_HR_CONCEPT_CATEGORY {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_CONCEPT_ACCT FK
    NUMBER HR_CONCEPT_CATEGORY_ID PK
    CHAR ISACTIVE
    CHAR ISDEFAULT
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 HR_CONCEPT_CATEGORY_UU
  }
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
  }
  ADEMPIERE_HR_CONCEPT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_CONCEPT_ID PK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER AD_REFERENCE_ID FK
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
  ADEMPIERE_HR_CONCEPT_CATEGORY }o--o| ADEMPIERE_C_VALIDCOMBINATION : "HR_CONCEPT_ACCT"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_CONCEPT_CATEGORY : "HR_CONCEPT_CATEGORY_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_CONCEPT_CATEGORY : "HR_CONCEPT_CATEGORY_ID"
  ADEMPIERE_HR_MOVEMENT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_CONCEPT_CATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_CONCEPT_CATEGORY](../../target/silver/tables/adempiere__hr_concept_category.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_CONCEPT_CATEGORY.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_CONCEPT_CATEGORY.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_CONCEPT_CATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_CONCEPT_CATEGORY.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_CONCEPT_CATEGORY.DESCRIPTION` |  |  |
| `HR_CONCEPT_ACCT` | `ADEMPIERE__HR_CONCEPT_CATEGORY.HR_CONCEPT_ACCT` |  |  |
| `HR_CONCEPT_CATEGORY_ID` | `ADEMPIERE__HR_CONCEPT_CATEGORY.HR_CONCEPT_CATEGORY_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_CONCEPT_CATEGORY.ISACTIVE` |  |  |
| `ISDEFAULT` | `ADEMPIERE__HR_CONCEPT_CATEGORY.ISDEFAULT` |  |  |
| `UPDATED` | `ADEMPIERE__HR_CONCEPT_CATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_CONCEPT_CATEGORY.UPDATEDBY` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_CONCEPT_CATEGORY.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__HR_CONCEPT_CATEGORY.VALUE` |  |  |
| `HR_CONCEPT_CATEGORY_UU` | `ADEMPIERE__HR_CONCEPT_CATEGORY.HR_CONCEPT_CATEGORY_UU` |  |  |
