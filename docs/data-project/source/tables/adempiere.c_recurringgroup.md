---
title: "ADEMPIERE.C_RECURRINGGROUP"
order: 588
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e55afa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_RECURRINGGROUP

<!-- ekos:manual id="source-adempiere.c_recurringgroup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `C_RECURRINGGROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `C_RECURRINGGROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CRECURRINGGROUP |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CRECURRINGGROUP |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CRECURRINGGROUP |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CRECURRINGGROUP |
| ← referenced by | [ADEMPIERE.C_RECURRING](../../source/tables/adempiere.c_recurring.md) | C_RECURRINGGROUP_ID → C_RECURRINGGROUP_ID | CRECURRINGGROUP_CRECURRING |

```mermaid
erDiagram
  ADEMPIERE_C_RECURRINGGROUP {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    NUMBER C_RECURRINGGROUP_ID PK
    VARCHAR2 C_RECURRINGGROUP_UU
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 VALUE
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_C_RECURRING {
    NUMBER C_RECURRING_ID PK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER GL_JOURNALBATCH_ID FK
    NUMBER C_RECURRINGGROUP_ID FK
  }
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_RECURRING }o--o| ADEMPIERE_C_RECURRINGGROUP : "C_RECURRINGGROUP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_RECURRINGGROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_RECURRINGGROUP](../../target/silver/tables/adempiere__c_recurringgroup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_RECURRINGGROUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_RECURRINGGROUP.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_RECURRINGGROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_RECURRINGGROUP.CREATEDBY` |  |  |
| `C_RECURRINGGROUP_ID` | `ADEMPIERE__C_RECURRINGGROUP.C_RECURRINGGROUP_ID` |  |  |
| `C_RECURRINGGROUP_UU` | `ADEMPIERE__C_RECURRINGGROUP.C_RECURRINGGROUP_UU` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_RECURRINGGROUP.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_RECURRINGGROUP.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_RECURRINGGROUP.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__C_RECURRINGGROUP.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__C_RECURRINGGROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_RECURRINGGROUP.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_RECURRINGGROUP.VALUE` |  |  |
