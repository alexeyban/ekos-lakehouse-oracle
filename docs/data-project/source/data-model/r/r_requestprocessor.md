---
title: "R_REQUESTPROCESSOR"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6ab6b3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_REQUESTPROCESSOR

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_RequestProcessor`, access level 2 - Client.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `r_requestprocessor_id` | Request Processor | numeric(10,0) | PK | yes | Processor for Requests |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `frequency` |  | numeric(10,0) |  |  | default `(1)::numeric` |
| `frequencytype` |  | character(1) |  |  |  |
| `datelastrun` | Date Last Run | timestamp without time zone |  |  | Date the process was last run. |
| `datenextrun` | Date Next Run | timestamp without time zone |  |  | Date the process will run next |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `overduealertdays` | Alert after Days Due | numeric(10,0) |  | yes | Send email alert after number of days due (0=no alerts) |
| `overdueassigndays` | Escalate after Days Due | numeric(10,0) |  | yes | Escalation to superior after number of due days (0 = no) |
| `supervisor_id` | Supervisor | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | Supervisor for this user/organization - used for escalation and approval |
| `keeplogdays` | Days to keep Log | numeric(10,0) |  | yes | Number of days to keep the log entries |
| `reminddays` | Reminder Days | numeric(10,0) |  | yes | Days between sending Reminder Emails for a due or inactive Document; default `7` |
| `inactivityalertdays` | Inactivity Alert Days | numeric(10,0) |  | yes | Send Alert when there is no activity after days (0= no alert); default `0` |
| `r_requesttype_id` | Request Type | numeric(10,0) | → [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |  | Type of request (e.g. Inquiry, Complaint, ..) |
| `r_requestprocessor_uu` | R_RequestProcessor_UU | character varying(36) |  |  | R_RequestProcessor_UU; default `NULL::character varying` |
| `ad_schedule_id` | Schedule | numeric(10,0) | → [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | yes | Schedule; default `NULL::numeric` |

values is given for 2 of 24 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `r_requestprocessor.r_requestprocessor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | r_requestprocessor.ad_schedule_id → ad_schedule.ad_schedule_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | r_requestprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | r_requestprocessor.r_requesttype_id → r_requesttype.r_requesttype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `R_REQUESTPROCESSORLOG` | r_requestprocessorlog.r_requestprocessor_id → r_requestprocessor.r_requestprocessor_id | CASCADE |
| [R_REQUESTPROCESSOR_ROUTE](../../../source/data-model/r/r_requestprocessor_route.md) | r_requestprocessor_route.r_requestprocessor_id → r_requestprocessor.r_requestprocessor_id | NO ACTION |

```mermaid
erDiagram
  AD_SCHEDULE ||--o{ R_REQUESTPROCESSOR : ""
  AD_USER ||--o{ R_REQUESTPROCESSOR : ""
  R_REQUESTPROCESSOR ||--o{ R_REQUESTPROCESSORLOG : ""
  R_REQUESTPROCESSOR ||--o{ R_REQUESTPROCESSOR_ROUTE : ""
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR : ""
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

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_requestprocessor.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
