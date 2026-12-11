---
title: "ADEMPIERE.GL_BUDGET"
order: 653
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.85d968
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.GL_BUDGET

<!-- ekos:manual id="source-adempiere.gl_budget" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `GL_BUDGET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISPRIMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `BUDGETSTATUS` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `GL_BUDGET_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_FACTACCT |
| ← referenced by | [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_FACTACCTSUMMARY |
| ← referenced by | [ADEMPIERE.GL_BUDGETCONTROL](../../source/tables/adempiere.gl_budgetcontrol.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_GLBUDGETCONTROL |
| ← referenced by | [ADEMPIERE.GL_JOURNAL](../../source/tables/adempiere.gl_journal.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_GLJOURNAL |
| ← referenced by | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_PAREPORTCOLUMN |
| ← referenced by | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | GL_BUDGET_ID → GL_BUDGET_ID | GLBUDGET_PAREPORTLINE |

```mermaid
erDiagram
  ADEMPIERE_GL_BUDGET {
    NUMBER GL_BUDGET_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISPRIMARY
    CHAR BUDGETSTATUS
    VARCHAR2 GL_BUDGET_UU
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
  ADEMPIERE_FACT_ACCT_SUMMARY {
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PA_REPORTCUBE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_BUDGETCONTROL {
    NUMBER GL_BUDGETCONTROL_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER GL_BUDGET_ID FK
  }
  ADEMPIERE_GL_JOURNAL {
    NUMBER GL_JOURNAL_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER GL_JOURNALBATCH_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_PA_REPORTCOLUMN {
    NUMBER PA_REPORTCOLUMN_ID PK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_REPORTLINE {
    NUMBER PA_REPORTLINE_ID PK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PARENT_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER GL_BUDGET_ID FK
  }
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_GL_BUDGETCONTROL }o--|| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_GL_JOURNAL }o--o| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_GL_JOURNAL }o--o| ADEMPIERE_GL_JOURNAL : "REVERSAL_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_1_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_2_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_GL_BUDGET : "GL_BUDGET_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_1_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_2_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.GL_BUDGET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__GL_BUDGET](../../target/silver/tables/adempiere__gl_budget.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `GL_BUDGET_ID` | `ADEMPIERE__GL_BUDGET.GL_BUDGET_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__GL_BUDGET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__GL_BUDGET.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__GL_BUDGET.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__GL_BUDGET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__GL_BUDGET.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__GL_BUDGET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__GL_BUDGET.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__GL_BUDGET.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__GL_BUDGET.DESCRIPTION` |  |  |
| `ISPRIMARY` | `ADEMPIERE__GL_BUDGET.ISPRIMARY` |  |  |
| `BUDGETSTATUS` | `ADEMPIERE__GL_BUDGET.BUDGETSTATUS` |  |  |
| `GL_BUDGET_UU` | `ADEMPIERE__GL_BUDGET.GL_BUDGET_UU` |  |  |
