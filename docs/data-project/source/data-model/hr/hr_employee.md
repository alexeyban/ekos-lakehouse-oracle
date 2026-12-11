---
title: "HR_EMPLOYEE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.76224f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_EMPLOYEE

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Employee`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `code` | character varying(1) |  |  | Validation code |  |  |  |
| `name` | character varying(30) |  |  | Name |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `enddate` | timestamp without time zone |  |  | End Date |  |  |  |
| `hr_department_id` | numeric(10,0) |  | yes | Payroll Department | [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  |
| `hr_employee_id` | numeric(10,0) | PK | yes | Payroll Employee |  |  |  |
| `hr_job_id` | numeric(10,0) |  | yes | Payroll Job | [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  |
| `hr_payroll_id` | numeric(10,0) |  |  | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name2` | character varying(30) |  |  | Name 2 |  |  |  |
| `nationalcode` | character varying(60) |  |  | National Code |  |  |  |
| `sscode` | character varying(60) |  |  | Social Security Code |  |  |  |
| `startdate` | timestamp without time zone |  | yes | Start Date |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `hr_employee_uu` | character varying(36) |  |  | HR_Employee_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.hr_employee.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
