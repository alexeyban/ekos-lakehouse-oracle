---
title: "ADEMPIERE.A_FUNDINGMODE_ACCT"
order: 393
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.759041
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_FUNDINGMODE_ACCT

<!-- ekos:manual id="source-adempiere.a_fundingmode_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `A_FUNDINGMODE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_FUNDINGMODE.A_FUNDINGMODE_ID](../../source/tables/adempiere.a_fundingmode.md) |  |  |  |
| 9 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 10 | `A_FUNDINGMODE_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `A_FUNDINGMODE_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | A_FUNDINGMODE_ACCT → C_VALIDCOMBINATION_ID | AFUNDINGMODEVC_AFUNDINGMODEACC |
| → references | [ADEMPIERE.A_FUNDINGMODE](../../source/tables/adempiere.a_fundingmode.md) | A_FUNDINGMODE_ID → A_FUNDINGMODE_ID | AFUNDINGMODE_AFUNDINGMODEACCT |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_AFUNDINGMODEACCT |

```mermaid
erDiagram
  ADEMPIERE_A_FUNDINGMODE_ACCT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER A_FUNDINGMODE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_FUNDINGMODE_ACCT FK
    VARCHAR2 A_FUNDINGMODE_ACCT_UU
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
  ADEMPIERE_A_FUNDINGMODE {
    NUMBER A_FUNDINGMODE_ID PK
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
  ADEMPIERE_A_FUNDINGMODE_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "A_FUNDINGMODE_ACCT"
  ADEMPIERE_A_FUNDINGMODE_ACCT }o--|| ADEMPIERE_A_FUNDINGMODE : "A_FUNDINGMODE_ID"
  ADEMPIERE_A_FUNDINGMODE_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_FUNDINGMODE_ACCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | UPDATED is kept by the application, but without a primary key deletes could not be found: loaded in full |

## Downstream

Silver model: [ADEMPIERE__A_FUNDINGMODE_ACCT](../../target/silver/tables/adempiere__a_fundingmode_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__A_FUNDINGMODE_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_FUNDINGMODE_ACCT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__A_FUNDINGMODE_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_FUNDINGMODE_ACCT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_FUNDINGMODE_ACCT.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__A_FUNDINGMODE_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_FUNDINGMODE_ACCT.UPDATEDBY` |  |  |
| `A_FUNDINGMODE_ID` | `ADEMPIERE__A_FUNDINGMODE_ACCT.A_FUNDINGMODE_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__A_FUNDINGMODE_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `A_FUNDINGMODE_ACCT` | `ADEMPIERE__A_FUNDINGMODE_ACCT.A_FUNDINGMODE_ACCT` |  |  |
| `A_FUNDINGMODE_ACCT_UU` | `ADEMPIERE__A_FUNDINGMODE_ACCT.A_FUNDINGMODE_ACCT_UU` |  |  |
