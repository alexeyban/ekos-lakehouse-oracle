---
title: "ADEMPIERE.CM_CHATENTRY"
order: 419
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4bd0f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CHATENTRY

<!-- ekos:manual id="source-adempiere.cm_chatentry" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CHATENTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `CM_CHAT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_CHAT.CM_CHAT_ID](../../source/tables/adempiere.cm_chat.md) |  |  |  |
| 10 | `CONFIDENTIALTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 11 | `CHARACTERDATA` | `CLOB` | null |  |  |  |  |  |  |
| 12 | `CM_CHATENTRYPARENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.CM_CHATENTRY.CM_CHATENTRY_ID](../../source/tables/adempiere.cm_chatentry.md) |  |  |  |
| 13 | `CM_CHATENTRYGRANDPARENT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.CM_CHATENTRY.CM_CHATENTRY_ID](../../source/tables/adempiere.cm_chatentry.md) |  |  |  |
| 14 | `CHATENTRYTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `MODERATORSTATUS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `SUBJECT` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 18 | `CM_CHATENTRY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_CMCHATENTRY |
| → references | [ADEMPIERE.CM_CHATENTRY](../../source/tables/adempiere.cm_chatentry.md) | CM_CHATENTRYGRANDPARENT_ID → CM_CHATENTRY_ID | CMCHATENTRY_GRANDPARENT |
| → references | [ADEMPIERE.CM_CHAT](../../source/tables/adempiere.cm_chat.md) | CM_CHAT_ID → CM_CHAT_ID | CMCHAT_CHCHATENTRY |
| → references | [ADEMPIERE.CM_CHATENTRY](../../source/tables/adempiere.cm_chatentry.md) | CM_CHATENTRYPARENT_ID → CM_CHATENTRY_ID | CMENTRTY_CMENTRYPARENT |
| ← referenced by | [ADEMPIERE.CM_CHATENTRY](../../source/tables/adempiere.cm_chatentry.md) | CM_CHATENTRYGRANDPARENT_ID → CM_CHATENTRY_ID | CMCHATENTRY_GRANDPARENT |
| ← referenced by | [ADEMPIERE.CM_CHATENTRY](../../source/tables/adempiere.cm_chatentry.md) | CM_CHATENTRYPARENT_ID → CM_CHATENTRY_ID | CMENTRTY_CMENTRYPARENT |

```mermaid
erDiagram
  ADEMPIERE_CM_CHATENTRY {
    NUMBER CM_CHATENTRY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CM_CHAT_ID FK
    CHAR CONFIDENTIALTYPE
    CLOB CHARACTERDATA
    NUMBER CM_CHATENTRYPARENT_ID FK
    NUMBER CM_CHATENTRYGRANDPARENT_ID FK
    CHAR CHATENTRYTYPE
    CHAR MODERATORSTATUS
    VARCHAR2 SUBJECT
    NUMBER AD_USER_ID FK
    VARCHAR2 CM_CHATENTRY_UU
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
  ADEMPIERE_CM_CHAT {
    NUMBER CM_CHAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER CM_CHATTYPE_ID FK
  }
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_CM_CHATENTRY : "CM_CHATENTRYGRANDPARENT_ID"
  ADEMPIERE_CM_CHATENTRY }o--|| ADEMPIERE_CM_CHAT : "CM_CHAT_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_CM_CHATENTRY : "CM_CHATENTRYPARENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CHATENTRY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CHATENTRY](../../target/silver/tables/adempiere__cm_chatentry.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CHATENTRY_ID` | `ADEMPIERE__CM_CHATENTRY.CM_CHATENTRY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CHATENTRY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CHATENTRY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CHATENTRY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CHATENTRY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CHATENTRY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CHATENTRY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CHATENTRY.UPDATEDBY` |  |  |
| `CM_CHAT_ID` | `ADEMPIERE__CM_CHATENTRY.CM_CHAT_ID` |  |  |
| `CONFIDENTIALTYPE` | `ADEMPIERE__CM_CHATENTRY.CONFIDENTIALTYPE` |  |  |
| `CHARACTERDATA` | `ADEMPIERE__CM_CHATENTRY.CHARACTERDATA` |  |  |
| `CM_CHATENTRYPARENT_ID` | `ADEMPIERE__CM_CHATENTRY.CM_CHATENTRYPARENT_ID` |  |  |
| `CM_CHATENTRYGRANDPARENT_ID` | `ADEMPIERE__CM_CHATENTRY.CM_CHATENTRYGRANDPARENT_ID` |  |  |
| `CHATENTRYTYPE` | `ADEMPIERE__CM_CHATENTRY.CHATENTRYTYPE` |  |  |
| `MODERATORSTATUS` | `ADEMPIERE__CM_CHATENTRY.MODERATORSTATUS` |  |  |
| `SUBJECT` | `ADEMPIERE__CM_CHATENTRY.SUBJECT` |  |  |
| `AD_USER_ID` | `ADEMPIERE__CM_CHATENTRY.AD_USER_ID` |  |  |
| `CM_CHATENTRY_UU` | `ADEMPIERE__CM_CHATENTRY.CM_CHATENTRY_UU` |  |  |
