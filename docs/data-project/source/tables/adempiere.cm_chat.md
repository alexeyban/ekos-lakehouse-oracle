---
title: "ADEMPIERE.CM_CHAT"
order: 418
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6b8e22
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CHAT

<!-- ekos:manual id="source-adempiere.cm_chat" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CHAT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 11 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 12 | `CONFIDENTIALTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `CM_CHATTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.CM_CHATTYPE.CM_CHATTYPE_ID](../../source/tables/adempiere.cm_chattype.md) |  |  |  |
| 14 | `MODERATIONTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `CM_CHAT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `RECORD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_CMCHAT |
| → references | [ADEMPIERE.CM_CHATTYPE](../../source/tables/adempiere.cm_chattype.md) | CM_CHATTYPE_ID → CM_CHATTYPE_ID | CMCHATTYPE_CMCHAT |
| ← referenced by | [ADEMPIERE.CM_CHATENTRY](../../source/tables/adempiere.cm_chatentry.md) | CM_CHAT_ID → CM_CHAT_ID | CMCHAT_CHCHATENTRY |
| ← referenced by | [ADEMPIERE.CM_CHATUPDATE](../../source/tables/adempiere.cm_chatupdate.md) | CM_CHAT_ID → CM_CHAT_ID | CMCHAT_CMCHATUPDATE |

```mermaid
erDiagram
  ADEMPIERE_CM_CHAT {
    NUMBER CM_CHAT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    CHAR CONFIDENTIALTYPE
    NUMBER CM_CHATTYPE_ID FK
    CHAR MODERATIONTYPE
    VARCHAR2 CM_CHAT_UU
    VARCHAR2 RECORD_UU
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_CM_CHATTYPE {
    NUMBER CM_CHATTYPE_ID PK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_CM_CHATENTRY {
    NUMBER CM_CHATENTRY_ID PK
    NUMBER CM_CHAT_ID FK
    NUMBER CM_CHATENTRYPARENT_ID FK
    NUMBER CM_CHATENTRYGRANDPARENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_CM_CHATUPDATE {
    NUMBER CM_CHAT_ID PK,FK
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_CM_CHAT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_CM_CHAT }o--o| ADEMPIERE_CM_CHATTYPE : "CM_CHATTYPE_ID"
  ADEMPIERE_CM_CHATTYPE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_CM_CHATENTRY : "CM_CHATENTRYGRANDPARENT_ID"
  ADEMPIERE_CM_CHATENTRY }o--|| ADEMPIERE_CM_CHAT : "CM_CHAT_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_CM_CHATENTRY : "CM_CHATENTRYPARENT_ID"
  ADEMPIERE_CM_CHATUPDATE }o--|| ADEMPIERE_CM_CHAT : "CM_CHAT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CHAT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CHAT](../../target/silver/tables/adempiere__cm_chat.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CHAT_ID` | `ADEMPIERE__CM_CHAT.CM_CHAT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CHAT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CHAT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CHAT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CHAT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CHAT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CHAT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CHAT.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CHAT.DESCRIPTION` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__CM_CHAT.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__CM_CHAT.RECORD_ID` |  |  |
| `CONFIDENTIALTYPE` | `ADEMPIERE__CM_CHAT.CONFIDENTIALTYPE` |  |  |
| `CM_CHATTYPE_ID` | `ADEMPIERE__CM_CHAT.CM_CHATTYPE_ID` |  |  |
| `MODERATIONTYPE` | `ADEMPIERE__CM_CHAT.MODERATIONTYPE` |  |  |
| `CM_CHAT_UU` | `ADEMPIERE__CM_CHAT.CM_CHAT_UU` |  |  |
| `RECORD_UU` | `ADEMPIERE__CM_CHAT.RECORD_UU` |  |  |
