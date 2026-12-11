---
title: "ADEMPIERE.AD_NOTE"
order: 182
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a03f97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_NOTE

<!-- ekos:manual id="source-adempiere.ad_note" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_NOTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `AD_MESSAGE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_MESSAGE.AD_MESSAGE_ID](../../source/tables/adempiere.ad_message.md) |  |  |  |
| 11 | `REFERENCE` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  | AD_Table_ID Definition |
| 13 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 17 | `AD_WF_ACTIVITY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_WF_ACTIVITY.AD_WF_ACTIVITY_ID](../../source/tables/adempiere.ad_wf_activity.md) |  |  |  |
| 18 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 19 | `AD_NOTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `AD_BROADCASTMESSAGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_BROADCASTMESSAGE_ID](../../source/tables/adempiere.ad_broadcastmessage.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_BROADCASTMESSAGE](../../source/tables/adempiere.ad_broadcastmessage.md) | AD_BROADCASTMESSAGE_ID → AD_BROADCASTMESSAGE_ID | ADBROADCASTMESSAGE_ADNOTE |
| → references | [ADEMPIERE.AD_MESSAGE](../../source/tables/adempiere.ad_message.md) | AD_MESSAGE_ID → AD_MESSAGE_ID | ADMESSAGE_ADNOTE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADNOTE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADNOTE |
| → references | [ADEMPIERE.AD_WF_ACTIVITY](../../source/tables/adempiere.ad_wf_activity.md) | AD_WF_ACTIVITY_ID → AD_WF_ACTIVITY_ID | ADWFACTIVITY_ADNOTE |

```mermaid
erDiagram
  ADEMPIERE_AD_NOTE {
    NUMBER AD_NOTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    VARCHAR2 REFERENCE
    NUMBER AD_TABLE_ID FK "AD_Table_ID Definition"
    NUMBER RECORD_ID
    CHAR PROCESSED
    CHAR PROCESSING
    VARCHAR2 DESCRIPTION
    NUMBER AD_WF_ACTIVITY_ID FK
    VARCHAR2 TEXTMSG
    VARCHAR2 AD_NOTE_UU
    NUMBER AD_BROADCASTMESSAGE_ID FK
  }
  ADEMPIERE_AD_BROADCASTMESSAGE {
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_BROADCASTMESSAGE_ID PK
    NUMBER NOTIFICATION_CLIENT_ID FK
  }
  ADEMPIERE_AD_MESSAGE {
    NUMBER AD_MESSAGE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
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
  ADEMPIERE_AD_WF_ACTIVITY {
    NUMBER AD_WF_ACTIVITY_ID PK
    NUMBER AD_WF_PROCESS_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_BROADCASTMESSAGE : "AD_BROADCASTMESSAGE_ID"
  ADEMPIERE_AD_NOTE }o--|| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_WF_ACTIVITY : "AD_WF_ACTIVITY_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_WF_ACTIVITY }o--o| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_WF_ACTIVITY }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_WF_ACTIVITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_NOTE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_NOTE](../../target/silver/tables/adempiere__ad_note.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_NOTE_ID` | `ADEMPIERE__AD_NOTE.AD_NOTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_NOTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_NOTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_NOTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_NOTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_NOTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_NOTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_NOTE.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_NOTE.AD_USER_ID` |  |  |
| `AD_MESSAGE_ID` | `ADEMPIERE__AD_NOTE.AD_MESSAGE_ID` |  |  |
| `REFERENCE` | `ADEMPIERE__AD_NOTE.REFERENCE` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_NOTE.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_NOTE.RECORD_ID` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_NOTE.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_NOTE.PROCESSING` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_NOTE.DESCRIPTION` |  |  |
| `AD_WF_ACTIVITY_ID` | `ADEMPIERE__AD_NOTE.AD_WF_ACTIVITY_ID` |  |  |
| `TEXTMSG` | `ADEMPIERE__AD_NOTE.TEXTMSG` |  |  |
| `AD_NOTE_UU` | `ADEMPIERE__AD_NOTE.AD_NOTE_UU` |  |  |
| `AD_BROADCASTMESSAGE_ID` | `ADEMPIERE__AD_NOTE.AD_BROADCASTMESSAGE_ID` |  |  |
