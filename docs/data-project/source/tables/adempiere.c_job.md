---
title: "ADEMPIERE.C_JOB"
order: 542
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c4f45f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_JOB

<!-- ekos:manual id="source-adempiere.c_job" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_JOB_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `C_JOBCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_JOBCATEGORY.C_JOBCATEGORY_ID](../../source/tables/adempiere.c_jobcategory.md) |  |  |  |
| 13 | `ISEMPLOYEE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_JOB_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_JOBCATEGORY](../../source/tables/adempiere.c_jobcategory.md) | C_JOBCATEGORY_ID → C_JOBCATEGORY_ID | CJOBCATEGORY_CJOB |
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | C_JOB_ID → C_JOB_ID | CJOB_ADUSER |
| ← referenced by | [ADEMPIERE.C_JOBASSIGNMENT](../../source/tables/adempiere.c_jobassignment.md) | C_JOB_ID → C_JOB_ID | CJOB_CJOBASSIGNMENT |
| ← referenced by | [ADEMPIERE.C_JOBREMUNERATION](../../source/tables/adempiere.c_jobremuneration.md) | C_JOB_ID → C_JOB_ID | CJOB_CJOBREMUNERATION |
| ← referenced by | [ADEMPIERE.M_OPERATIONRESOURCE](../../source/tables/adempiere.m_operationresource.md) | C_JOB_ID → C_JOB_ID | CJOB_MOPERATIONRESOURCE |

```mermaid
erDiagram
  ADEMPIERE_C_JOB {
    NUMBER C_JOB_ID PK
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
    NUMBER C_JOBCATEGORY_ID FK
    CHAR ISEMPLOYEE
    VARCHAR2 C_JOB_UU
  }
  ADEMPIERE_C_JOBCATEGORY {
    NUMBER C_JOBCATEGORY_ID PK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_C_JOBASSIGNMENT {
    NUMBER C_JOBASSIGNMENT_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_JOB_ID FK
  }
  ADEMPIERE_C_JOBREMUNERATION {
    NUMBER C_JOBREMUNERATION_ID PK
    NUMBER C_JOB_ID FK
    NUMBER C_REMUNERATION_ID FK
  }
  ADEMPIERE_M_OPERATIONRESOURCE {
    NUMBER M_OPERATIONRESOURCE_ID PK
    NUMBER M_PRODUCTOPERATION_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER C_JOB_ID FK
  }
  ADEMPIERE_C_JOB }o--|| ADEMPIERE_C_JOBCATEGORY : "C_JOBCATEGORY_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_JOBASSIGNMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_JOBASSIGNMENT }o--|| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_C_JOBREMUNERATION }o--|| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_M_OPERATIONRESOURCE }o--o| ADEMPIERE_C_JOB : "C_JOB_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_JOB` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_JOB](../../target/silver/tables/adempiere__c_job.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_JOB_ID` | `ADEMPIERE__C_JOB.C_JOB_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_JOB.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_JOB.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_JOB.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_JOB.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_JOB.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_JOB.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_JOB.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_JOB.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_JOB.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_JOB.HELP` |  |  |
| `C_JOBCATEGORY_ID` | `ADEMPIERE__C_JOB.C_JOBCATEGORY_ID` |  |  |
| `ISEMPLOYEE` | `ADEMPIERE__C_JOB.ISEMPLOYEE` |  |  |
| `C_JOB_UU` | `ADEMPIERE__C_JOB.C_JOB_UU` |  |  |
