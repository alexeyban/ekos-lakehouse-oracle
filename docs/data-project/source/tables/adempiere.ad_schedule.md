---
title: "ADEMPIERE.AD_SCHEDULE"
order: 246
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.83f869
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SCHEDULE

<!-- ekos:manual id="source-adempiere.ad_schedule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_SCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `CRONPATTERN` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(225 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `FREQUENCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 9 | `FREQUENCYTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `ISACTIVE` | `VARCHAR2(1 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `MONTHDAY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 12 | `RUNONLYONIP` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `SCHEDULETYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `WEEKDAY` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `AD_SCHEDULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `ISIGNOREPROCESSINGTIME` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ISSYSTEMSCHEDULE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_ALERTPROCESSOR](../../source/tables/adempiere.ad_alertprocessor.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_ADALERTPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_SCHEDULER](../../source/tables/adempiere.ad_scheduler.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_ADSCHEDULER |
| ← referenced by | [ADEMPIERE.AD_WORKFLOWPROCESSOR](../../source/tables/adempiere.ad_workflowprocessor.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_ADWORKFLOWPROCESSOR |
| ← referenced by | [ADEMPIERE.C_ACCTPROCESSOR](../../source/tables/adempiere.c_acctprocessor.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_CACCTPROCESSOR |
| ← referenced by | [ADEMPIERE.R_REQUESTPROCESSOR](../../source/tables/adempiere.r_requestprocessor.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_RREQUESTPROCESSOR |

```mermaid
erDiagram
  ADEMPIERE_AD_SCHEDULE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_SCHEDULE_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 CRONPATTERN
    VARCHAR2 DESCRIPTION
    NUMBER FREQUENCY
    CHAR FREQUENCYTYPE
    VARCHAR2 ISACTIVE
    NUMBER MONTHDAY
    VARCHAR2 RUNONLYONIP
    CHAR SCHEDULETYPE
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR WEEKDAY
    VARCHAR2 NAME
    VARCHAR2 AD_SCHEDULE_UU
    CHAR ISIGNOREPROCESSINGTIME
    CHAR ISSYSTEMSCHEDULE
  }
  ADEMPIERE_AD_ALERTPROCESSOR {
    NUMBER AD_ALERTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_SCHEDULER {
    NUMBER AD_SCHEDULER_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_SCHEDULE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
  }
  ADEMPIERE_AD_WORKFLOWPROCESSOR {
    NUMBER AD_WORKFLOWPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_C_ACCTPROCESSOR {
    NUMBER C_ACCTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_R_REQUESTPROCESSOR {
    NUMBER R_REQUESTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_ALERTPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_AD_SCHEDULER }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_AD_WORKFLOWPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_C_ACCTPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_R_REQUESTPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SCHEDULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_SCHEDULE](../../target/silver/tables/adempiere__ad_schedule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SCHEDULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SCHEDULE.AD_ORG_ID` |  |  |
| `AD_SCHEDULE_ID` | `ADEMPIERE__AD_SCHEDULE.AD_SCHEDULE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_SCHEDULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SCHEDULE.CREATEDBY` |  |  |
| `CRONPATTERN` | `ADEMPIERE__AD_SCHEDULE.CRONPATTERN` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SCHEDULE.DESCRIPTION` |  |  |
| `FREQUENCY` | `ADEMPIERE__AD_SCHEDULE.FREQUENCY` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__AD_SCHEDULE.FREQUENCYTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SCHEDULE.ISACTIVE` |  |  |
| `MONTHDAY` | `ADEMPIERE__AD_SCHEDULE.MONTHDAY` |  |  |
| `RUNONLYONIP` | `ADEMPIERE__AD_SCHEDULE.RUNONLYONIP` |  |  |
| `SCHEDULETYPE` | `ADEMPIERE__AD_SCHEDULE.SCHEDULETYPE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SCHEDULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SCHEDULE.UPDATEDBY` |  |  |
| `WEEKDAY` | `ADEMPIERE__AD_SCHEDULE.WEEKDAY` |  |  |
| `NAME` | `ADEMPIERE__AD_SCHEDULE.NAME` |  |  |
| `AD_SCHEDULE_UU` | `ADEMPIERE__AD_SCHEDULE.AD_SCHEDULE_UU` |  |  |
| `ISIGNOREPROCESSINGTIME` | `ADEMPIERE__AD_SCHEDULE.ISIGNOREPROCESSINGTIME` |  |  |
| `ISSYSTEMSCHEDULE` | `ADEMPIERE__AD_SCHEDULE.ISSYSTEMSCHEDULE` |  |  |
