---
title: "ADEMPIERE.IMP_PROCESSOR_TYPE"
order: 687
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.61d67c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.IMP_PROCESSOR_TYPE

<!-- ekos:manual id="source-adempiere.imp_processor_type" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `IMP_PROCESSOR_TYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `JAVACLASS` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `IMP_PROCESSOR_TYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.IMP_PROCESSOR](../../source/tables/adempiere.imp_processor.md) | IMP_PROCESSOR_TYPE_ID → IMP_PROCESSOR_TYPE_ID | IMPPROCESSORTYPE_IMPPROCESSOR |

```mermaid
erDiagram
  ADEMPIERE_IMP_PROCESSOR_TYPE {
    NUMBER IMP_PROCESSOR_TYPE_ID PK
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
    VARCHAR2 JAVACLASS
    VARCHAR2 IMP_PROCESSOR_TYPE_UU
  }
  ADEMPIERE_IMP_PROCESSOR {
    NUMBER IMP_PROCESSOR_ID PK
    NUMBER IMP_PROCESSOR_TYPE_ID FK
  }
  ADEMPIERE_IMP_PROCESSOR }o--|| ADEMPIERE_IMP_PROCESSOR_TYPE : "IMP_PROCESSOR_TYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.IMP_PROCESSOR_TYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__IMP_PROCESSOR_TYPE](../../target/silver/tables/adempiere__imp_processor_type.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `IMP_PROCESSOR_TYPE_ID` | `ADEMPIERE__IMP_PROCESSOR_TYPE.IMP_PROCESSOR_TYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__IMP_PROCESSOR_TYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__IMP_PROCESSOR_TYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__IMP_PROCESSOR_TYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__IMP_PROCESSOR_TYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__IMP_PROCESSOR_TYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__IMP_PROCESSOR_TYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__IMP_PROCESSOR_TYPE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__IMP_PROCESSOR_TYPE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__IMP_PROCESSOR_TYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__IMP_PROCESSOR_TYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__IMP_PROCESSOR_TYPE.HELP` |  |  |
| `JAVACLASS` | `ADEMPIERE__IMP_PROCESSOR_TYPE.JAVACLASS` |  |  |
| `IMP_PROCESSOR_TYPE_UU` | `ADEMPIERE__IMP_PROCESSOR_TYPE.IMP_PROCESSOR_TYPE_UU` |  |  |
