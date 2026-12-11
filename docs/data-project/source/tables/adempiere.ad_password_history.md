---
title: "ADEMPIERE.AD_PASSWORD_HISTORY"
order: 196
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.674649
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PASSWORD_HISTORY

<!-- ekos:manual id="source-adempiere.ad_password_history" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PASSWORD_HISTORY_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  | credential |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `PASSWORD` | `VARCHAR2(1024 CHAR)` | null | yes |  |  |  | credential |  |
| 6 | `SALT` | `VARCHAR2(16 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `DATEPASSWORDCHANGED` | `DATE` | null | yes |  |  |  | credential |  |
| 8 | `AD_PASSWORD_HISTORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  | credential |  |
| 9 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADPASSWORDHISTORY |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADPASSWORDHISTORY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADPASSWORDHISTORY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADPASSWORDHISTORY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADPASSWORDHISTORY |

```mermaid
erDiagram
  ADEMPIERE_AD_PASSWORD_HISTORY {
    NUMBER AD_PASSWORD_HISTORY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 PASSWORD
    VARCHAR2 SALT
    DATE DATEPASSWORDCHANGED
    VARCHAR2 AD_PASSWORD_HISTORY_UU
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PASSWORD_HISTORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PASSWORD_HISTORY](../../target/silver/tables/adempiere__ad_password_history.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PASSWORD_HISTORY_ID` | `ADEMPIERE__AD_PASSWORD_HISTORY.AD_PASSWORD_HISTORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PASSWORD_HISTORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PASSWORD_HISTORY.AD_ORG_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_PASSWORD_HISTORY.AD_USER_ID` |  |  |
| `PASSWORD` | `ADEMPIERE__AD_PASSWORD_HISTORY.PASSWORD` |  |  |
| `SALT` | `ADEMPIERE__AD_PASSWORD_HISTORY.SALT` |  |  |
| `DATEPASSWORDCHANGED` | `ADEMPIERE__AD_PASSWORD_HISTORY.DATEPASSWORDCHANGED` |  |  |
| `AD_PASSWORD_HISTORY_UU` | `ADEMPIERE__AD_PASSWORD_HISTORY.AD_PASSWORD_HISTORY_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_PASSWORD_HISTORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PASSWORD_HISTORY.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PASSWORD_HISTORY.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PASSWORD_HISTORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PASSWORD_HISTORY.UPDATEDBY` |  |  |
