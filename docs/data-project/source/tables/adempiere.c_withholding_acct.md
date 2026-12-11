---
title: "ADEMPIERE.C_WITHHOLDING_ACCT"
order: 638
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3964e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_WITHHOLDING_ACCT

<!-- ekos:manual id="source-adempiere.c_withholding_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_WITHHOLDING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_WITHHOLDING.C_WITHHOLDING_ID](../../source/tables/adempiere.c_withholding.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `WITHHOLDING_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `C_WITHHOLDING_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CWITHHOLDINGACCT |
| → references | [ADEMPIERE.C_WITHHOLDING](../../source/tables/adempiere.c_withholding.md) | C_WITHHOLDING_ID → C_WITHHOLDING_ID | CWITHHOLDING_CWITHHOLDINGACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | WITHHOLDING_ACCT → C_VALIDCOMBINATION_ID | VC_WITHHOLDING_CWITHHOLDING |

```mermaid
erDiagram
  ADEMPIERE_C_WITHHOLDING_ACCT {
    NUMBER C_WITHHOLDING_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WITHHOLDING_ACCT FK
    VARCHAR2 C_WITHHOLDING_ACCT_UU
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
  ADEMPIERE_C_WITHHOLDING {
    NUMBER C_WITHHOLDING_ID PK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER BENEFICIARY FK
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
  ADEMPIERE_C_WITHHOLDING_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_WITHHOLDING_ACCT }o--|| ADEMPIERE_C_WITHHOLDING : "C_WITHHOLDING_ID"
  ADEMPIERE_C_WITHHOLDING_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "WITHHOLDING_ACCT"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_WITHHOLDING_ACCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class raw_sql_sets_updated: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_WITHHOLDING_ACCT](../../target/silver/tables/adempiere__c_withholding_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_WITHHOLDING_ID` | `ADEMPIERE__C_WITHHOLDING_ACCT.C_WITHHOLDING_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_WITHHOLDING_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_WITHHOLDING_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_WITHHOLDING_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_WITHHOLDING_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_WITHHOLDING_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_WITHHOLDING_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_WITHHOLDING_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_WITHHOLDING_ACCT.UPDATEDBY` |  |  |
| `WITHHOLDING_ACCT` | `ADEMPIERE__C_WITHHOLDING_ACCT.WITHHOLDING_ACCT` |  |  |
| `C_WITHHOLDING_ACCT_UU` | `ADEMPIERE__C_WITHHOLDING_ACCT.C_WITHHOLDING_ACCT_UU` |  |  |
