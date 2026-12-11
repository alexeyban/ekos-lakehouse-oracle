---
title: "ADEMPIERE.K_SOURCE"
order: 697
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2e0281
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_SOURCE

<!-- ekos:manual id="source-adempiere.k_source" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_SOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTIONURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 11 | `K_SOURCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | K_SOURCE_ID → K_SOURCE_ID | KSOURCE_KENTRY |

```mermaid
erDiagram
  ADEMPIERE_K_SOURCE {
    NUMBER K_SOURCE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTIONURL
    VARCHAR2 K_SOURCE_UU
  }
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER K_TOPIC_ID FK
    NUMBER K_SOURCE_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_ENTRY }o--o| ADEMPIERE_K_SOURCE : "K_SOURCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_SOURCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_SOURCE](../../target/silver/tables/adempiere__k_source.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_SOURCE_ID` | `ADEMPIERE__K_SOURCE.K_SOURCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_SOURCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_SOURCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_SOURCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_SOURCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_SOURCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_SOURCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_SOURCE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_SOURCE.NAME` |  |  |
| `DESCRIPTIONURL` | `ADEMPIERE__K_SOURCE.DESCRIPTIONURL` |  |  |
| `K_SOURCE_UU` | `ADEMPIERE__K_SOURCE.K_SOURCE_UU` |  |  |
