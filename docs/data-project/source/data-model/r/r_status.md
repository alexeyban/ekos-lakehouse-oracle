---
title: "R_STATUS"
order: 27
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c59c97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# R_STATUS

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_Status`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `r_status_id` | numeric(10,0) | PK | yes | Status |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `isopen` | character(1) |  | yes | Open Status |  |  |  |
| `isclosed` | character(1) |  | yes | Closed Status |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `next_status_id` | numeric(10,0) |  |  | Next Status | [R_STATUS](../../../source/data-model/r/r_status.md) |  |  |
| `update_status_id` | numeric(10,0) |  |  | Update Status | [R_STATUS](../../../source/data-model/r/r_status.md) |  |  |
| `timeoutdays` | numeric(10,0) |  |  | Timeout in Days |  |  |  |
| `iswebcanupdate` | character(1) |  | yes | Web Can Update |  |  |  |
| `isfinalclose` | character(1) |  | yes | Final Close |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `r_statuscategory_id` | numeric(10,0) |  | yes | Status Category | [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md) |  |  |
| `r_status_uu` | character varying(36) |  |  | R_Status_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.server` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.r_status.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
