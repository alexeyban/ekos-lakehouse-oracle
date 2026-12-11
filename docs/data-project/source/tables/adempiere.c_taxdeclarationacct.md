---
title: "ADEMPIERE.C_TAXDECLARATIONACCT"
order: 622
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6e68b6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXDECLARATIONACCT

<!-- ekos:manual id="source-adempiere.c_taxdeclarationacct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TAXDECLARATIONACCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 10 | `C_TAXDECLARATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_TAXDECLARATION.C_TAXDECLARATION_ID](../../source/tables/adempiere.c_taxdeclaration.md) |  |  |  |
| 11 | `FACT_ACCT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.FACT_ACCT.FACT_ACCT_ID](../../source/tables/adempiere.fact_acct.md) |  |  |  |
| 12 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 13 | `LINE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `C_TAXDECLARATIONACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CTAXDECLACCT |
| → references | [ADEMPIERE.C_TAXDECLARATION](../../source/tables/adempiere.c_taxdeclaration.md) | C_TAXDECLARATION_ID → C_TAXDECLARATION_ID | CTAXDECL_CTAXDECLACCT |
| → references | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | FACT_ACCT_ID → FACT_ACCT_ID | FACTACCT_CTAXDECLACCT |

```mermaid
erDiagram
  ADEMPIERE_C_TAXDECLARATIONACCT {
    NUMBER C_TAXDECLARATIONACCT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER C_TAXDECLARATION_ID FK
    NUMBER FACT_ACCT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER LINE
    VARCHAR2 C_TAXDECLARATIONACCT_UU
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
  ADEMPIERE_C_TAXDECLARATION {
    NUMBER C_TAXDECLARATION_ID PK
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
  ADEMPIERE_C_TAXDECLARATIONACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_TAXDECLARATIONACCT }o--|| ADEMPIERE_C_TAXDECLARATION : "C_TAXDECLARATION_ID"
  ADEMPIERE_C_TAXDECLARATIONACCT }o--|| ADEMPIERE_FACT_ACCT : "FACT_ACCT_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXDECLARATIONACCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXDECLARATIONACCT](../../target/silver/tables/adempiere__c_taxdeclarationacct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TAXDECLARATIONACCT_ID` | `ADEMPIERE__C_TAXDECLARATIONACCT.C_TAXDECLARATIONACCT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXDECLARATIONACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXDECLARATIONACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXDECLARATIONACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXDECLARATIONACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXDECLARATIONACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXDECLARATIONACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXDECLARATIONACCT.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TAXDECLARATIONACCT.DESCRIPTION` |  |  |
| `C_TAXDECLARATION_ID` | `ADEMPIERE__C_TAXDECLARATIONACCT.C_TAXDECLARATION_ID` |  |  |
| `FACT_ACCT_ID` | `ADEMPIERE__C_TAXDECLARATIONACCT.FACT_ACCT_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_TAXDECLARATIONACCT.C_ACCTSCHEMA_ID` |  |  |
| `LINE` | `ADEMPIERE__C_TAXDECLARATIONACCT.LINE` |  |  |
| `C_TAXDECLARATIONACCT_UU` | `ADEMPIERE__C_TAXDECLARATIONACCT.C_TAXDECLARATIONACCT_UU` |  |  |
