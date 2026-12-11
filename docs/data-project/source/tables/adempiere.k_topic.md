---
title: "ADEMPIERE.K_TOPIC"
order: 699
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2d30a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_TOPIC

<!-- ekos:manual id="source-adempiere.k_topic" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_TOPIC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `K_TYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.K_TYPE.K_TYPE_ID](../../source/tables/adempiere.k_type.md) |  |  |  |
| 13 | `ISPUBLIC` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISPUBLICWRITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `K_TOPIC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.K_TYPE](../../source/tables/adempiere.k_type.md) | K_TYPE_ID → K_TYPE_ID | KTYPE_KTOPIC |
| ← referenced by | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | K_TOPIC_ID → K_TOPIC_ID | KTOPIC_KENTRY |

```mermaid
erDiagram
  ADEMPIERE_K_TOPIC {
    NUMBER K_TOPIC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER K_TYPE_ID FK
    CHAR ISPUBLIC
    CHAR ISPUBLICWRITE
    VARCHAR2 K_TOPIC_UU
  }
  ADEMPIERE_K_TYPE {
    NUMBER K_TYPE_ID PK
  }
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER K_TOPIC_ID FK
    NUMBER K_SOURCE_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_TOPIC }o--|| ADEMPIERE_K_TYPE : "K_TYPE_ID"
  ADEMPIERE_K_ENTRY }o--|| ADEMPIERE_K_TOPIC : "K_TOPIC_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_TOPIC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_TOPIC](../../target/silver/tables/adempiere__k_topic.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_TOPIC_ID` | `ADEMPIERE__K_TOPIC.K_TOPIC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_TOPIC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_TOPIC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_TOPIC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_TOPIC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_TOPIC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_TOPIC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_TOPIC.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_TOPIC.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__K_TOPIC.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__K_TOPIC.HELP` |  |  |
| `K_TYPE_ID` | `ADEMPIERE__K_TOPIC.K_TYPE_ID` |  |  |
| `ISPUBLIC` | `ADEMPIERE__K_TOPIC.ISPUBLIC` |  |  |
| `ISPUBLICWRITE` | `ADEMPIERE__K_TOPIC.ISPUBLICWRITE` |  |  |
| `K_TOPIC_UU` | `ADEMPIERE__K_TOPIC.K_TOPIC_UU` |  |  |
