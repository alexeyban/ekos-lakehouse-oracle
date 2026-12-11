---
title: "ADEMPIERE.K_ENTRY"
order: 692
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.344370
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_ENTRY

<!-- ekos:manual id="source-adempiere.k_entry" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_ENTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `K_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.K_TOPIC.K_TOPIC_ID](../../source/tables/adempiere.k_topic.md) |  |  |  |
| 11 | `RATING` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISPUBLIC` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `KEYWORDS` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `K_SOURCE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.K_SOURCE.K_SOURCE_ID](../../source/tables/adempiere.k_source.md) |  |  |  |
| 15 | `DESCRIPTIONURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 16 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 17 | `AD_SESSION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_SESSION.AD_SESSION_ID](../../source/tables/adempiere.ad_session.md) |  |  |  |
| 18 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `K_ENTRY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SESSION](../../source/tables/adempiere.ad_session.md) | AD_SESSION_ID → AD_SESSION_ID | ADSESSION_KENTRY |
| → references | [ADEMPIERE.K_SOURCE](../../source/tables/adempiere.k_source.md) | K_SOURCE_ID → K_SOURCE_ID | KSOURCE_KENTRY |
| → references | [ADEMPIERE.K_TOPIC](../../source/tables/adempiere.k_topic.md) | K_TOPIC_ID → K_TOPIC_ID | KTOPIC_KENTRY |
| ← referenced by | [ADEMPIERE.K_COMMENT](../../source/tables/adempiere.k_comment.md) | K_ENTRY_ID → K_ENTRY_ID | KENTRY_KCOMMENT |
| ← referenced by | [ADEMPIERE.K_ENTRYCATEGORY](../../source/tables/adempiere.k_entrycategory.md) | K_ENTRY_ID → K_ENTRY_ID | KENTRY_KENTRYCATALOG |
| ← referenced by | [ADEMPIERE.K_ENTRYRELATED](../../source/tables/adempiere.k_entryrelated.md) | K_ENTRY_ID → K_ENTRY_ID | KENTRY_KENTRYRELATED |
| ← referenced by | [ADEMPIERE.K_ENTRYRELATED](../../source/tables/adempiere.k_entryrelated.md) | K_ENTRYRELATED_ID → K_ENTRY_ID | KENTRY_KENTRYRELATEDID |

```mermaid
erDiagram
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER K_TOPIC_ID FK
    NUMBER RATING
    CHAR ISPUBLIC
    VARCHAR2 KEYWORDS
    NUMBER K_SOURCE_ID FK
    VARCHAR2 DESCRIPTIONURL
    DATE VALIDTO
    NUMBER AD_SESSION_ID FK
    VARCHAR2 TEXTMSG
    VARCHAR2 K_ENTRY_UU
  }
  ADEMPIERE_AD_SESSION {
    NUMBER AD_SESSION_ID PK
    NUMBER AD_ROLE_ID FK
  }
  ADEMPIERE_K_SOURCE {
    NUMBER K_SOURCE_ID PK
  }
  ADEMPIERE_K_TOPIC {
    NUMBER K_TOPIC_ID PK
    NUMBER K_TYPE_ID FK
  }
  ADEMPIERE_K_COMMENT {
    NUMBER K_COMMENT_ID PK
    NUMBER K_ENTRY_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_ENTRYCATEGORY {
    NUMBER K_CATEGORY_ID PK,FK
    NUMBER K_ENTRY_ID PK,FK
    NUMBER K_CATEGORYVALUE_ID FK
  }
  ADEMPIERE_K_ENTRYRELATED {
    NUMBER K_ENTRY_ID PK,FK
    NUMBER K_ENTRYRELATED_ID PK,FK
  }
  ADEMPIERE_K_ENTRY }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
  ADEMPIERE_K_ENTRY }o--o| ADEMPIERE_K_SOURCE : "K_SOURCE_ID"
  ADEMPIERE_K_ENTRY }o--|| ADEMPIERE_K_TOPIC : "K_TOPIC_ID"
  ADEMPIERE_K_COMMENT }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
  ADEMPIERE_K_COMMENT }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_ENTRYCATEGORY }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_ENTRYRELATED }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_ENTRYRELATED }o--|| ADEMPIERE_K_ENTRY : "K_ENTRYRELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_ENTRY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_ENTRY](../../target/silver/tables/adempiere__k_entry.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_ENTRY_ID` | `ADEMPIERE__K_ENTRY.K_ENTRY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_ENTRY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_ENTRY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_ENTRY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_ENTRY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_ENTRY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_ENTRY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_ENTRY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_ENTRY.NAME` |  |  |
| `K_TOPIC_ID` | `ADEMPIERE__K_ENTRY.K_TOPIC_ID` |  |  |
| `RATING` | `ADEMPIERE__K_ENTRY.RATING` |  |  |
| `ISPUBLIC` | `ADEMPIERE__K_ENTRY.ISPUBLIC` |  |  |
| `KEYWORDS` | `ADEMPIERE__K_ENTRY.KEYWORDS` |  |  |
| `K_SOURCE_ID` | `ADEMPIERE__K_ENTRY.K_SOURCE_ID` |  |  |
| `DESCRIPTIONURL` | `ADEMPIERE__K_ENTRY.DESCRIPTIONURL` |  |  |
| `VALIDTO` | `ADEMPIERE__K_ENTRY.VALIDTO` |  |  |
| `AD_SESSION_ID` | `ADEMPIERE__K_ENTRY.AD_SESSION_ID` |  |  |
| `TEXTMSG` | `ADEMPIERE__K_ENTRY.TEXTMSG` |  |  |
| `K_ENTRY_UU` | `ADEMPIERE__K_ENTRY.K_ENTRY_UU` |  |  |
