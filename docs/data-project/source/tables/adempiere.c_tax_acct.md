---
title: "ADEMPIERE.C_TAX_ACCT"
order: 630
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dd8219
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAX_ACCT

<!-- ekos:manual id="source-adempiere.c_tax_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TAX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_TAX.C_TAX_ID](../../source/tables/adempiere.c_tax.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `T_DUE_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `T_LIABILITY_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `T_CREDIT_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 13 | `T_RECEIVABLES_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 14 | `T_EXPENSE_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 15 | `C_TAX_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CTAXACCT |
| → references | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAX_ID → C_TAX_ID | CTAX_CTAXACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | T_CREDIT_ACCT → C_VALIDCOMBINATION_ID | VC_TCREDIT_CTAX |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | T_DUE_ACCT → C_VALIDCOMBINATION_ID | VC_TDUE_CTAX |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | T_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_TEXPENSE_CTAX |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | T_LIABILITY_ACCT → C_VALIDCOMBINATION_ID | VC_TLIABILITY_CTAX |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | T_RECEIVABLES_ACCT → C_VALIDCOMBINATION_ID | VC_TREC_CTAX |

```mermaid
erDiagram
  ADEMPIERE_C_TAX_ACCT {
    NUMBER C_TAX_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER T_DUE_ACCT FK
    NUMBER T_LIABILITY_ACCT FK
    NUMBER T_CREDIT_ACCT FK
    NUMBER T_RECEIVABLES_ACCT FK
    NUMBER T_EXPENSE_ACCT FK
    VARCHAR2 C_TAX_ACCT_UU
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
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_CREDIT_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_DUE_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "T_EXPENSE_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "T_LIABILITY_ACCT"
  ADEMPIERE_C_TAX_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "T_RECEIVABLES_ACCT"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAX_ACCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 12 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_TAX_ACCT](../../target/silver/tables/adempiere__c_tax_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TAX_ID` | `ADEMPIERE__C_TAX_ACCT.C_TAX_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_TAX_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAX_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAX_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAX_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAX_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAX_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAX_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAX_ACCT.UPDATEDBY` |  |  |
| `T_DUE_ACCT` | `ADEMPIERE__C_TAX_ACCT.T_DUE_ACCT` |  |  |
| `T_LIABILITY_ACCT` | `ADEMPIERE__C_TAX_ACCT.T_LIABILITY_ACCT` |  |  |
| `T_CREDIT_ACCT` | `ADEMPIERE__C_TAX_ACCT.T_CREDIT_ACCT` |  |  |
| `T_RECEIVABLES_ACCT` | `ADEMPIERE__C_TAX_ACCT.T_RECEIVABLES_ACCT` |  |  |
| `T_EXPENSE_ACCT` | `ADEMPIERE__C_TAX_ACCT.T_EXPENSE_ACCT` |  |  |
| `C_TAX_ACCT_UU` | `ADEMPIERE__C_TAX_ACCT.C_TAX_ACCT_UU` |  |  |
