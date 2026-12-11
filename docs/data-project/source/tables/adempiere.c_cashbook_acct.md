---
title: "ADEMPIERE.C_CASHBOOK_ACCT"
order: 487
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9e0887
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CASHBOOK_ACCT

<!-- ekos:manual id="source-adempiere.c_cashbook_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CASHBOOK_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_CASHBOOK.C_CASHBOOK_ID](../../source/tables/adempiere.c_cashbook.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CB_ASSET_ACCT` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `CB_CASHTRANSFER_ACCT` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `CB_DIFFERENCES_ACCT` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 13 | `CB_EXPENSE_ACCT` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 14 | `CB_RECEIPT_ACCT` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 15 | `C_CASHBOOK_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CCASHBOOKACCT |
| → references | [ADEMPIERE.C_CASHBOOK](../../source/tables/adempiere.c_cashbook.md) | C_CASHBOOK_ID → C_CASHBOOK_ID | CCASHBOOK_CCASHBOOKACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | CB_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_CBASSET_CCASHBOOK |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | CB_CASHTRANSFER_ACCT → C_VALIDCOMBINATION_ID | VC_CBCASHTRANSFER_CCASHBOOK |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | CB_DIFFERENCES_ACCT → C_VALIDCOMBINATION_ID | VC_CBDIFFERENCES_CCASHBOOK |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | CB_EXPENSE_ACCT → C_VALIDCOMBINATION_ID | VC_CBEXPENSE_CCASHBOOK |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | CB_RECEIPT_ACCT → C_VALIDCOMBINATION_ID | VC_CBRECEIPT_CCASHBOOK |

```mermaid
erDiagram
  ADEMPIERE_C_CASHBOOK_ACCT {
    NUMBER C_CASHBOOK_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CB_ASSET_ACCT FK
    NUMBER CB_CASHTRANSFER_ACCT FK
    NUMBER CB_DIFFERENCES_ACCT FK
    NUMBER CB_EXPENSE_ACCT FK
    NUMBER CB_RECEIPT_ACCT FK
    VARCHAR2 C_CASHBOOK_ACCT_UU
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
  ADEMPIERE_C_CASHBOOK {
    NUMBER C_CASHBOOK_ID PK
    NUMBER C_CURRENCY_ID FK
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
  ADEMPIERE_C_CASHBOOK_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_CASHBOOK_ACCT }o--|| ADEMPIERE_C_CASHBOOK : "C_CASHBOOK_ID"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_ASSET_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_CASHTRANSFER_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_DIFFERENCES_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_EXPENSE_ACCT"
  ADEMPIERE_C_CASHBOOK_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "CB_RECEIPT_ACCT"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CASHBOOK_ACCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 4 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_CASHBOOK_ACCT](../../target/silver/tables/adempiere__c_cashbook_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CASHBOOK_ID` | `ADEMPIERE__C_CASHBOOK_ACCT.C_CASHBOOK_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_CASHBOOK_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CASHBOOK_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CASHBOOK_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CASHBOOK_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CASHBOOK_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CASHBOOK_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CASHBOOK_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CASHBOOK_ACCT.UPDATEDBY` |  |  |
| `CB_ASSET_ACCT` | `ADEMPIERE__C_CASHBOOK_ACCT.CB_ASSET_ACCT` |  |  |
| `CB_CASHTRANSFER_ACCT` | `ADEMPIERE__C_CASHBOOK_ACCT.CB_CASHTRANSFER_ACCT` |  |  |
| `CB_DIFFERENCES_ACCT` | `ADEMPIERE__C_CASHBOOK_ACCT.CB_DIFFERENCES_ACCT` |  |  |
| `CB_EXPENSE_ACCT` | `ADEMPIERE__C_CASHBOOK_ACCT.CB_EXPENSE_ACCT` |  |  |
| `CB_RECEIPT_ACCT` | `ADEMPIERE__C_CASHBOOK_ACCT.CB_RECEIPT_ACCT` |  |  |
| `C_CASHBOOK_ACCT_UU` | `ADEMPIERE__C_CASHBOOK_ACCT.C_CASHBOOK_ACCT_UU` |  |  |
