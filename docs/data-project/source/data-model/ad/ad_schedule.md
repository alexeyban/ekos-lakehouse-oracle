---
title: "AD_SCHEDULE"
order: 159
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dfdda2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SCHEDULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Schedule`, access level 4 - System.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `ad_schedule_id` | Schedule | numeric(10,0) | yes |  | Schedule; default `NULL::numeric` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `cronpattern` | Cron Scheduling Pattern | character varying(255) |  |  | Cron pattern to define when the process should be invoked.; default `NULL::character varying` |
| `description` | Description | character varying(225) |  |  | Optional short description of the record; default `NULL::character varying` |
| `frequency` | Frequency | numeric(10,0) |  |  | Frequency of events; default `NULL::numeric` |
| `frequencytype` | Frequency Type | character(1) |  | `D` Day, `H` Hour, `M` Minute | Frequency of event; default `NULL::bpchar` |
| `isactive` | Active | character varying(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::character varying` |
| `monthday` | Day of the Month | numeric(10,0) |  |  | Day of the month 1 to 28/29/30/31; default `NULL::numeric` |
| `runonlyonip` | Run only on IP | character varying(60) |  |  | Run only on IP; default `NULL::character varying` |
| `scheduletype` | Schedule Type | character(1) |  | `C` Cron Scheduling Pattern, `F` Frequency, `M` Month Day, [1 more](#codes) | Type of schedule; default `'F'::bpchar` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `weekday` | Day of the Week | character(1) |  | `1` Monday, `2` Tuesday, `3` Wednesday, [4 more](#codes) | Day of the Week; default `NULL::bpchar` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `ad_schedule_uu` | AD_Schedule_UU | character varying(36) |  |  | AD_Schedule_UU; default `NULL::character varying` |
| `isignoreprocessingtime` | Ignore Processing Time | character(1) | yes | `Y` yes, `N` no | Do not include processing time for the DateNextRun calculation; default `'N'::bpchar` |
| `issystemschedule` | System Schedule | character(1) | yes | `Y` yes, `N` no | Schedule Just For System; default `'N'::bpchar` |

key is given for 1 of 20 rows only: `ad_schedule_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_schedule.ad_schedule_isignoreprocessingtime_check` | `isignoreprocessingtime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_schedule.ad_schedule_issystemschedule_check` | `issystemschedule = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ALERTPROCESSOR](../../../source/data-model/ad/ad_alertprocessor.md) | ad_alertprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_scheduler.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) | ad_workflowprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [C_ACCTPROCESSOR](../../../source/data-model/c/c_acctprocessor.md) | c_acctprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [R_REQUESTPROCESSOR](../../../source/data-model/r/r_requestprocessor.md) | r_requestprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |

```mermaid
erDiagram
  AD_SCHEDULE ||--o{ AD_ALERTPROCESSOR : ""
  AD_SCHEDULE ||--o{ AD_SCHEDULER : ""
  AD_SCHEDULE ||--o{ AD_WORKFLOWPROCESSOR : ""
  AD_SCHEDULE ||--o{ C_ACCTPROCESSOR : ""
  AD_SCHEDULE ||--o{ R_REQUESTPROCESSOR : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `FREQUENCYTYPE` | `D` | Day |
| `FREQUENCYTYPE` | `H` | Hour |
| `FREQUENCYTYPE` | `M` | Minute |
| `SCHEDULETYPE` | `C` | Cron Scheduling Pattern |
| `SCHEDULETYPE` | `F` | Frequency |
| `SCHEDULETYPE` | `M` | Month Day |
| `SCHEDULETYPE` | `W` | Week Day |
| `WEEKDAY` | `1` | Monday |
| `WEEKDAY` | `2` | Tuesday |
| `WEEKDAY` | `3` | Wednesday |
| `WEEKDAY` | `4` | Thursday |
| `WEEKDAY` | `5` | Friday |
| `WEEKDAY` | `6` | Saturday |
| `WEEKDAY` | `7` | Sunday |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISACTIVE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_SCHEDULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ISACTIVE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_schedule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
