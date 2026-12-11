---
title: "ADEMPIERE.C_PROJECT_ACCT"
order: 586
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.02b066
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PROJECT_ACCT

<!-- ekos:manual id="source-adempiere.c_project_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_PROJECT.C_PROJECT_ID](../../source/tables/adempiere.c_project.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PJ_ASSET_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `PJ_WIP_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `C_PROJECT_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CPROJECTACCT |
| → references | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_PROJECT_ID → C_PROJECT_ID | C_PROJECT_PROJECTACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | PJ_ASSET_ACCT → C_VALIDCOMBINATION_ID | VC_PJASSET_CPROJECT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | PJ_WIP_ACCT → C_VALIDCOMBINATION_ID | VC_PJWIP_CPROJECT |

```mermaid
erDiagram
  ADEMPIERE_C_PROJECT_ACCT {
    NUMBER C_PROJECT_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER PJ_ASSET_ACCT FK
    NUMBER PJ_WIP_ACCT FK
    VARCHAR2 C_PROJECT_ACCT_UU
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
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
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
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PJ_ASSET_ACCT"
  ADEMPIERE_C_PROJECT_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "PJ_WIP_ACCT"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PROJECT_ACCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 4 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_PROJECT_ACCT](../../target/silver/tables/adempiere__c_project_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PROJECT_ID` | `ADEMPIERE__C_PROJECT_ACCT.C_PROJECT_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_PROJECT_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PROJECT_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PROJECT_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PROJECT_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PROJECT_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PROJECT_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PROJECT_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PROJECT_ACCT.UPDATEDBY` |  |  |
| `PJ_ASSET_ACCT` | `ADEMPIERE__C_PROJECT_ACCT.PJ_ASSET_ACCT` |  |  |
| `PJ_WIP_ACCT` | `ADEMPIERE__C_PROJECT_ACCT.PJ_WIP_ACCT` |  |  |
| `C_PROJECT_ACCT_UU` | `ADEMPIERE__C_PROJECT_ACCT.C_PROJECT_ACCT_UU` |  |  |
