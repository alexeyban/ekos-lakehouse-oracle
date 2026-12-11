---
title: "ADEMPIERE.C_BP_CUSTOMER_ACCT"
order: 473
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f7495a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BP_CUSTOMER_ACCT

<!-- ekos:manual id="source-adempiere.c_bp_customer_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `C_RECEIVABLE_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `C_PREPAYMENT_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `C_RECEIVABLE_SERVICES_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 13 | `C_BP_CUSTOMER_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CBPCUSTOMERACCT |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBUSPARTNER_CBPCUSTOMER_ACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | C_RECEIVABLE_SERVICES_ACCT → C_VALIDCOMBINATION_ID | CRECEIVABLESERVICES_CBPCUSTOME |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | C_PREPAYMENT_ACCT → C_VALIDCOMBINATION_ID | VC_CPREPAYMENT_CBPCUSTOMER |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | C_RECEIVABLE_ACCT → C_VALIDCOMBINATION_ID | VC_CRECEIVABLE_CBPCUSTOMER |

```mermaid
erDiagram
  ADEMPIERE_C_BP_CUSTOMER_ACCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_RECEIVABLE_ACCT FK
    NUMBER C_PREPAYMENT_ACCT FK
    NUMBER C_RECEIVABLE_SERVICES_ACCT FK
    VARCHAR2 C_BP_CUSTOMER_ACCT_UU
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
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_SERVICES_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_ACCT"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BP_CUSTOMER_ACCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 36 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_BP_CUSTOMER_ACCT](../../target/silver/tables/adempiere__c_bp_customer_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BPARTNER_ID` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.C_BPARTNER_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.UPDATEDBY` |  |  |
| `C_RECEIVABLE_ACCT` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.C_RECEIVABLE_ACCT` |  |  |
| `C_PREPAYMENT_ACCT` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.C_PREPAYMENT_ACCT` |  |  |
| `C_RECEIVABLE_SERVICES_ACCT` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.C_RECEIVABLE_SERVICES_ACCT` |  |  |
| `C_BP_CUSTOMER_ACCT_UU` | `ADEMPIERE__C_BP_CUSTOMER_ACCT.C_BP_CUSTOMER_ACCT_UU` |  |  |
