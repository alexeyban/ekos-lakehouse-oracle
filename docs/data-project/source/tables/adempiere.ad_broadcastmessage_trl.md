---
title: "ADEMPIERE.AD_BROADCASTMESSAGE_TRL"
order: 114
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.916f62
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_BROADCASTMESSAGE_TRL

<!-- ekos:manual id="source-adempiere.ad_broadcastmessage_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_BROADCASTMESSAGE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_BROADCASTMESSAGE_ID](../../source/tables/adempiere.ad_broadcastmessage.md) |  |  |  |
| 2 | `AD_BROADCASTMESSAGE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 4 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `TITLE` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `BROADCASTMESSAGE` | `CLOB` | null |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_BROADCASTMESSAGE](../../source/tables/adempiere.ad_broadcastmessage.md) | AD_BROADCASTMESSAGE_ID → AD_BROADCASTMESSAGE_ID | ADBROADCASTMESSAGE_ADBROADCAST |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADBROADCASTMESSAGETRL |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADBROADCASTMESSAGET |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADBROADCASTMESSAGETRL |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADBROADCASTMESSAGETR |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADBROADCASTMESSAGETR |

```mermaid
erDiagram
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL {
    NUMBER AD_BROADCASTMESSAGE_ID PK,FK
    VARCHAR2 AD_BROADCASTMESSAGE_TRL_UU
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 TITLE
    CLOB BROADCASTMESSAGE
  }
  ADEMPIERE_AD_BROADCASTMESSAGE {
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_BROADCASTMESSAGE_ID PK
    NUMBER NOTIFICATION_CLIENT_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_BROADCASTMESSAGE : "AD_BROADCASTMESSAGE_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_BROADCASTMESSAGE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE }o--o| ADEMPIERE_AD_CLIENT : "NOTIFICATION_CLIENT_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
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
| Bronze table | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_BROADCASTMESSAGE_TRL](../../target/silver/tables/adempiere__ad_broadcastmessage_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_BROADCASTMESSAGE_ID` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.AD_BROADCASTMESSAGE_ID` |  |  |
| `AD_BROADCASTMESSAGE_TRL_UU` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.AD_BROADCASTMESSAGE_TRL_UU` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.ISTRANSLATED` |  |  |
| `UPDATED` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.UPDATEDBY` |  |  |
| `TITLE` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.TITLE` |  |  |
| `BROADCASTMESSAGE` | `ADEMPIERE__AD_BROADCASTMESSAGE_TRL.BROADCASTMESSAGE` |  |  |
