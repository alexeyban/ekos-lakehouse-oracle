---
title: "ADEMPIERE.AD_SCHEDULER"
order: 247
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b18068
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_SCHEDULER

<!-- ekos:manual id="source-adempiere.ad_scheduler" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_SCHEDULER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_PROCESS_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_PROCESS.AD_PROCESS_ID](../../source/tables/adempiere.ad_process.md) |  |  |  |
| 12 | `FREQUENCYTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `FREQUENCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `DATELASTRUN` | `TIMESTAMP(6) WITH TIME ZONE` | null | yes |  |  |  |  |  |
| 15 | `DATENEXTRUN` | `TIMESTAMP(6) WITH TIME ZONE` | null | yes |  |  |  |  |  |
| 16 | `SUPERVISOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 17 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 19 | `WEEKDAY` | `CHAR(1)` | null |  |  |  |  |  |  |
| 20 | `SCHEDULETYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `MONTHDAY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 22 | `ISIGNOREPROCESSINGTIME` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 23 | `CRONPATTERN` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 24 | `AD_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 25 | `RECORD_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 26 | `AD_SCHEDULER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 27 | `AD_SCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../source/tables/adempiere.ad_schedule.md) |  |  |  |
| 28 | `R_MAILTEXT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 29 | `REPORTOUTPUTTYPE` | `VARCHAR2(4 CHAR)` | null | yes |  |  |  |  |  |
| 30 | `AD_PRINTFORMAT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | AD_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMAT_ADSCHEDULER |
| → references | [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md) | AD_PROCESS_ID → AD_PROCESS_ID | ADPROCESS_ADSCHEDULER |
| → references | [ADEMPIERE.AD_SCHEDULE](../../source/tables/adempiere.ad_schedule.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_ADSCHEDULER |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADSCHEDULER |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADSCHEDULER |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | R_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_ADSCHEDULER |
| ← referenced by | [ADEMPIERE.AD_SCHEDULERRECIPIENT](../../source/tables/adempiere.ad_schedulerrecipient.md) | AD_SCHEDULER_ID → AD_SCHEDULER_ID | ADSCHEDULER_RECIPIENT |
| ← referenced by | [ADEMPIERE.AD_SCHEDULER_PARA](../../source/tables/adempiere.ad_scheduler_para.md) | AD_SCHEDULER_ID → AD_SCHEDULER_ID | ADSCHEDULER_ADSCHEDULERPARA |

```mermaid
erDiagram
  ADEMPIERE_AD_SCHEDULER {
    NUMBER AD_SCHEDULER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER AD_PROCESS_ID FK
    CHAR FREQUENCYTYPE
    NUMBER FREQUENCY
    TIMESTAMP_WITH_TIME_ZONE DATELASTRUN
    TIMESTAMP_WITH_TIME_ZONE DATENEXTRUN
    NUMBER SUPERVISOR_ID FK
    NUMBER KEEPLOGDAYS
    CHAR PROCESSING
    CHAR WEEKDAY
    CHAR SCHEDULETYPE
    NUMBER MONTHDAY
    CHAR ISIGNOREPROCESSINGTIME
    VARCHAR2 CRONPATTERN
    NUMBER AD_TABLE_ID FK
    NUMBER RECORD_ID
    VARCHAR2 AD_SCHEDULER_UU
    NUMBER AD_SCHEDULE_ID FK
    NUMBER R_MAILTEXT_ID FK
    VARCHAR2 REPORTOUTPUTTYPE
    NUMBER AD_PRINTFORMAT_ID FK
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_AD_PROCESS {
    NUMBER AD_PROCESS_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_SCHEDULE {
    NUMBER AD_SCHEDULE_ID PK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_AD_SCHEDULERRECIPIENT {
    NUMBER AD_SCHEDULERRECIPIENT_ID PK
    NUMBER AD_SCHEDULER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_AUTHORIZATIONACCOUNT_ID FK
  }
  ADEMPIERE_AD_SCHEDULER_PARA {
    NUMBER AD_SCHEDULER_ID PK,FK
    NUMBER AD_PROCESS_PARA_ID PK,FK
  }
  ADEMPIERE_AD_SCHEDULER }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_AD_SCHEDULER }o--|| ADEMPIERE_AD_PROCESS : "AD_PROCESS_ID"
  ADEMPIERE_AD_SCHEDULER }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_AD_SCHEDULER }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_SCHEDULER }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_SCHEDULER }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_AD_PRINTFORMAT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_PRINTFORMAT }o--o| ADEMPIERE_AD_PROCESS : "JASPERPROCESS_ID"
  ADEMPIERE_AD_PROCESS }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_R_MAILTEXT : "R_DEFAULTMAILTEXT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_SCHEDULERRECIPIENT }o--|| ADEMPIERE_AD_SCHEDULER : "AD_SCHEDULER_ID"
  ADEMPIERE_AD_SCHEDULERRECIPIENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_SCHEDULER_PARA }o--|| ADEMPIERE_AD_SCHEDULER : "AD_SCHEDULER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_SCHEDULER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_SCHEDULER](../../target/silver/tables/adempiere__ad_scheduler.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_SCHEDULER_ID` | `ADEMPIERE__AD_SCHEDULER.AD_SCHEDULER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_SCHEDULER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_SCHEDULER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_SCHEDULER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_SCHEDULER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_SCHEDULER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_SCHEDULER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_SCHEDULER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_SCHEDULER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_SCHEDULER.DESCRIPTION` |  |  |
| `AD_PROCESS_ID` | `ADEMPIERE__AD_SCHEDULER.AD_PROCESS_ID` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__AD_SCHEDULER.FREQUENCYTYPE` |  |  |
| `FREQUENCY` | `ADEMPIERE__AD_SCHEDULER.FREQUENCY` |  |  |
| `DATELASTRUN` | `ADEMPIERE__AD_SCHEDULER.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__AD_SCHEDULER.DATENEXTRUN` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__AD_SCHEDULER.SUPERVISOR_ID` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__AD_SCHEDULER.KEEPLOGDAYS` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_SCHEDULER.PROCESSING` |  |  |
| `WEEKDAY` | `ADEMPIERE__AD_SCHEDULER.WEEKDAY` |  |  |
| `SCHEDULETYPE` | `ADEMPIERE__AD_SCHEDULER.SCHEDULETYPE` |  |  |
| `MONTHDAY` | `ADEMPIERE__AD_SCHEDULER.MONTHDAY` |  |  |
| `ISIGNOREPROCESSINGTIME` | `ADEMPIERE__AD_SCHEDULER.ISIGNOREPROCESSINGTIME` |  |  |
| `CRONPATTERN` | `ADEMPIERE__AD_SCHEDULER.CRONPATTERN` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_SCHEDULER.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_SCHEDULER.RECORD_ID` |  |  |
| `AD_SCHEDULER_UU` | `ADEMPIERE__AD_SCHEDULER.AD_SCHEDULER_UU` |  |  |
| `AD_SCHEDULE_ID` | `ADEMPIERE__AD_SCHEDULER.AD_SCHEDULE_ID` |  |  |
| `R_MAILTEXT_ID` | `ADEMPIERE__AD_SCHEDULER.R_MAILTEXT_ID` |  |  |
| `REPORTOUTPUTTYPE` | `ADEMPIERE__AD_SCHEDULER.REPORTOUTPUTTYPE` |  |  |
| `AD_PRINTFORMAT_ID` | `ADEMPIERE__AD_SCHEDULER.AD_PRINTFORMAT_ID` |  |  |
