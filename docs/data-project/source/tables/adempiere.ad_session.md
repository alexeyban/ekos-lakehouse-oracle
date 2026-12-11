---
title: "ADEMPIERE.AD_SESSION"
order: 254
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f5c290
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SESSION

<!-- ekos:manual id="source-adempiere.ad_session" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_SESSION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `WEBSESSION` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 10 | `REMOTE_ADDR` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `REMOTE_HOST` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 12 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `AD_ROLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 15 | `LOGINDATE` | `DATE` | null |  |  |  |  |  |  |
| 16 | `AD_SESSION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `SERVERNAME` | `VARCHAR2(80 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADSESSION |
| ← referenced by | [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md) | AD_SESSION_ID → AD_SESSION_ID | ADSESSION_ADPINSTANCE |
| ← referenced by | [ADEMPIERE.K_COMMENT](../../source/tables/adempiere.k_comment.md) | AD_SESSION_ID → AD_SESSION_ID | ADSESSION_KCOMMENT |
| ← referenced by | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | AD_SESSION_ID → AD_SESSION_ID | ADSESSION_KENTRY |

```mermaid
erDiagram
  ADEMPIERE_AD_SESSION {
    NUMBER AD_SESSION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 WEBSESSION
    VARCHAR2 REMOTE_ADDR
    VARCHAR2 REMOTE_HOST
    CHAR PROCESSED
    VARCHAR2 DESCRIPTION
    NUMBER AD_ROLE_ID FK
    DATE LOGINDATE
    VARCHAR2 AD_SESSION_UU
    VARCHAR2 SERVERNAME
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
  }
  ADEMPIERE_AD_PINSTANCE {
    NUMBER AD_PINSTANCE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_LANGUAGE_ID FK
    NUMBER AD_SESSION_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_K_COMMENT {
    NUMBER K_COMMENT_ID PK
    NUMBER K_ENTRY_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER K_TOPIC_ID FK
    NUMBER K_SOURCE_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_AD_SESSION }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
  ADEMPIERE_K_COMMENT }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
  ADEMPIERE_K_COMMENT }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_ENTRY }o--o| ADEMPIERE_AD_SESSION : "AD_SESSION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SESSION` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_SESSION](../../target/silver/tables/adempiere__ad_session.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_SESSION_ID` | `ADEMPIERE__AD_SESSION.AD_SESSION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SESSION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SESSION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SESSION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_SESSION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SESSION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SESSION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SESSION.UPDATEDBY` |  |  |
| `WEBSESSION` | `ADEMPIERE__AD_SESSION.WEBSESSION` |  |  |
| `REMOTE_ADDR` | `ADEMPIERE__AD_SESSION.REMOTE_ADDR` |  |  |
| `REMOTE_HOST` | `ADEMPIERE__AD_SESSION.REMOTE_HOST` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_SESSION.PROCESSED` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SESSION.DESCRIPTION` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_SESSION.AD_ROLE_ID` |  |  |
| `LOGINDATE` | `ADEMPIERE__AD_SESSION.LOGINDATE` |  |  |
| `AD_SESSION_UU` | `ADEMPIERE__AD_SESSION.AD_SESSION_UU` |  |  |
| `SERVERNAME` | `ADEMPIERE__AD_SESSION.SERVERNAME` |  |  |
