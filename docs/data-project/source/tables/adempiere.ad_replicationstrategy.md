---
title: "ADEMPIERE.AD_REPLICATIONSTRATEGY"
order: 236
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.224caf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPLICATIONSTRATEGY

<!-- ekos:manual id="source-adempiere.ad_replicationstrategy" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REPLICATIONSTRATEGY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 13 | `EXP_PROCESSOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.EXP_PROCESSOR.EXP_PROCESSOR_ID](../../source/tables/adempiere.exp_processor.md) |  |  |  |
| 14 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 15 | `AD_REPLICATIONSTRATEGY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADREPLICATIONSTRATEGY |
| → references | [ADEMPIERE.EXP_PROCESSOR](../../source/tables/adempiere.exp_processor.md) | EXP_PROCESSOR_ID → EXP_PROCESSOR_ID | EXPPROCESSOR_ADREPLICATIONSTRA |
| ← referenced by | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | ADREPLICATIONSTRATEGY_ADCLIENT |
| ← referenced by | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | AD_ORG__AD_REPLI_AD_REPLICA |
| ← referenced by | [ADEMPIERE.AD_REPLICATION](../../source/tables/adempiere.ad_replication.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | ADREPLICATIONSTRATEGY_ADREP |
| ← referenced by | [ADEMPIERE.AD_REPLICATIONTABLE](../../source/tables/adempiere.ad_replicationtable.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | ADREPSTRATEGY_ADREPTABLE |

```mermaid
erDiagram
  ADEMPIERE_AD_REPLICATIONSTRATEGY {
    NUMBER AD_REPLICATIONSTRATEGY_ID PK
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
    VARCHAR2 ENTITYTYPE FK
    NUMBER EXP_PROCESSOR_ID FK
    VARCHAR2 VALUE
    VARCHAR2 AD_REPLICATIONSTRATEGY_UU
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_EXP_PROCESSOR {
    NUMBER EXP_PROCESSOR_ID PK
    NUMBER EXP_PROCESSOR_TYPE_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_REPLICATION {
    NUMBER AD_REPLICATION_ID PK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER REMOTE_CLIENT_ID FK
    NUMBER REMOTE_ORG_ID FK
  }
  ADEMPIERE_AD_REPLICATIONTABLE {
    NUMBER AD_REPLICATIONTABLE_ID PK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_REPLICATIONSTRATEGY }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_REPLICATIONSTRATEGY }o--o| ADEMPIERE_EXP_PROCESSOR : "EXP_PROCESSOR_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ORG }o--o| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATION }o--|| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATION }o--o| ADEMPIERE_AD_CLIENT : "REMOTE_CLIENT_ID"
  ADEMPIERE_AD_REPLICATION }o--o| ADEMPIERE_AD_ORG : "REMOTE_ORG_ID"
  ADEMPIERE_AD_REPLICATIONTABLE }o--|| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATIONTABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPLICATIONSTRATEGY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPLICATIONSTRATEGY](../../target/silver/tables/adempiere__ad_replicationstrategy.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REPLICATIONSTRATEGY_ID` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.HELP` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.ENTITYTYPE` |  |  |
| `EXP_PROCESSOR_ID` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.EXP_PROCESSOR_ID` |  |  |
| `VALUE` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.VALUE` |  |  |
| `AD_REPLICATIONSTRATEGY_UU` | `ADEMPIERE__AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_UU` |  |  |
