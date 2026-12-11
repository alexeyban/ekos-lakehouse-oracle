---
title: "ADEMPIERE.AD_REPLICATION"
order: 234
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.565936
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPLICATION

<!-- ekos:manual id="source-adempiere.ad_replication" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REPLICATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `HOSTADDRESS` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  | postaladdress |  |
| 13 | `HOSTPORT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `AD_REPLICATIONSTRATEGY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_ID](../../source/tables/adempiere.ad_replicationstrategy.md) |  |  |  |
| 15 | `ISRMIOVERHTTP` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `IDRANGESTART` | `NUMBER` | null |  |  |  |  |  |  |
| 18 | `IDRANGEEND` | `NUMBER` | null |  |  |  |  |  |  |
| 19 | `REMOTE_CLIENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 20 | `REMOTE_ORG_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 21 | `PREFIX` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 22 | `SUFFIX` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 23 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 24 | `AD_REPLICATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REPLICATIONSTRATEGY](../../source/tables/adempiere.ad_replicationstrategy.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | ADREPLICATIONSTRATEGY_ADREP |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | REMOTE_CLIENT_ID → AD_CLIENT_ID | REMOTECLIENT_ADREPLICATION |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | REMOTE_ORG_ID → AD_ORG_ID | REMOTEORG_ADREPLICATION |
| ← referenced by | [ADEMPIERE.AD_REPLICATION_RUN](../../source/tables/adempiere.ad_replication_run.md) | AD_REPLICATION_ID → AD_REPLICATION_ID | ADREPLICATION_ADREPRUN |

```mermaid
erDiagram
  ADEMPIERE_AD_REPLICATION {
    NUMBER AD_REPLICATION_ID PK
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
    VARCHAR2 HOSTADDRESS
    NUMBER HOSTPORT
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    CHAR ISRMIOVERHTTP
    CHAR PROCESSING
    NUMBER IDRANGESTART
    NUMBER IDRANGEEND
    NUMBER REMOTE_CLIENT_ID FK
    NUMBER REMOTE_ORG_ID FK
    VARCHAR2 PREFIX
    VARCHAR2 SUFFIX
    DATE DATELASTRUN
    VARCHAR2 AD_REPLICATION_UU
  }
  ADEMPIERE_AD_REPLICATIONSTRATEGY {
    NUMBER AD_REPLICATIONSTRATEGY_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER EXP_PROCESSOR_ID FK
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
  ADEMPIERE_AD_REPLICATION_RUN {
    NUMBER AD_REPLICATION_RUN_ID PK
    NUMBER AD_REPLICATION_ID FK
  }
  ADEMPIERE_AD_REPLICATION }o--|| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATION }o--o| ADEMPIERE_AD_CLIENT : "REMOTE_CLIENT_ID"
  ADEMPIERE_AD_REPLICATION }o--o| ADEMPIERE_AD_ORG : "REMOTE_ORG_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ORG }o--o| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATION_RUN }o--|| ADEMPIERE_AD_REPLICATION : "AD_REPLICATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPLICATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPLICATION](../../target/silver/tables/adempiere__ad_replication.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REPLICATION_ID` | `ADEMPIERE__AD_REPLICATION.AD_REPLICATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPLICATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPLICATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPLICATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPLICATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPLICATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPLICATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPLICATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_REPLICATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REPLICATION.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_REPLICATION.HELP` |  |  |
| `HOSTADDRESS` | `ADEMPIERE__AD_REPLICATION.HOSTADDRESS` |  |  |
| `HOSTPORT` | `ADEMPIERE__AD_REPLICATION.HOSTPORT` |  |  |
| `AD_REPLICATIONSTRATEGY_ID` | `ADEMPIERE__AD_REPLICATION.AD_REPLICATIONSTRATEGY_ID` |  |  |
| `ISRMIOVERHTTP` | `ADEMPIERE__AD_REPLICATION.ISRMIOVERHTTP` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_REPLICATION.PROCESSING` |  |  |
| `IDRANGESTART` | `ADEMPIERE__AD_REPLICATION.IDRANGESTART` |  |  |
| `IDRANGEEND` | `ADEMPIERE__AD_REPLICATION.IDRANGEEND` |  |  |
| `REMOTE_CLIENT_ID` | `ADEMPIERE__AD_REPLICATION.REMOTE_CLIENT_ID` |  |  |
| `REMOTE_ORG_ID` | `ADEMPIERE__AD_REPLICATION.REMOTE_ORG_ID` |  |  |
| `PREFIX` | `ADEMPIERE__AD_REPLICATION.PREFIX` |  |  |
| `SUFFIX` | `ADEMPIERE__AD_REPLICATION.SUFFIX` |  |  |
| `DATELASTRUN` | `ADEMPIERE__AD_REPLICATION.DATELASTRUN` |  |  |
| `AD_REPLICATION_UU` | `ADEMPIERE__AD_REPLICATION.AD_REPLICATION_UU` |  |  |
