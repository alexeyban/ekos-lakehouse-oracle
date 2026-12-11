---
title: "ADEMPIERE.FACT_RECONCILIATION"
order: 652
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.76de17
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.FACT_RECONCILIATION

<!-- ekos:manual id="source-adempiere.fact_reconciliation" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `MATCHCODE` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `FACT_ACCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.FACT_ACCT.FACT_ACCT_ID](../../source/tables/adempiere.fact_acct.md) |  |  |  |
| 10 | `FACT_RECONCILIATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 11 | `FACT_RECONCILIATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | FACT_ACCT_ID → FACT_ACCT_ID | FACTACCT_FACTRECONCILIATION |

```mermaid
erDiagram
  ADEMPIERE_FACT_RECONCILIATION {
    NUMBER UPDATEDBY
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 MATCHCODE
    DATE UPDATED
    NUMBER FACT_ACCT_ID FK
    NUMBER FACT_RECONCILIATION_ID PK
    VARCHAR2 FACT_RECONCILIATION_UU
  }
  ADEMPIERE_FACT_ACCT {
    NUMBER FACT_ACCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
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
    NUMBER A_ASSET_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
  }
  ADEMPIERE_FACT_RECONCILIATION }o--|| ADEMPIERE_FACT_ACCT : "FACT_ACCT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.FACT_RECONCILIATION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__FACT_RECONCILIATION](../../target/silver/tables/adempiere__fact_reconciliation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `UPDATEDBY` | `ADEMPIERE__FACT_RECONCILIATION.UPDATEDBY` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__FACT_RECONCILIATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__FACT_RECONCILIATION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__FACT_RECONCILIATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__FACT_RECONCILIATION.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__FACT_RECONCILIATION.ISACTIVE` |  |  |
| `MATCHCODE` | `ADEMPIERE__FACT_RECONCILIATION.MATCHCODE` |  |  |
| `UPDATED` | `ADEMPIERE__FACT_RECONCILIATION.UPDATED` |  |  |
| `FACT_ACCT_ID` | `ADEMPIERE__FACT_RECONCILIATION.FACT_ACCT_ID` |  |  |
| `FACT_RECONCILIATION_ID` | `ADEMPIERE__FACT_RECONCILIATION.FACT_RECONCILIATION_ID` |  |  |
| `FACT_RECONCILIATION_UU` | `ADEMPIERE__FACT_RECONCILIATION.FACT_RECONCILIATION_UU` |  |  |
