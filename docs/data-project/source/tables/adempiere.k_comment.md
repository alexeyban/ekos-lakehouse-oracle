---
title: "ADEMPIERE.K_COMMENT"
order: 691
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.15958b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_COMMENT

<!-- ekos:manual id="source-adempiere.k_comment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_COMMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `K_ENTRY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.K_ENTRY.K_ENTRY_ID](../../source/tables/adempiere.k_entry.md) |  |  |  |
| 10 | `RATING` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ISPUBLIC` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_SESSION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_SESSION.AD_SESSION_ID](../../source/tables/adempiere.ad_session.md) |  |  |  |
| 13 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `K_COMMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SESSION](../../source/tables/adempiere.ad_session.md) | AD_SESSION_ID → AD_SESSION_ID | ADSESSION_KCOMMENT |
| → references | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | K_ENTRY_ID → K_ENTRY_ID | KENTRY_KCOMMENT |

```mermaid
erDiagram
  ADEMPIERE_K_COMMENT {
    NUMBER K_COMMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER K_ENTRY_ID FK
    NUMBER RATING
    CHAR ISPUBLIC
    NUMBER AD_SESSION_ID FK
    VARCHAR2 TEXTMSG
    VARCHAR2 K_COMMENT_UU
  }
  ADEMPIERE_AD_SESSION {
    NUMBER AD_SESSION_ID PK
    NUMBER AD_ROLE_ID FK
  }
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER K_TOPIC_ID FK
    NUMBER K_SOURCE_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_COMMENT }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
  ADEMPIERE_K_COMMENT }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_ENTRY }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_COMMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_COMMENT](../../target/silver/tables/adempiere__k_comment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_COMMENT_ID` | `ADEMPIERE__K_COMMENT.K_COMMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_COMMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_COMMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_COMMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_COMMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_COMMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_COMMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_COMMENT.UPDATEDBY` |  |  |
| `K_ENTRY_ID` | `ADEMPIERE__K_COMMENT.K_ENTRY_ID` |  |  |
| `RATING` | `ADEMPIERE__K_COMMENT.RATING` |  |  |
| `ISPUBLIC` | `ADEMPIERE__K_COMMENT.ISPUBLIC` |  |  |
| `AD_SESSION_ID` | `ADEMPIERE__K_COMMENT.AD_SESSION_ID` |  |  |
| `TEXTMSG` | `ADEMPIERE__K_COMMENT.TEXTMSG` |  |  |
| `K_COMMENT_UU` | `ADEMPIERE__K_COMMENT.K_COMMENT_UU` |  |  |
