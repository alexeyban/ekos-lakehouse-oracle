---
title: "ADEMPIERE.C_JOBASSIGNMENT"
order: 543
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bae6f3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_JOBASSIGNMENT

<!-- ekos:manual id="source-adempiere.c_jobassignment" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_JOBASSIGNMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `C_JOB_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_JOB.C_JOB_ID](../../source/tables/adempiere.c_job.md) |  |  |  |
| 11 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `C_JOBASSIGNMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_CJOBASSIGNMENT |
| → references | [ADEMPIERE.C_JOB](../../source/tables/adempiere.c_job.md) | C_JOB_ID → C_JOB_ID | CJOB_CJOBASSIGNMENT |

```mermaid
erDiagram
  ADEMPIERE_C_JOBASSIGNMENT {
    NUMBER C_JOBASSIGNMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USER_ID FK
    NUMBER C_JOB_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    VARCHAR2 DESCRIPTION
    VARCHAR2 C_JOBASSIGNMENT_UU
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
  ADEMPIERE_C_JOB {
    NUMBER C_JOB_ID PK
    NUMBER C_JOBCATEGORY_ID FK
  }
  ADEMPIERE_C_JOBASSIGNMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_JOBASSIGNMENT }o--|| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_JOBASSIGNMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_JOBASSIGNMENT](../../target/silver/tables/adempiere__c_jobassignment.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_JOBASSIGNMENT_ID` | `ADEMPIERE__C_JOBASSIGNMENT.C_JOBASSIGNMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_JOBASSIGNMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_JOBASSIGNMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_JOBASSIGNMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_JOBASSIGNMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_JOBASSIGNMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_JOBASSIGNMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_JOBASSIGNMENT.UPDATEDBY` |  |  |
| `AD_USER_ID` | `ADEMPIERE__C_JOBASSIGNMENT.AD_USER_ID` |  |  |
| `C_JOB_ID` | `ADEMPIERE__C_JOBASSIGNMENT.C_JOB_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__C_JOBASSIGNMENT.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__C_JOBASSIGNMENT.VALIDTO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_JOBASSIGNMENT.DESCRIPTION` |  |  |
| `C_JOBASSIGNMENT_UU` | `ADEMPIERE__C_JOBASSIGNMENT.C_JOBASSIGNMENT_UU` |  |  |
