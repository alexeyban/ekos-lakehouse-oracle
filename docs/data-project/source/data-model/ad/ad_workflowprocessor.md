---
title: "AD_WORKFLOWPROCESSOR"
order: 256
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bf250f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_WORKFLOWPROCESSOR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_WorkflowProcessor`, access level 6 - System - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_workflowprocessor_id` | Workflow Processor | numeric(10,0) | PK | yes | Workflow Processor Server |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `frequencytype` |  | character(1) |  |  |  |
| `frequency` |  | numeric(10,0) |  |  |  |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  | Date the process was last run. |
| `datenextrun` | Date Next Run | timestamp without time zone |  |  | Date the process will run next |
| `supervisor_id` | Supervisor | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | Supervisor for this user/organization - used for escalation and approval |
| `keeplogdays` | Days to keep Log | numeric(10,0) |  | yes | Number of days to keep the log entries |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `inactivityalertdays` | Inactivity Alert Days | numeric(10,0) |  |  | Send Alert when there is no activity after days (0= no alert); default `0` |
| `reminddays` | Reminder Days | numeric(10,0) |  |  | Days between sending Reminder Emails for a due or inactive Document; default `0` |
| `alertoverpriority` | Alert over Priority | numeric(10,0) |  |  | Send alert email when over priority |
| `ad_workflowprocessor_uu` | AD_WorkflowProcessor_UU | character varying(36) |  |  | AD_WorkflowProcessor_UU; default `NULL::character varying` |
| `ad_schedule_id` | Schedule | numeric(10,0) | → [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | yes | Schedule; default `NULL::numeric` |

values is given for 2 of 22 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no).

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | ad_workflowprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_workflowprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_workflowprocessor_id → ad_workflowprocessor.ad_workflowprocessor_id | SET NULL |
| `AD_WORKFLOWPROCESSORLOG` | ad_workflowprocessorlog.ad_workflowprocessor_id → ad_workflowprocessor.ad_workflowprocessor_id | CASCADE |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.ad_workflowprocessor_id → ad_workflowprocessor.ad_workflowprocessor_id | NO ACTION |

```mermaid
erDiagram
  AD_SCHEDULE ||--o{ AD_WORKFLOWPROCESSOR : ""
  AD_USER ||--o{ AD_WORKFLOWPROCESSOR : ""
  AD_WORKFLOWPROCESSOR ||--o{ AD_WORKFLOW : ""
  AD_WORKFLOWPROCESSOR ||--o{ AD_WORKFLOWPROCESSORLOG : ""
  AD_WORKFLOWPROCESSOR ||--o{ PP_ORDER_WORKFLOW : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

17 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_workflowprocessor.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
