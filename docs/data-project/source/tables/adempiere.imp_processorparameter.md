---
title: "ADEMPIERE.IMP_PROCESSORPARAMETER"
order: 686
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cba2eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.IMP_PROCESSORPARAMETER

<!-- ekos:manual id="source-adempiere.imp_processorparameter" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `IMP_PROCESSORPARAMETER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `IMP_PROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.IMP_PROCESSOR.IMP_PROCESSOR_ID](../../source/tables/adempiere.imp_processor.md) |  |  |  |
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
| 14 | `PARAMETERVALUE` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `IMP_PROCESSORPARAMETER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.IMP_PROCESSOR](../../source/tables/adempiere.imp_processor.md) | IMP_PROCESSOR_ID → IMP_PROCESSOR_ID | IMPPROCESSOR_IMPPROCESSORPARAM |

```mermaid
erDiagram
  ADEMPIERE_IMP_PROCESSORPARAMETER {
    NUMBER IMP_PROCESSORPARAMETER_ID PK
    NUMBER IMP_PROCESSOR_ID FK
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
    VARCHAR2 PARAMETERVALUE
    VARCHAR2 IMP_PROCESSORPARAMETER_UU
  }
  ADEMPIERE_IMP_PROCESSOR {
    NUMBER IMP_PROCESSOR_ID PK
    NUMBER IMP_PROCESSOR_TYPE_ID FK
  }
  ADEMPIERE_IMP_PROCESSORPARAMETER }o--|| ADEMPIERE_IMP_PROCESSOR : "IMP_PROCESSOR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.IMP_PROCESSORPARAMETER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__IMP_PROCESSORPARAMETER](../../target/silver/tables/adempiere__imp_processorparameter.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `IMP_PROCESSORPARAMETER_ID` | `ADEMPIERE__IMP_PROCESSORPARAMETER.IMP_PROCESSORPARAMETER_ID` |  |  |
| `IMP_PROCESSOR_ID` | `ADEMPIERE__IMP_PROCESSORPARAMETER.IMP_PROCESSOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__IMP_PROCESSORPARAMETER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__IMP_PROCESSORPARAMETER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__IMP_PROCESSORPARAMETER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__IMP_PROCESSORPARAMETER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__IMP_PROCESSORPARAMETER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__IMP_PROCESSORPARAMETER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__IMP_PROCESSORPARAMETER.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__IMP_PROCESSORPARAMETER.VALUE` |  |  |
| `NAME` | `ADEMPIERE__IMP_PROCESSORPARAMETER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__IMP_PROCESSORPARAMETER.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__IMP_PROCESSORPARAMETER.HELP` |  |  |
| `PARAMETERVALUE` | `ADEMPIERE__IMP_PROCESSORPARAMETER.PARAMETERVALUE` |  |  |
| `IMP_PROCESSORPARAMETER_UU` | `ADEMPIERE__IMP_PROCESSORPARAMETER.IMP_PROCESSORPARAMETER_UU` |  |  |
