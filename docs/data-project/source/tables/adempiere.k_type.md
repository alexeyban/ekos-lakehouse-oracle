---
title: "ADEMPIERE.K_TYPE"
order: 700
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.79ab99
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_TYPE

<!-- ekos:manual id="source-adempiere.k_type" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_TYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ISPUBLIC` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISPUBLICWRITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `K_TYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.K_TOPIC](../../source/tables/adempiere.k_topic.md) | K_TYPE_ID → K_TYPE_ID | KTYPE_KTOPIC |

```mermaid
erDiagram
  ADEMPIERE_K_TYPE {
    NUMBER K_TYPE_ID PK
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
    CHAR ISPUBLIC
    CHAR ISPUBLICWRITE
    VARCHAR2 K_TYPE_UU
  }
  ADEMPIERE_K_TOPIC {
    NUMBER K_TOPIC_ID PK
    NUMBER K_TYPE_ID FK
  }
  ADEMPIERE_K_TOPIC }o--|| ADEMPIERE_K_TYPE : "K_TYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_TYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_TYPE](../../target/silver/tables/adempiere__k_type.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_TYPE_ID` | `ADEMPIERE__K_TYPE.K_TYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_TYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_TYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_TYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_TYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_TYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_TYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_TYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_TYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__K_TYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__K_TYPE.HELP` |  |  |
| `ISPUBLIC` | `ADEMPIERE__K_TYPE.ISPUBLIC` |  |  |
| `ISPUBLICWRITE` | `ADEMPIERE__K_TYPE.ISPUBLICWRITE` |  |  |
| `K_TYPE_UU` | `ADEMPIERE__K_TYPE.K_TYPE_UU` |  |  |
