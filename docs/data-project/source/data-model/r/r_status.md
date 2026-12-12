---
title: "R_STATUS"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e2986a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_STATUS

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_Status`, access level 6 - System - Client.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `r_status_id` | Status | numeric(10,0) | PK | yes |  | Request Status |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `isopen` | Open Status | character(1) |  | yes | `Y` yes, `N` no | The status is closed; default `'N'::bpchar` |
| `isclosed` | Closed Status | character(1) |  | yes | `Y` yes, `N` no | The status is closed; default `'N'::bpchar` |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `next_status_id` | Next Status | numeric(10,0) | → [R_STATUS](../../../source/data-model/r/r_status.md) |  |  | Move to next status automatically after timeout |
| `update_status_id` | Update Status | numeric(10,0) | → [R_STATUS](../../../source/data-model/r/r_status.md) (code) |  |  | Automatically change the status after entry from web |
| `timeoutdays` | Timeout in Days | numeric(10,0) |  |  |  | Timeout in Days to change Status automatically |
| `iswebcanupdate` | Web Can Update | character(1) |  | yes | `Y` yes, `N` no | Entry can be updated from the Web; default `'Y'::bpchar` |
| `isfinalclose` | Final Close | character(1) |  | yes | `Y` yes, `N` no | Entries with Final Close cannot be re-opened; default `'N'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first; default `0` |
| `r_statuscategory_id` | Status Category | numeric(10,0) | → [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md) | yes |  | Request Status Category |
| `r_status_uu` | R_Status_UU | character varying(36) |  |  |  | R_Status_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `r_status.r_status_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [R_STATUS](../../../source/data-model/r/r_status.md) | r_status.next_status_id → r_status.r_status_id | NO ACTION |
| [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md) | r_status.r_statuscategory_id → r_statuscategory.r_statuscategory_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_status_id → r_status.r_status_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.r_status_id → r_status.r_status_id | NO ACTION |
| [R_STATUS](../../../source/data-model/r/r_status.md) | r_status.next_status_id → r_status.r_status_id | NO ACTION |

```mermaid
erDiagram
  R_STATUS ||--o{ R_REQUEST : ""
  R_STATUS ||--o{ R_REQUESTACTION : ""
  R_STATUS ||--o{ R_STATUS : ""
  R_STATUSCATEGORY ||--o{ R_STATUS : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.server` | read |
| component | `org.adempiere.ui.zk` | read |

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | R_STATUS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_status.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
