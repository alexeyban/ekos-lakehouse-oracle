---
title: "HR_LIST"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9ae7c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_LIST

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_List`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `hr_department_id` | numeric(10,0) |  |  | Payroll Department | [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  |
| `hr_employee_id` | numeric(10,0) |  |  | Payroll Employee | [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) |  |  |
| `hr_listtype_id` | numeric(10,0) |  |  | Payroll List Type | [HR_LISTTYPE](../../../source/data-model/hr/hr_listtype.md) |  |  |
| `hr_list_id` | numeric(10,0) | PK | yes | Payroll List |  |  |  |
| `hr_payroll_id` | numeric(10,0) |  |  | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isemployee` | character(1) |  |  | Employee |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |
| `hr_list_uu` | character varying(36) |  |  | HR_List_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_list.hr_list_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_list.hr_list_isemployee_check` | `isemployee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_list.hr_department_id → hr_department.hr_department_id | NO ACTION |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_list.hr_employee_id → hr_employee.hr_employee_id | NO ACTION |
| [HR_LISTTYPE](../../../source/data-model/hr/hr_listtype.md) | hr_list.hr_listtype_id → hr_listtype.hr_listtype_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_list.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [HR_LISTVERSION](../../../source/data-model/hr/hr_listversion.md) | hr_listversion.hr_list_id → hr_list.hr_list_id | NO ACTION |

```mermaid
erDiagram
  HR_DEPARTMENT ||--o{ HR_LIST : ""
  HR_EMPLOYEE ||--o{ HR_LIST : ""
  HR_LIST ||--o{ HR_LISTVERSION : ""
  HR_LISTTYPE ||--o{ HR_LIST : ""
  HR_PAYROLL ||--o{ HR_LIST : ""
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
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.hr_list.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
