---
title: "ADEMPIERE.C_REVENUERECOG_SERVICE"
order: 596
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1f251a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_REVENUERECOG_SERVICE

<!-- ekos:manual id="source-adempiere.c_revenuerecog_service" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `C_REVENUERECOGNITION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_REVENUERECOGNITION.C_REVENUERECOGNITION_ID](../../source/tables/adempiere.c_revenuerecognition.md) |  |  |  |
| 6 | `C_REVENUERECOG_SERVICE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `LINE` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 10 | `PERCENT` | `NUMBER` | null | yes |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `C_REVENUERECOG_SERVICE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CREVENUERECOGSERVICE |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CREVENUERECOGSERVICE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CREVENUERECOGSERVICE |
| → references | [ADEMPIERE.C_REVENUERECOGNITION](../../source/tables/adempiere.c_revenuerecognition.md) | C_REVENUERECOGNITION_ID → C_REVENUERECOGNITION_ID | CREVENUERECOGNITION_CREVENUERE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CREVENUERECOGSERVICE |
| ← referenced by | [ADEMPIERE.C_REVENUERECOGNITION_RUN](../../source/tables/adempiere.c_revenuerecognition_run.md) | C_REVENUERECOG_SERVICE_ID → C_REVENUERECOG_SERVICE_ID | CREVENUERECOGSERVICE_CREVENUER |

```mermaid
erDiagram
  ADEMPIERE_C_REVENUERECOG_SERVICE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_REVENUERECOG_SERVICE_ID PK
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    NUMBER LINE
    NUMBER PERCENT
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 C_REVENUERECOG_SERVICE_UU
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
  ADEMPIERE_C_REVENUERECOGNITION {
    NUMBER C_REVENUERECOGNITION_ID PK
  }
  ADEMPIERE_C_REVENUERECOGNITION_RUN {
    NUMBER C_REVENUERECOGNITION_RUN_ID PK
    NUMBER C_REVENUERECOGNITION_PLAN_ID FK
    NUMBER GL_JOURNAL_ID FK
    NUMBER C_REVENUERECOG_SERVICE_ID FK
  }
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_C_REVENUERECOGNITION : "C_REVENUERECOGNITION_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_REVENUERECOGNITION_RUN }o--o| ADEMPIERE_C_REVENUERECOG_SERVICE : "C_REVENUERECOG_SERVICE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_REVENUERECOG_SERVICE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_REVENUERECOG_SERVICE](../../target/silver/tables/adempiere__c_revenuerecog_service.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_REVENUERECOG_SERVICE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_REVENUERECOG_SERVICE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_REVENUERECOG_SERVICE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_REVENUERECOG_SERVICE.CREATEDBY` |  |  |
| `C_REVENUERECOGNITION_ID` | `ADEMPIERE__C_REVENUERECOG_SERVICE.C_REVENUERECOGNITION_ID` |  |  |
| `C_REVENUERECOG_SERVICE_ID` | `ADEMPIERE__C_REVENUERECOG_SERVICE.C_REVENUERECOG_SERVICE_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_REVENUERECOG_SERVICE.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_REVENUERECOG_SERVICE.ISACTIVE` |  |  |
| `LINE` | `ADEMPIERE__C_REVENUERECOG_SERVICE.LINE` |  |  |
| `PERCENT` | `ADEMPIERE__C_REVENUERECOG_SERVICE.PERCENT` |  |  |
| `UPDATED` | `ADEMPIERE__C_REVENUERECOG_SERVICE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_REVENUERECOG_SERVICE.UPDATEDBY` |  |  |
| `C_REVENUERECOG_SERVICE_UU` | `ADEMPIERE__C_REVENUERECOG_SERVICE.C_REVENUERECOG_SERVICE_UU` |  |  |
