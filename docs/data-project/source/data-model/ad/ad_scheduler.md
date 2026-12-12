---
title: "AD_SCHEDULER"
order: 160
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.96a472
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SCHEDULER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Scheduler`, access level 6 - System - Client.

## Columns

30 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_scheduler_id` | Scheduler | numeric(10,0) | PK | yes | Schedule Processes |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | yes | Process or Report |
| `frequencytype` |  | character(1) |  |  |  |
| `frequency` |  | numeric(10,0) |  |  |  |
| `datelastrun` | Date Last Run | timestamp with time zone |  |  | Date the process was last run. |
| `datenextrun` | Date Next Run | timestamp with time zone |  |  | Date the process will run next |
| `supervisor_id` | Supervisor | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | Supervisor for this user/organization - used for escalation and approval |
| `keeplogdays` | Days to keep Log | numeric(10,0) |  | yes | Number of days to keep the log entries |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `weekday` |  | character(1) |  |  |  |
| `scheduletype` |  | character(1) |  | yes | default `'F'::bpchar` |
| `monthday` |  | numeric(10,0) |  |  |  |
| `isignoreprocessingtime` |  | character(1) |  |  | default `'N'::bpchar` |
| `cronpattern` |  | character varying(255) |  |  | default `NULL::character varying` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  | Database Table information; default `NULL::numeric` |
| `record_id` | Record ID | numeric(10,0) |  |  | Direct internal record ID; default `NULL::numeric` |
| `ad_scheduler_uu` | AD_Scheduler_UU | character varying(36) |  |  | AD_Scheduler_UU; default `NULL::character varying` |
| `ad_schedule_id` | Schedule | numeric(10,0) | → [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | yes | Schedule; default `NULL::numeric` |
| `r_mailtext_id` | Mail Template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  | Text templates for mailings; default `NULL::numeric` |
| `reportoutputtype` | Report Output Type | character varying(4) |  |  | Report Output Type; default `NULL::character varying` |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  | Data Print Format; default `NULL::numeric` |

values is given for 3 of 30 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no); `reportoutputtype` (`CSV` CSV, `HTML` HTML, `PDF` PDF, [2 more](#codes)).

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `REPORTOUTPUTTYPE` | `CSV` | CSV |
| `REPORTOUTPUTTYPE` | `HTML` | HTML |
| `REPORTOUTPUTTYPE` | `PDF` | PDF |
| `REPORTOUTPUTTYPE` | `XLS` | XLS |
| `REPORTOUTPUTTYPE` | `XLSX` | XLSX |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_scheduler.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
