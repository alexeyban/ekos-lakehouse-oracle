---
title: "ADEMPIERE.HR_CONCEPT_ACCT"
order: 669
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e2f20c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_CONCEPT_ACCT

<!-- ekos:manual id="source-adempiere.hr_concept_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BP_GROUP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BP_GROUP.C_BP_GROUP_ID](../../source/tables/adempiere.c_bp_group.md) |  |  |  |
| 2 | `ISBALANCING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 3 | `USER1_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 4 | `USER2_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `HR_CONCEPT_ACCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 7 | `HR_CONCEPT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_CONCEPT.HR_CONCEPT_ID](../../source/tables/adempiere.hr_concept.md) |  |  |  |
| 8 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `HR_REVENUE_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `HR_EXPENSE_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 14 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 16 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `HR_CONCEPT_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_HRCONCEPTACCT |
| → references | [ADEMPIERE.C_BP_GROUP](../../source/tables/adempiere.c_bp_group.md) | C_BP_GROUP_ID → C_BP_GROUP_ID | CBPGROUP_HRCONCEPTACCT |
| → references | [ADEMPIERE.HR_CONCEPT](../../source/tables/adempiere.hr_concept.md) | HR_CONCEPT_ID → HR_CONCEPT_ID | HRCONCEPT_HRCONCEPTACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | HR_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | HREXPENSE_HRCONCEPTACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | HR_REVENUE_ACCT → C_VALIDCOMBINATION_ID | HRREVENUE_HRCONCEPTACCT |
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | USER1_ID → C_ELEMENTVALUE_ID | USER1_HRCONCEPTACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | USER2_ID → C_VALIDCOMBINATION_ID | USE_HRCONCEPTACCT |

```mermaid
erDiagram
  ADEMPIERE_HR_CONCEPT_ACCT {
    NUMBER C_BP_GROUP_ID FK
    CHAR ISBALANCING
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER CREATEDBY
    NUMBER HR_CONCEPT_ACCT_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER AD_CLIENT_ID
    NUMBER HR_REVENUE_ACCT FK
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER HR_EXPENSE_ACCT FK
    NUMBER AD_ORG_ID
    NUMBER C_ACCTSCHEMA_ID FK
    DATE CREATED
    VARCHAR2 HR_CONCEPT_ACCT_UU
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_C_BP_GROUP {
    NUMBER C_BP_GROUP_ID PK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
  }
  ADEMPIERE_HR_CONCEPT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_CONCEPT_ID PK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER AD_REFERENCE_ID FK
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
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--o| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_HR_CONCEPT : "HR_CONCEPT_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "HR_EXPENSE_ACCT"
  ADEMPIERE_HR_CONCEPT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "HR_REVENUE_ACCT"
  ADEMPIERE_HR_CONCEPT_ACCT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_HR_CONCEPT_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "USER2_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_CONCEPT_ACCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_CONCEPT_ACCT](../../target/silver/tables/adempiere__hr_concept_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BP_GROUP_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.C_BP_GROUP_ID` |  |  |
| `ISBALANCING` | `ADEMPIERE__HR_CONCEPT_ACCT.ISBALANCING` |  |  |
| `USER1_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.USER1_ID` |  |  |
| `USER2_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.USER2_ID` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_CONCEPT_ACCT.CREATEDBY` |  |  |
| `HR_CONCEPT_ACCT_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.HR_CONCEPT_ACCT_ID` |  |  |
| `HR_CONCEPT_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.HR_CONCEPT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.AD_CLIENT_ID` |  |  |
| `HR_REVENUE_ACCT` | `ADEMPIERE__HR_CONCEPT_ACCT.HR_REVENUE_ACCT` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_CONCEPT_ACCT.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_CONCEPT_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_CONCEPT_ACCT.UPDATEDBY` |  |  |
| `HR_EXPENSE_ACCT` | `ADEMPIERE__HR_CONCEPT_ACCT.HR_EXPENSE_ACCT` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.AD_ORG_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__HR_CONCEPT_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_CONCEPT_ACCT.CREATED` |  |  |
| `HR_CONCEPT_ACCT_UU` | `ADEMPIERE__HR_CONCEPT_ACCT.HR_CONCEPT_ACCT_UU` |  |  |
