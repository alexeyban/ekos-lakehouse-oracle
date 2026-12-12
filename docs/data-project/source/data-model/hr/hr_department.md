---
title: "HR_DEPARTMENT"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e36a4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_DEPARTMENT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Department`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `hr_department_id` | Payroll Department | numeric(10,0) | PK | yes | Payroll Department |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `value` | Search Key | character varying(40) |  |  | Search key for the record in the format required - must be unique |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity |
| `hr_department_uu` | HR_Department_UU | character varying(36) |  |  | HR_Department_UU; default `NULL::character varying` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `hr_department.hr_department_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | hr_department.c_activity_id → c_activity.c_activity_id | NO ACTION |

**Declared — referenced by**

on delete: NO ACTION (all 7 rows).

| table | columns |
|---|---|
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.hr_department_id → hr_department.hr_department_id |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_concept.hr_department_id → hr_department.hr_department_id |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_employee.hr_department_id → hr_department.hr_department_id |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_job.hr_department_id → hr_department.hr_department_id |
| [HR_LIST](../../../source/data-model/hr/hr_list.md) | hr_list.hr_department_id → hr_department.hr_department_id |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.hr_department_id → hr_department.hr_department_id |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.hr_department_id → hr_department.hr_department_id |

```mermaid
erDiagram
  C_ACTIVITY ||--o{ HR_DEPARTMENT : ""
  HR_DEPARTMENT ||--o{ HR_ATTRIBUTE : ""
  HR_DEPARTMENT ||--o{ HR_CONCEPT : ""
  HR_DEPARTMENT ||--o{ HR_EMPLOYEE : ""
  HR_DEPARTMENT ||--o{ HR_JOB : ""
  HR_DEPARTMENT ||--o{ HR_LIST : ""
  HR_DEPARTMENT ||--o{ HR_MOVEMENT : ""
  HR_DEPARTMENT ||--o{ HR_PROCESS : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HR_DEPARTMENT_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_department.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
