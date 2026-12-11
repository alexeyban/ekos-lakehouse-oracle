---
title: "AD_SCHEDULE"
order: 159
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7843c7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SCHEDULE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Schedule`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_schedule_id` | numeric(10,0) | PK | yes | Schedule |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `cronpattern` | character varying(255) |  |  | Cron Scheduling Pattern |  |  |  |
| `description` | character varying(225) |  |  | Description |  |  |  |
| `frequency` | numeric(10,0) |  |  | Frequency |  |  |  |
| `frequencytype` | character(1) |  |  | Frequency Type |  |  |  |
| `isactive` | character varying(1) |  | yes | Active |  |  |  |
| `monthday` | numeric(10,0) |  |  | Day of the Month |  |  |  |
| `runonlyonip` | character varying(60) |  |  | Run only on IP |  |  |  |
| `scheduletype` | character(1) |  |  | Schedule Type |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `weekday` | character(1) |  |  | Day of the Week |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `ad_schedule_uu` | character varying(36) |  |  | AD_Schedule_UU |  |  |  |
| `isignoreprocessingtime` | character(1) |  | yes | Ignore Processing Time |  |  |  |
| `issystemschedule` | character(1) |  | yes | System Schedule |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_schedule.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
