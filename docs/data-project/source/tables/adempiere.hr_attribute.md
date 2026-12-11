---
title: "ADEMPIERE.HR_ATTRIBUTE"
order: 667
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7573a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_ATTRIBUTE

<!-- ekos:manual id="source-adempiere.hr_attribute" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_RULE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_RULE.AD_RULE_ID](../../source/tables/adempiere.ad_rule.md) |  |  |  |
| 4 | `AMOUNT` | `NUMBER` | null |  |  |  |  |  |  |
| 5 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 6 | `COLUMNTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 10 | `HR_ATTRIBUTE_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `HR_ATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 12 | `HR_CONCEPT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_CONCEPT.HR_CONCEPT_ID](../../source/tables/adempiere.hr_concept.md) |  |  |  |
| 13 | `HR_DEPARTMENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_DEPARTMENT.HR_DEPARTMENT_ID](../../source/tables/adempiere.hr_department.md) |  |  |  |
| 14 | `HR_EMPLOYEE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.HR_EMPLOYEE.HR_EMPLOYEE_ID](../../source/tables/adempiere.hr_employee.md) |  |  |  |
| 15 | `HR_JOB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_JOB.HR_JOB_ID](../../source/tables/adempiere.hr_job.md) |  |  |  |
| 16 | `HR_PAYROLL_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_PAYROLL.HR_PAYROLL_ID](../../source/tables/adempiere.hr_payroll.md) |  |  |  |
| 17 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 18 | `ISPRINTED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `MAXVALUE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 20 | `MINVALUE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 21 | `QTY` | `NUMBER` | null |  |  |  |  |  |  |
| 22 | `SERVICEDATE` | `DATE` | null |  |  |  |  |  |  |
| 23 | `TEXTMSG` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 24 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 25 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 26 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 27 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 28 | `HR_ATTRIBUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_RULE](../../source/tables/adempiere.ad_rule.md) | AD_RULE_ID → AD_RULE_ID | ADRULE_HRATTRIBUTE |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HRATTRIBUTE |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | HR_ATTRIBUTE_ACCT → C_VALIDCOMBINATION_ID | HRATTRIBUTE_HRATTRIBUTE |
| → references | [ADEMPIERE.HR_CONCEPT](../../source/tables/adempiere.hr_concept.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRATTRIBUTE |
| → references | [ADEMPIERE.HR_DEPARTMENT](../../source/tables/adempiere.hr_department.md) | HR_DEPARTMENT_ID → HR_DEPARTMENT_ID | HRDEPARTMENT_HRATTRIBUTE |
| → references | [ADEMPIERE.HR_EMPLOYEE](../../source/tables/adempiere.hr_employee.md) | HR_EMPLOYEE_ID → HR_EMPLOYEE_ID | HREMPLOYEE_HRATTRIBUTE |
| → references | [ADEMPIERE.HR_JOB](../../source/tables/adempiere.hr_job.md) | HR_JOB_ID → HR_JOB_ID | HRJOB_HRATTRIBUTE |
| → references | [ADEMPIERE.HR_PAYROLL](../../source/tables/adempiere.hr_payroll.md) | HR_PAYROLL_ID → HR_PAYROLL_ID | HRPAYROLL_HRATTRIBUTE |

```mermaid
erDiagram
  ADEMPIERE_HR_ATTRIBUTE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_RULE_ID FK
    NUMBER AMOUNT
    NUMBER C_BPARTNER_ID FK
    CHAR COLUMNTYPE
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_ATTRIBUTE_ACCT FK
    NUMBER HR_ATTRIBUTE_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    CHAR ISACTIVE
    CHAR ISPRINTED
    NUMBER MAXVALUE
    NUMBER MINVALUE
    NUMBER QTY
    DATE SERVICEDATE
    VARCHAR2 TEXTMSG
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    DATE VALIDTO
    VARCHAR2 HR_ATTRIBUTE_UU
  }
  ADEMPIERE_AD_RULE {
    NUMBER AD_RULE_ID PK
    VARCHAR2 ENTITYTYPE FK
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
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_AD_RULE : "AD_RULE_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "HR_ATTRIBUTE_ACCT"
  ADEMPIERE_HR_ATTRIBUTE }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_CONCEPT }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_HR_JOB : "HR_JOB_ID"
  ADEMPIERE_HR_EMPLOYEE }o--o| ADEMPIERE_HR_PAYROLL : "HR_PAYROLL_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_DEPARTMENT : "HR_DEPARTMENT_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_JOB : "NEXT_JOB_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_ATTRIBUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_ATTRIBUTE](../../target/silver/tables/adempiere__hr_attribute.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__HR_ATTRIBUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_ATTRIBUTE.AD_ORG_ID` |  |  |
| `AD_RULE_ID` | `ADEMPIERE__HR_ATTRIBUTE.AD_RULE_ID` |  |  |
| `AMOUNT` | `ADEMPIERE__HR_ATTRIBUTE.AMOUNT` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__HR_ATTRIBUTE.C_BPARTNER_ID` |  |  |
| `COLUMNTYPE` | `ADEMPIERE__HR_ATTRIBUTE.COLUMNTYPE` |  |  |
| `CREATED` | `ADEMPIERE__HR_ATTRIBUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_ATTRIBUTE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_ATTRIBUTE.DESCRIPTION` |  |  |
| `HR_ATTRIBUTE_ACCT` | `ADEMPIERE__HR_ATTRIBUTE.HR_ATTRIBUTE_ACCT` |  |  |
| `HR_ATTRIBUTE_ID` | `ADEMPIERE__HR_ATTRIBUTE.HR_ATTRIBUTE_ID` |  |  |
| `HR_CONCEPT_ID` | `ADEMPIERE__HR_ATTRIBUTE.HR_CONCEPT_ID` |  |  |
| `HR_DEPARTMENT_ID` | `ADEMPIERE__HR_ATTRIBUTE.HR_DEPARTMENT_ID` |  |  |
| `HR_EMPLOYEE_ID` | `ADEMPIERE__HR_ATTRIBUTE.HR_EMPLOYEE_ID` |  |  |
| `HR_JOB_ID` | `ADEMPIERE__HR_ATTRIBUTE.HR_JOB_ID` |  |  |
| `HR_PAYROLL_ID` | `ADEMPIERE__HR_ATTRIBUTE.HR_PAYROLL_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_ATTRIBUTE.ISACTIVE` |  |  |
| `ISPRINTED` | `ADEMPIERE__HR_ATTRIBUTE.ISPRINTED` |  |  |
| `MAXVALUE` | `ADEMPIERE__HR_ATTRIBUTE.MAXVALUE` |  |  |
| `MINVALUE` | `ADEMPIERE__HR_ATTRIBUTE.MINVALUE` |  |  |
| `QTY` | `ADEMPIERE__HR_ATTRIBUTE.QTY` |  |  |
| `SERVICEDATE` | `ADEMPIERE__HR_ATTRIBUTE.SERVICEDATE` |  |  |
| `TEXTMSG` | `ADEMPIERE__HR_ATTRIBUTE.TEXTMSG` |  |  |
| `UPDATED` | `ADEMPIERE__HR_ATTRIBUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_ATTRIBUTE.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__HR_ATTRIBUTE.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__HR_ATTRIBUTE.VALIDTO` |  |  |
| `HR_ATTRIBUTE_UU` | `ADEMPIERE__HR_ATTRIBUTE.HR_ATTRIBUTE_UU` |  |  |
