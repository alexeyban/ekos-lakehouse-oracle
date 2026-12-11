---
title: "ADEMPIERE.C_JOBREMUNERATION"
order: 545
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c6e1b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_JOBREMUNERATION

<!-- ekos:manual id="source-adempiere.c_jobremuneration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_JOBREMUNERATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_JOB_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_JOB.C_JOB_ID](../../source/tables/adempiere.c_job.md) |  |  |  |
| 10 | `C_REMUNERATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_REMUNERATION.C_REMUNERATION_ID](../../source/tables/adempiere.c_remuneration.md) |  |  |  |
| 11 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `C_JOBREMUNERATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_JOB](../../source/tables/adempiere.c_job.md) | C_JOB_ID → C_JOB_ID | CJOB_CJOBREMUNERATION |
| → references | [ADEMPIERE.C_REMUNERATION](../../source/tables/adempiere.c_remuneration.md) | C_REMUNERATION_ID → C_REMUNERATION_ID | CREMUNERATION_CJOBREM |

```mermaid
erDiagram
  ADEMPIERE_C_JOBREMUNERATION {
    NUMBER C_JOBREMUNERATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_JOB_ID FK
    NUMBER C_REMUNERATION_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    VARCHAR2 DESCRIPTION
    VARCHAR2 C_JOBREMUNERATION_UU
  }
  ADEMPIERE_C_JOB {
    NUMBER C_JOB_ID PK
    NUMBER C_JOBCATEGORY_ID FK
  }
  ADEMPIERE_C_REMUNERATION {
    NUMBER C_REMUNERATION_ID PK
  }
  ADEMPIERE_C_JOBREMUNERATION }o--|| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_C_JOBREMUNERATION }o--|| ADEMPIERE_C_REMUNERATION : "C_REMUNERATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_JOBREMUNERATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_JOBREMUNERATION](../../target/silver/tables/adempiere__c_jobremuneration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_JOBREMUNERATION_ID` | `ADEMPIERE__C_JOBREMUNERATION.C_JOBREMUNERATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_JOBREMUNERATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_JOBREMUNERATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_JOBREMUNERATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_JOBREMUNERATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_JOBREMUNERATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_JOBREMUNERATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_JOBREMUNERATION.UPDATEDBY` |  |  |
| `C_JOB_ID` | `ADEMPIERE__C_JOBREMUNERATION.C_JOB_ID` |  |  |
| `C_REMUNERATION_ID` | `ADEMPIERE__C_JOBREMUNERATION.C_REMUNERATION_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__C_JOBREMUNERATION.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__C_JOBREMUNERATION.VALIDTO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_JOBREMUNERATION.DESCRIPTION` |  |  |
| `C_JOBREMUNERATION_UU` | `ADEMPIERE__C_JOBREMUNERATION.C_JOBREMUNERATION_UU` |  |  |
