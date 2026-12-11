---
title: "ADEMPIERE.C_INTERORG_ACCT"
order: 534
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6b5413
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_INTERORG_ACCT

<!-- ekos:manual id="source-adempiere.c_interorg_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `AD_ORGTO_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `INTERCOMPANYDUETO_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `INTERCOMPANYDUEFROM_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `C_INTERORG_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORGTO_ID → AD_ORG_ID | ADORGTO_CINTERORGACCT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CINTERORGACCT |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_CINTERORGACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | INTERCOMPANYDUEFROM_ACCT → C_VALIDCOMBINATION_ID | VC_INTERCOMPANYDUEFROM_CINTERO |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | INTERCOMPANYDUETO_ACCT → C_VALIDCOMBINATION_ID | VC_INTERCOMPANYDUETO_CINTERORG |

```mermaid
erDiagram
  ADEMPIERE_C_INTERORG_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER AD_ORGTO_ID PK,FK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER INTERCOMPANYDUETO_ACCT FK
    NUMBER INTERCOMPANYDUEFROM_ACCT FK
    VARCHAR2 C_INTERORG_ACCT_UU
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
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
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORGTO_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUEFROM_ACCT"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUETO_ACCT"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_AD_ORG : "AD_ORGONLY_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_INTERORG_ACCT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_INTERORG_ACCT](../../target/silver/tables/adempiere__c_interorg_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__C_INTERORG_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_INTERORG_ACCT.AD_ORG_ID` |  |  |
| `AD_ORGTO_ID` | `ADEMPIERE__C_INTERORG_ACCT.AD_ORGTO_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_INTERORG_ACCT.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_INTERORG_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_INTERORG_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_INTERORG_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_INTERORG_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_INTERORG_ACCT.UPDATEDBY` |  |  |
| `INTERCOMPANYDUETO_ACCT` | `ADEMPIERE__C_INTERORG_ACCT.INTERCOMPANYDUETO_ACCT` |  |  |
| `INTERCOMPANYDUEFROM_ACCT` | `ADEMPIERE__C_INTERORG_ACCT.INTERCOMPANYDUEFROM_ACCT` |  |  |
| `C_INTERORG_ACCT_UU` | `ADEMPIERE__C_INTERORG_ACCT.C_INTERORG_ACCT_UU` |  |  |
