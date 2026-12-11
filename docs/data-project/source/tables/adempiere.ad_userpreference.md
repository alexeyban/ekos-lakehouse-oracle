---
title: "ADEMPIERE.AD_USERPREFERENCE"
order: 308
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.53dfcc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERPREFERENCE

<!-- ekos:manual id="source-adempiere.ad_userpreference" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 4 | `AD_USERPREFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_USERPREFERENCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `AUTOCOMMIT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 7 | `AUTONEW` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 8 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 13 | `AUTOMATICDECIMALPLACESFORAMOUN` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `TOGGLEONDOUBLECLICK` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `ISDETAILEDZOOMACROSS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `ISUSESIMILARTO` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `VIEWFINDRESULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `GRIDAFTERFINDTHRESHOLD` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 19 | `MIGRATIONSCRIPTCOMMENT` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `ISREADONLYSESSION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ISSHOWTECHNICALINFONHELP` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADUSERPREFERENCE |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERPREFERENCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERPREFERENCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADUSERPREFERENCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADUSERPREFERENCE |

```mermaid
erDiagram
  ADEMPIERE_AD_USERPREFERENCE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_USERPREFERENCE_ID PK
    VARCHAR2 AD_USERPREFERENCE_UU
    CHAR AUTOCOMMIT
    CHAR AUTONEW
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY FK
    NUMBER AUTOMATICDECIMALPLACESFORAMOUN
    CHAR TOGGLEONDOUBLECLICK
    CHAR ISDETAILEDZOOMACROSS
    CHAR ISUSESIMILARTO
    CHAR VIEWFINDRESULT
    NUMBER GRIDAFTERFINDTHRESHOLD
    VARCHAR2 MIGRATIONSCRIPTCOMMENT
    CHAR ISREADONLYSESSION
    CHAR ISSHOWTECHNICALINFONHELP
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
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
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
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERPREFERENCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERPREFERENCE](../../target/silver/tables/adempiere__ad_userpreference.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERPREFERENCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERPREFERENCE.AD_ORG_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_USERPREFERENCE.AD_USER_ID` |  |  |
| `AD_USERPREFERENCE_ID` | `ADEMPIERE__AD_USERPREFERENCE.AD_USERPREFERENCE_ID` |  |  |
| `AD_USERPREFERENCE_UU` | `ADEMPIERE__AD_USERPREFERENCE.AD_USERPREFERENCE_UU` |  |  |
| `AUTOCOMMIT` | `ADEMPIERE__AD_USERPREFERENCE.AUTOCOMMIT` |  |  |
| `AUTONEW` | `ADEMPIERE__AD_USERPREFERENCE.AUTONEW` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERPREFERENCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERPREFERENCE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERPREFERENCE.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERPREFERENCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERPREFERENCE.UPDATEDBY` |  |  |
| `AUTOMATICDECIMALPLACESFORAMOUN` | `ADEMPIERE__AD_USERPREFERENCE.AUTOMATICDECIMALPLACESFORAMOUN` |  |  |
| `TOGGLEONDOUBLECLICK` | `ADEMPIERE__AD_USERPREFERENCE.TOGGLEONDOUBLECLICK` |  |  |
| `ISDETAILEDZOOMACROSS` | `ADEMPIERE__AD_USERPREFERENCE.ISDETAILEDZOOMACROSS` |  |  |
| `ISUSESIMILARTO` | `ADEMPIERE__AD_USERPREFERENCE.ISUSESIMILARTO` |  |  |
| `VIEWFINDRESULT` | `ADEMPIERE__AD_USERPREFERENCE.VIEWFINDRESULT` |  |  |
| `GRIDAFTERFINDTHRESHOLD` | `ADEMPIERE__AD_USERPREFERENCE.GRIDAFTERFINDTHRESHOLD` |  |  |
| `MIGRATIONSCRIPTCOMMENT` | `ADEMPIERE__AD_USERPREFERENCE.MIGRATIONSCRIPTCOMMENT` |  |  |
| `ISREADONLYSESSION` | `ADEMPIERE__AD_USERPREFERENCE.ISREADONLYSESSION` |  |  |
| `ISSHOWTECHNICALINFONHELP` | `ADEMPIERE__AD_USERPREFERENCE.ISSHOWTECHNICALINFONHELP` |  |  |
