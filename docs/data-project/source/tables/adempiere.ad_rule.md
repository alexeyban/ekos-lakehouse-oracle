---
title: "ADEMPIERE.AD_RULE"
order: 245
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.371080
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_RULE

<!-- ekos:manual id="source-adempiere.ad_rule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_RULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `ACCESSLEVEL` | `CHAR(1)` | null |  |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | null | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 9 | `EVENTTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 10 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `RULETYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `SCRIPT` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 18 | `AD_RULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADRULE |
| ← referenced by | [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR](../../source/tables/adempiere.ad_table_scriptvalidator.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_ADTABLESCRIPTVALIDATOR |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_CTAX |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_HRMOVEMENT |
| ← referenced by | [ADEMPIERE.HR_PAYROLLCONCEPT](../../source/tables/adempiere.hr_payrollconcept.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_HRPAYROLLCONCEPT |

```mermaid
erDiagram
  ADEMPIERE_AD_RULE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_RULE_ID PK
    CHAR ACCESSLEVEL
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    CHAR EVENTTYPE
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    CHAR RULETYPE
    VARCHAR2 SCRIPT
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 AD_RULE_UU
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_TABLE_SCRIPTVALIDATOR {
    NUMBER AD_RULE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_TABLE_SCRIPTVALIDATOR_ID PK
  }
  ADEMPIERE_C_TAX {
    NUMBER C_TAX_ID PK
    NUMBER PARENT_TAX_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER AD_RULE_ID FK
    NUMBER C_TAXPROVIDER_ID FK
    NUMBER C_COUNTRYGROUPFROM_ID FK
    NUMBER C_COUNTRYGROUPTO_ID FK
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
  ADEMPIERE_AD_RULE }o--o| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE_SCRIPTVALIDATOR }o--|| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_HR_PAYROLLCONCEPT }o--o| ADEMPIERE_AD_RULE : "AD_RULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_RULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_RULE](../../target/silver/tables/adempiere__ad_rule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_RULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_RULE.AD_ORG_ID` |  |  |
| `AD_RULE_ID` | `ADEMPIERE__AD_RULE.AD_RULE_ID` |  |  |
| `ACCESSLEVEL` | `ADEMPIERE__AD_RULE.ACCESSLEVEL` |  |  |
| `CREATED` | `ADEMPIERE__AD_RULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_RULE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_RULE.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_RULE.ENTITYTYPE` |  |  |
| `EVENTTYPE` | `ADEMPIERE__AD_RULE.EVENTTYPE` |  |  |
| `HELP` | `ADEMPIERE__AD_RULE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_RULE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_RULE.NAME` |  |  |
| `RULETYPE` | `ADEMPIERE__AD_RULE.RULETYPE` |  |  |
| `SCRIPT` | `ADEMPIERE__AD_RULE.SCRIPT` |  |  |
| `UPDATED` | `ADEMPIERE__AD_RULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_RULE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__AD_RULE.VALUE` |  |  |
| `AD_RULE_UU` | `ADEMPIERE__AD_RULE.AD_RULE_UU` |  |  |
