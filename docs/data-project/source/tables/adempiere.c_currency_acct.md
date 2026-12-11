---
title: "ADEMPIERE.C_CURRENCY_ACCT"
order: 511
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9d6a43
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CURRENCY_ACCT

<!-- ekos:manual id="source-adempiere.c_currency_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 2 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UNREALIZEDGAIN_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `UNREALIZEDLOSS_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `REALIZEDGAIN_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 13 | `REALIZEDLOSS_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 14 | `C_CURRENCY_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CCURRENCYACCT |
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_CCURRENCYACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | REALIZEDGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_REALIZEDGAIN_CCURRENCY |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | REALIZEDLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_REALIZEDLOSS_CCURRENCY |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | UNREALIZEDGAIN_ACCT → C_VALIDCOMBINATION_ID | VC_UNREALIZEDGAIN_CCURRENCY |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | UNREALIZEDLOSS_ACCT → C_VALIDCOMBINATION_ID | VC_UNREALIZEDLOSS_CCURRENCY |

```mermaid
erDiagram
  ADEMPIERE_C_CURRENCY_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_CURRENCY_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER UNREALIZEDGAIN_ACCT FK
    NUMBER UNREALIZEDLOSS_ACCT FK
    NUMBER REALIZEDGAIN_ACCT FK
    NUMBER REALIZEDLOSS_ACCT FK
    VARCHAR2 C_CURRENCY_ACCT_UU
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
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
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
  ADEMPIERE_C_CURRENCY_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_CURRENCY_ACCT }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "REALIZEDGAIN_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "REALIZEDLOSS_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "UNREALIZEDGAIN_ACCT"
  ADEMPIERE_C_CURRENCY_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "UNREALIZEDLOSS_ACCT"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CURRENCY_ACCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CURRENCY_ACCT](../../target/silver/tables/adempiere__c_currency_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_CURRENCY_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__C_CURRENCY_ACCT.C_CURRENCY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CURRENCY_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CURRENCY_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CURRENCY_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CURRENCY_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CURRENCY_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CURRENCY_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CURRENCY_ACCT.UPDATEDBY` |  |  |
| `UNREALIZEDGAIN_ACCT` | `ADEMPIERE__C_CURRENCY_ACCT.UNREALIZEDGAIN_ACCT` |  |  |
| `UNREALIZEDLOSS_ACCT` | `ADEMPIERE__C_CURRENCY_ACCT.UNREALIZEDLOSS_ACCT` |  |  |
| `REALIZEDGAIN_ACCT` | `ADEMPIERE__C_CURRENCY_ACCT.REALIZEDGAIN_ACCT` |  |  |
| `REALIZEDLOSS_ACCT` | `ADEMPIERE__C_CURRENCY_ACCT.REALIZEDLOSS_ACCT` |  |  |
| `C_CURRENCY_ACCT_UU` | `ADEMPIERE__C_CURRENCY_ACCT.C_CURRENCY_ACCT_UU` |  |  |
