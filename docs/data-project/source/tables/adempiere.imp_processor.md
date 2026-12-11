---
title: "ADEMPIERE.IMP_PROCESSOR"
order: 685
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0f0986
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.IMP_PROCESSOR

<!-- ekos:manual id="source-adempiere.imp_processor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `IMP_PROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `IMP_PROCESSOR_TYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.IMP_PROCESSOR_TYPE.IMP_PROCESSOR_TYPE_ID](../../source/tables/adempiere.imp_processor_type.md) |  |  |  |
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
| 14 | `FREQUENCYTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 15 | `FREQUENCY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 17 | `DATENEXTRUN` | `DATE` | null |  |  |  |  |  |  |
| 18 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 20 | `HOST` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 21 | `PORT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 22 | `ACCOUNT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 23 | `PASSWORDINFO` | `VARCHAR2(255 CHAR)` | null |  |  |  |  | credential |  |
| 24 | `IMP_PROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.IMP_PROCESSOR_TYPE](../../source/tables/adempiere.imp_processor_type.md) | IMP_PROCESSOR_TYPE_ID → IMP_PROCESSOR_TYPE_ID | IMPPROCESSORTYPE_IMPPROCESSOR |
| ← referenced by | [ADEMPIERE.IMP_PROCESSORPARAMETER](../../source/tables/adempiere.imp_processorparameter.md) | IMP_PROCESSOR_ID → IMP_PROCESSOR_ID | IMPPROCESSOR_IMPPROCESSORPARAM |

```mermaid
erDiagram
  ADEMPIERE_IMP_PROCESSOR {
    NUMBER IMP_PROCESSOR_ID PK
    NUMBER IMP_PROCESSOR_TYPE_ID FK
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
    CHAR FREQUENCYTYPE
    NUMBER FREQUENCY
    DATE DATELASTRUN
    DATE DATENEXTRUN
    NUMBER KEEPLOGDAYS
    CHAR PROCESSING
    VARCHAR2 HOST
    NUMBER PORT
    VARCHAR2 ACCOUNT
    VARCHAR2 PASSWORDINFO
    VARCHAR2 IMP_PROCESSOR_UU
  }
  ADEMPIERE_IMP_PROCESSOR_TYPE {
    NUMBER IMP_PROCESSOR_TYPE_ID PK
  }
  ADEMPIERE_IMP_PROCESSORPARAMETER {
    NUMBER IMP_PROCESSORPARAMETER_ID PK
    NUMBER IMP_PROCESSOR_ID FK
  }
  ADEMPIERE_IMP_PROCESSOR }o--|| ADEMPIERE_IMP_PROCESSOR_TYPE : "IMP_PROCESSOR_TYPE_ID"
  ADEMPIERE_IMP_PROCESSORPARAMETER }o--|| ADEMPIERE_IMP_PROCESSOR : "IMP_PROCESSOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.IMP_PROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__IMP_PROCESSOR](../../target/silver/tables/adempiere__imp_processor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `IMP_PROCESSOR_ID` | `ADEMPIERE__IMP_PROCESSOR.IMP_PROCESSOR_ID` |  |  |
| `IMP_PROCESSOR_TYPE_ID` | `ADEMPIERE__IMP_PROCESSOR.IMP_PROCESSOR_TYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__IMP_PROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__IMP_PROCESSOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__IMP_PROCESSOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__IMP_PROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__IMP_PROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__IMP_PROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__IMP_PROCESSOR.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__IMP_PROCESSOR.VALUE` |  |  |
| `NAME` | `ADEMPIERE__IMP_PROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__IMP_PROCESSOR.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__IMP_PROCESSOR.HELP` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__IMP_PROCESSOR.FREQUENCYTYPE` |  |  |
| `FREQUENCY` | `ADEMPIERE__IMP_PROCESSOR.FREQUENCY` |  |  |
| `DATELASTRUN` | `ADEMPIERE__IMP_PROCESSOR.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__IMP_PROCESSOR.DATENEXTRUN` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__IMP_PROCESSOR.KEEPLOGDAYS` |  |  |
| `PROCESSING` | `ADEMPIERE__IMP_PROCESSOR.PROCESSING` |  |  |
| `HOST` | `ADEMPIERE__IMP_PROCESSOR.HOST` |  |  |
| `PORT` | `ADEMPIERE__IMP_PROCESSOR.PORT` |  |  |
| `ACCOUNT` | `ADEMPIERE__IMP_PROCESSOR.ACCOUNT` |  |  |
| `PASSWORDINFO` | `ADEMPIERE__IMP_PROCESSOR.PASSWORDINFO` |  |  |
| `IMP_PROCESSOR_UU` | `ADEMPIERE__IMP_PROCESSOR.IMP_PROCESSOR_UU` |  |  |
