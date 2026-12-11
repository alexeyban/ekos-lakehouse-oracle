---
title: "ADEMPIERE.EXP_PROCESSOR"
order: 647
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ea83cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.EXP_PROCESSOR

<!-- ekos:manual id="source-adempiere.exp_processor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `EXP_PROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `EXP_PROCESSOR_TYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.EXP_PROCESSOR_TYPE.EXP_PROCESSOR_TYPE_ID](../../source/tables/adempiere.exp_processor_type.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HOST` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PORT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 16 | `ACCOUNT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 17 | `PASSWORDINFO` | `VARCHAR2(255 CHAR)` | null |  |  |  |  | credential |  |
| 18 | `EXP_PROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.EXP_PROCESSOR_TYPE](../../source/tables/adempiere.exp_processor_type.md) | EXP_PROCESSOR_TYPE_ID → EXP_PROCESSOR_TYPE_ID | EXPPROCESSORTYPE_EXPPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_REPLICATIONSTRATEGY](../../source/tables/adempiere.ad_replicationstrategy.md) | EXP_PROCESSOR_ID → EXP_PROCESSOR_ID | EXPPROCESSOR_ADREPLICATIONSTRA |
| ← referenced by | [ADEMPIERE.EXP_PROCESSORPARAMETER](../../source/tables/adempiere.exp_processorparameter.md) | EXP_PROCESSOR_ID → EXP_PROCESSOR_ID | EXPPROCESSOR_EXPPROCESSORPARAM |

```mermaid
erDiagram
  ADEMPIERE_EXP_PROCESSOR {
    NUMBER EXP_PROCESSOR_ID PK
    NUMBER EXP_PROCESSOR_TYPE_ID FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 HOST
    NUMBER PORT
    VARCHAR2 ACCOUNT
    VARCHAR2 PASSWORDINFO
    VARCHAR2 EXP_PROCESSOR_UU
  }
  ADEMPIERE_EXP_PROCESSOR_TYPE {
    NUMBER EXP_PROCESSOR_TYPE_ID PK
  }
  ADEMPIERE_AD_REPLICATIONSTRATEGY {
    NUMBER AD_REPLICATIONSTRATEGY_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER EXP_PROCESSOR_ID FK
  }
  ADEMPIERE_EXP_PROCESSORPARAMETER {
    NUMBER EXP_PROCESSORPARAMETER_ID PK
    NUMBER EXP_PROCESSOR_ID FK
  }
  ADEMPIERE_EXP_PROCESSOR }o--|| ADEMPIERE_EXP_PROCESSOR_TYPE : "EXP_PROCESSOR_TYPE_ID"
  ADEMPIERE_AD_REPLICATIONSTRATEGY }o--o| ADEMPIERE_EXP_PROCESSOR : "EXP_PROCESSOR_ID"
  ADEMPIERE_EXP_PROCESSORPARAMETER }o--|| ADEMPIERE_EXP_PROCESSOR : "EXP_PROCESSOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.EXP_PROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__EXP_PROCESSOR](../../target/silver/tables/adempiere__exp_processor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `EXP_PROCESSOR_ID` | `ADEMPIERE__EXP_PROCESSOR.EXP_PROCESSOR_ID` |  |  |
| `EXP_PROCESSOR_TYPE_ID` | `ADEMPIERE__EXP_PROCESSOR.EXP_PROCESSOR_TYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__EXP_PROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__EXP_PROCESSOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__EXP_PROCESSOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__EXP_PROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__EXP_PROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__EXP_PROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__EXP_PROCESSOR.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__EXP_PROCESSOR.VALUE` |  |  |
| `NAME` | `ADEMPIERE__EXP_PROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__EXP_PROCESSOR.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__EXP_PROCESSOR.HELP` |  |  |
| `HOST` | `ADEMPIERE__EXP_PROCESSOR.HOST` |  |  |
| `PORT` | `ADEMPIERE__EXP_PROCESSOR.PORT` |  |  |
| `ACCOUNT` | `ADEMPIERE__EXP_PROCESSOR.ACCOUNT` |  |  |
| `PASSWORDINFO` | `ADEMPIERE__EXP_PROCESSOR.PASSWORDINFO` |  |  |
| `EXP_PROCESSOR_UU` | `ADEMPIERE__EXP_PROCESSOR.EXP_PROCESSOR_UU` |  |  |
