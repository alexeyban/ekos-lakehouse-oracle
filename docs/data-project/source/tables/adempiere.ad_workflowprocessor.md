---
title: "ADEMPIERE.AD_WORKFLOWPROCESSOR"
order: 339
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.96a205
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_WORKFLOWPROCESSOR

<!-- ekos:manual id="source-adempiere.ad_workflowprocessor" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_WORKFLOWPROCESSOR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `FREQUENCYTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 12 | `FREQUENCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 13 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 14 | `DATENEXTRUN` | `DATE` | null |  |  |  |  |  |  |
| 15 | `SUPERVISOR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 16 | `KEEPLOGDAYS` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 17 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 18 | `INACTIVITYALERTDAYS` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 19 | `REMINDDAYS` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `ALERTOVERPRIORITY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 21 | `AD_WORKFLOWPROCESSOR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `AD_SCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../source/tables/adempiere.ad_schedule.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_SCHEDULE](../../source/tables/adempiere.ad_schedule.md) | AD_SCHEDULE_ID → AD_SCHEDULE_ID | ADSCHEDULE_ADWORKFLOWPROCESSOR |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADWORKFLOWPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_WORKFLOWPROCESSOR_ID → AD_WORKFLOWPROCESSOR_ID | ADWORKFLOWPROCESSOR_ADWF |
| ← referenced by | [ADEMPIERE.PP_ORDER_WORKFLOW](../../source/tables/adempiere.pp_order_workflow.md) | AD_WORKFLOWPROCESSOR_ID → AD_WORKFLOWPROCESSOR_ID | ADWORKFLOWPROCESSOR_PPORDERWOR |

```mermaid
erDiagram
  ADEMPIERE_AD_WORKFLOWPROCESSOR {
    NUMBER AD_WORKFLOWPROCESSOR_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR FREQUENCYTYPE
    NUMBER FREQUENCY
    DATE DATELASTRUN
    DATE DATENEXTRUN
    NUMBER SUPERVISOR_ID FK
    NUMBER KEEPLOGDAYS
    CHAR PROCESSING
    NUMBER INACTIVITYALERTDAYS
    NUMBER REMINDDAYS
    NUMBER ALERTOVERPRIORITY
    VARCHAR2 AD_WORKFLOWPROCESSOR_UU
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_SCHEDULE {
    NUMBER AD_SCHEDULE_ID PK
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
  ADEMPIERE_AD_WORKFLOW {
    NUMBER AD_WORKFLOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_PP_ORDER_WORKFLOW {
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_WORKFLOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID PK
    NUMBER S_RESOURCE_ID FK
  }
  ADEMPIERE_AD_WORKFLOWPROCESSOR }o--|| ADEMPIERE_AD_SCHEDULE : "AD_SCHEDULE_ID"
  ADEMPIERE_AD_WORKFLOWPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_WORKFLOWPROCESSOR : "AD_WORKFLOWPROCESSOR_ID"
  ADEMPIERE_PP_ORDER_WORKFLOW }o--o| ADEMPIERE_AD_WORKFLOWPROCESSOR : "AD_WORKFLOWPROCESSOR_ID"
  ADEMPIERE_PP_ORDER_WORKFLOW }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_WORKFLOWPROCESSOR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_WORKFLOWPROCESSOR](../../target/silver/tables/adempiere__ad_workflowprocessor.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_WORKFLOWPROCESSOR_ID` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.AD_WORKFLOWPROCESSOR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.DESCRIPTION` |  |  |
| `FREQUENCYTYPE` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.FREQUENCYTYPE` |  |  |
| `FREQUENCY` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.FREQUENCY` |  |  |
| `DATELASTRUN` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.DATELASTRUN` |  |  |
| `DATENEXTRUN` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.DATENEXTRUN` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.SUPERVISOR_ID` |  |  |
| `KEEPLOGDAYS` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.KEEPLOGDAYS` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.PROCESSING` |  |  |
| `INACTIVITYALERTDAYS` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.INACTIVITYALERTDAYS` |  |  |
| `REMINDDAYS` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.REMINDDAYS` |  |  |
| `ALERTOVERPRIORITY` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.ALERTOVERPRIORITY` |  |  |
| `AD_WORKFLOWPROCESSOR_UU` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.AD_WORKFLOWPROCESSOR_UU` |  |  |
| `AD_SCHEDULE_ID` | `ADEMPIERE__AD_WORKFLOWPROCESSOR.AD_SCHEDULE_ID` |  |  |
