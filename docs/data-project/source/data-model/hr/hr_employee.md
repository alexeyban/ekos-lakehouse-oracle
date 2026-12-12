---
title: "HR_EMPLOYEE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2d7bb9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_EMPLOYEE

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Employee`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `code` | Validation code | character varying(1) |  |  | Validation Code |
| `name` | Name | character varying(30) |  |  | Alphanumeric identifier of the entity |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `enddate` | End Date | timestamp without time zone |  |  | Last effective date (inclusive) |
| `hr_department_id` | Payroll Department | numeric(10,0) | → [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | yes | Payroll Department |
| `hr_employee_id` | Payroll Employee | numeric(10,0) | PK | yes | Payroll Employee |
| `hr_job_id` | Payroll Job | numeric(10,0) | → [HR_JOB](../../../source/data-model/hr/hr_job.md) | yes | Payroll Job |
| `hr_payroll_id` | Payroll | numeric(10,0) | → [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  | Payroll |
| `isactive` | Active | character(1) |  | yes | The record is active in the system |
| `name2` | Name 2 | character varying(30) |  |  | Additional Name |
| `nationalcode` | National Code | character varying(60) |  |  | National Code |
| `sscode` | Social Security Code | character varying(60) |  |  | Social Security Code |
| `startdate` | Start Date | timestamp without time zone |  | yes | First effective day (inclusive) |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `imageurl` | Image URL | character varying(120) |  |  | URL of  image; default `NULL::character varying` |
| `hr_employee_uu` | HR_Employee_UU | character varying(36) |  |  | HR_Employee_UU; default `NULL::character varying` |

values is given for 1 of 22 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `hr_employee.hr_employee_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | hr_employee.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_employee.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_employee.hr_department_id → hr_department.hr_department_id | NO ACTION |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_employee.hr_job_id → hr_job.hr_job_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_employee.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.hr_employee_id → hr_employee.hr_employee_id | NO ACTION |
| [HR_LIST](../../../source/data-model/hr/hr_list.md) | hr_list.hr_employee_id → hr_employee.hr_employee_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.hr_employee_id → hr_employee.hr_employee_id | NO ACTION |

```mermaid
erDiagram
  C_ACTIVITY ||--o{ HR_EMPLOYEE : ""
  C_BPARTNER ||--o{ HR_EMPLOYEE : ""
  HR_DEPARTMENT ||--o{ HR_EMPLOYEE : ""
  HR_EMPLOYEE ||--o{ HR_ATTRIBUTE : ""
  HR_EMPLOYEE ||--o{ HR_LIST : ""
  HR_EMPLOYEE ||--o{ HR_PROCESS : ""
  HR_JOB ||--o{ HR_EMPLOYEE : ""
  HR_PAYROLL ||--o{ HR_EMPLOYEE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

41 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME2 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_employee.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
