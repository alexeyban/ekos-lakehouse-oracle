---
title: "ADEMPIERE.AD_REPLICATION_RUN"
order: 238
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d79392
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPLICATION_RUN

<!-- ekos:manual id="source-adempiere.ad_replication_run" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REPLICATION_RUN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_REPLICATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REPLICATION.AD_REPLICATION_ID](../../source/tables/adempiere.ad_replication.md) |  |  |  |
| 11 | `ISREPLICATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AD_REPLICATION_RUN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REPLICATION](../../source/tables/adempiere.ad_replication.md) | AD_REPLICATION_ID → AD_REPLICATION_ID | ADREPLICATION_ADREPRUN |

```mermaid
erDiagram
  ADEMPIERE_AD_REPLICATION_RUN {
    NUMBER AD_REPLICATION_RUN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER AD_REPLICATION_ID FK
    CHAR ISREPLICATED
    VARCHAR2 DESCRIPTION
    VARCHAR2 AD_REPLICATION_RUN_UU
  }
  ADEMPIERE_AD_REPLICATION {
    NUMBER AD_REPLICATION_ID PK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER REMOTE_CLIENT_ID FK
    NUMBER REMOTE_ORG_ID FK
  }
  ADEMPIERE_AD_REPLICATION_RUN }o--|| ADEMPIERE_AD_REPLICATION : "AD_REPLICATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPLICATION_RUN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPLICATION_RUN](../../target/silver/tables/adempiere__ad_replication_run.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REPLICATION_RUN_ID` | `ADEMPIERE__AD_REPLICATION_RUN.AD_REPLICATION_RUN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPLICATION_RUN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPLICATION_RUN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPLICATION_RUN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPLICATION_RUN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPLICATION_RUN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPLICATION_RUN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPLICATION_RUN.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_REPLICATION_RUN.NAME` |  |  |
| `AD_REPLICATION_ID` | `ADEMPIERE__AD_REPLICATION_RUN.AD_REPLICATION_ID` |  |  |
| `ISREPLICATED` | `ADEMPIERE__AD_REPLICATION_RUN.ISREPLICATED` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REPLICATION_RUN.DESCRIPTION` |  |  |
| `AD_REPLICATION_RUN_UU` | `ADEMPIERE__AD_REPLICATION_RUN.AD_REPLICATION_RUN_UU` |  |  |
