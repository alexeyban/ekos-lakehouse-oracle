---
title: "ADEMPIERE.C_JOBCATEGORY"
order: 544
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5e5c84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_JOBCATEGORY

<!-- ekos:manual id="source-adempiere.c_jobcategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_JOBCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `C_JOBCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_JOB](../../source/tables/adempiere.c_job.md) | C_JOBCATEGORY_ID → C_JOBCATEGORY_ID | CJOBCATEGORY_CJOB |

```mermaid
erDiagram
  ADEMPIERE_C_JOBCATEGORY {
    NUMBER C_JOBCATEGORY_ID PK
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
    VARCHAR2 C_JOBCATEGORY_UU
  }
  ADEMPIERE_C_JOB {
    NUMBER C_JOB_ID PK
    NUMBER C_JOBCATEGORY_ID FK
  }
  ADEMPIERE_C_JOB }o--|| ADEMPIERE_C_JOBCATEGORY : "C_JOBCATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_JOBCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_JOBCATEGORY](../../target/silver/tables/adempiere__c_jobcategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_JOBCATEGORY_ID` | `ADEMPIERE__C_JOBCATEGORY.C_JOBCATEGORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_JOBCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_JOBCATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_JOBCATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_JOBCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_JOBCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_JOBCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_JOBCATEGORY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_JOBCATEGORY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_JOBCATEGORY.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_JOBCATEGORY.HELP` |  |  |
| `C_JOBCATEGORY_UU` | `ADEMPIERE__C_JOBCATEGORY.C_JOBCATEGORY_UU` |  |  |
