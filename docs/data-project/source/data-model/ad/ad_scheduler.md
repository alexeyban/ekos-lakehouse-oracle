---
title: "AD_SCHEDULER"
order: 160
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.061cf0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SCHEDULER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Scheduler`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_scheduler_id` | numeric(10,0) | PK | yes | Scheduler |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_process_id` | numeric(10,0) |  | yes | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `frequencytype` | character(1) |  |  |  |  |  |  |
| `frequency` | numeric(10,0) |  |  |  |  |  |  |
| `datelastrun` | timestamp with time zone |  |  | Date Last Run |  |  |  |
| `datenextrun` | timestamp with time zone |  |  | Date Next Run |  |  |  |
| `supervisor_id` | numeric(10,0) |  | yes | Supervisor | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `keeplogdays` | numeric(10,0) |  | yes | Days to keep Log |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `weekday` | character(1) |  |  |  |  |  |  |
| `scheduletype` | character(1) |  | yes |  |  |  |  |
| `monthday` | numeric(10,0) |  |  |  |  |  |  |
| `isignoreprocessingtime` | character(1) |  |  |  |  |  |  |
| `cronpattern` | character varying(255) |  |  |  |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `ad_scheduler_uu` | character varying(36) |  |  | AD_Scheduler_UU |  |  |  |
| `ad_schedule_id` | numeric(10,0) |  | yes | Schedule | [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) |  |  |
| `r_mailtext_id` | numeric(10,0) |  |  | Mail Template | [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  |
| `reportoutputtype` | character varying(4) |  |  | Report Output Type |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_scheduler.ad_scheduler_isignoreprocessingtime_check` | `isignoreprocessingtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_scheduler.ad_printformat_id → ad_printformat.ad_printformat_id | SET NULL |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_scheduler.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | ad_scheduler.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_scheduler.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_scheduler.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | ad_scheduler.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `AD_SCHEDULERLOG` | ad_schedulerlog.ad_scheduler_id → ad_scheduler.ad_scheduler_id | CASCADE |
| [AD_SCHEDULERRECIPIENT](../../../source/data-model/ad/ad_schedulerrecipient.md) | ad_schedulerrecipient.ad_scheduler_id → ad_scheduler.ad_scheduler_id | NO ACTION |
| [AD_SCHEDULER_PARA](../../../source/data-model/ad/ad_scheduler_para.md) | ad_scheduler_para.ad_scheduler_id → ad_scheduler.ad_scheduler_id | CASCADE |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ AD_SCHEDULER : ""
  AD_PROCESS ||--o{ AD_SCHEDULER : ""
  AD_SCHEDULE ||--o{ AD_SCHEDULER : ""
  AD_SCHEDULER ||--o{ AD_SCHEDULERLOG : ""
  AD_SCHEDULER ||--o{ AD_SCHEDULERRECIPIENT : ""
  AD_SCHEDULER ||--o{ AD_SCHEDULER_PARA : ""
  AD_TABLE ||--o{ AD_SCHEDULER : ""
  AD_USER ||--o{ AD_SCHEDULER : ""
  R_MAILTEXT ||--o{ AD_SCHEDULER : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-24T08:30 | iD10 | `add_column` | Tmp_DateNextRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `modify_column` | DateNextRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `drop_column` | DateNextRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `rename_column` | Tmp_DateLastRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `modify_column` | DateLastRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `drop_column` | DateLastRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `add_column` | Tmp_DateLastRun | IDEMPIERE-5093 |
| 2022-03-24T08:30 | iD10 | `rename_column` | Tmp_DateNextRun | IDEMPIERE-5093 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_scheduler.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
