---
title: "ADEMPIERE.AD_ATTACHMENTNOTE"
order: 106
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.71a3a9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ATTACHMENTNOTE

<!-- ekos:manual id="source-adempiere.ad_attachmentnote" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ATTACHMENTNOTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_ATTACHMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ATTACHMENT.AD_ATTACHMENT_ID](../../source/tables/adempiere.ad_attachment.md) |  |  |  |
| 10 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 11 | `TITLE` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_ATTACHMENTNOTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ATTACHMENT](../../source/tables/adempiere.ad_attachment.md) | AD_ATTACHMENT_ID → AD_ATTACHMENT_ID | ADATTACHMENT_NOTE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADATTACHMENTNOTE |

```mermaid
erDiagram
  ADEMPIERE_AD_ATTACHMENTNOTE {
    NUMBER AD_ATTACHMENTNOTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_ATTACHMENT_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 TITLE
    VARCHAR2 TEXTMSG
    VARCHAR2 AD_ATTACHMENTNOTE_UU
  }
  ADEMPIERE_AD_ATTACHMENT {
    NUMBER AD_ATTACHMENT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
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
  ADEMPIERE_AD_ATTACHMENTNOTE }o--|| ADEMPIERE_AD_ATTACHMENT : "AD_ATTACHMENT_ID"
  ADEMPIERE_AD_ATTACHMENTNOTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ATTACHMENTNOTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ATTACHMENTNOTE](../../target/silver/tables/adempiere__ad_attachmentnote.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ATTACHMENTNOTE_ID` | `ADEMPIERE__AD_ATTACHMENTNOTE.AD_ATTACHMENTNOTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ATTACHMENTNOTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ATTACHMENTNOTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ATTACHMENTNOTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ATTACHMENTNOTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ATTACHMENTNOTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ATTACHMENTNOTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ATTACHMENTNOTE.UPDATEDBY` |  |  |
| `AD_ATTACHMENT_ID` | `ADEMPIERE__AD_ATTACHMENTNOTE.AD_ATTACHMENT_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_ATTACHMENTNOTE.AD_USER_ID` |  |  |
| `TITLE` | `ADEMPIERE__AD_ATTACHMENTNOTE.TITLE` |  |  |
| `TEXTMSG` | `ADEMPIERE__AD_ATTACHMENTNOTE.TEXTMSG` |  |  |
| `AD_ATTACHMENTNOTE_UU` | `ADEMPIERE__AD_ATTACHMENTNOTE.AD_ATTACHMENTNOTE_UU` |  |  |
