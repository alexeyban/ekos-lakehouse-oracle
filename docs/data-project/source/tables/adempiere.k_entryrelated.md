---
title: "ADEMPIERE.K_ENTRYRELATED"
order: 694
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a0ca5b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_ENTRYRELATED

<!-- ekos:manual id="source-adempiere.k_entryrelated" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_ENTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.K_ENTRY.K_ENTRY_ID](../../source/tables/adempiere.k_entry.md) |  |  |  |
| 2 | `K_ENTRYRELATED_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.K_ENTRY.K_ENTRY_ID](../../source/tables/adempiere.k_entry.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `K_ENTRYRELATED_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | K_ENTRY_ID → K_ENTRY_ID | KENTRY_KENTRYRELATED |
| → references | [ADEMPIERE.K_ENTRY](../../source/tables/adempiere.k_entry.md) | K_ENTRYRELATED_ID → K_ENTRY_ID | KENTRY_KENTRYRELATEDID |

```mermaid
erDiagram
  ADEMPIERE_K_ENTRYRELATED {
    NUMBER K_ENTRY_ID PK,FK
    NUMBER K_ENTRYRELATED_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 K_ENTRYRELATED_UU
  }
  ADEMPIERE_K_ENTRY {
    NUMBER K_ENTRY_ID PK
    NUMBER K_TOPIC_ID FK
    NUMBER K_SOURCE_ID FK
    NUMBER AD_SESSION_ID FK
  }
  ADEMPIERE_K_ENTRYRELATED }o--|| ADEMPIERE_K_ENTRY : "K_ENTRY_ID"
  ADEMPIERE_K_ENTRYRELATED }o--|| ADEMPIERE_K_ENTRY : "K_ENTRYRELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_ENTRYRELATED` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_ENTRYRELATED](../../target/silver/tables/adempiere__k_entryrelated.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_ENTRY_ID` | `ADEMPIERE__K_ENTRYRELATED.K_ENTRY_ID` |  |  |
| `K_ENTRYRELATED_ID` | `ADEMPIERE__K_ENTRYRELATED.K_ENTRYRELATED_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_ENTRYRELATED.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_ENTRYRELATED.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_ENTRYRELATED.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_ENTRYRELATED.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_ENTRYRELATED.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_ENTRYRELATED.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_ENTRYRELATED.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_ENTRYRELATED.NAME` |  |  |
| `K_ENTRYRELATED_UU` | `ADEMPIERE__K_ENTRYRELATED.K_ENTRYRELATED_UU` |  |  |
