---
title: "HR_LIST"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7ea174
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_LIST

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_List`, access level 3 - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `hr_department_id` | Payroll Department | numeric(10,0) | → [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  | Payroll Department |
| `hr_employee_id` | Payroll Employee | numeric(10,0) | → [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) |  |  | Payroll Employee |
| `hr_listtype_id` | Payroll List Type | numeric(10,0) | → [HR_LISTTYPE](../../../source/data-model/hr/hr_listtype.md) |  |  | Payroll List Type |
| `hr_list_id` | Payroll List | numeric(10,0) | PK | yes |  | Payroll List |
| `hr_payroll_id` | Payroll | numeric(10,0) | → [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  | Payroll |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isemployee` | Employee | character(1) |  |  | `Y` yes, `N` no | Indicates if  this Business Partner is an employee |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `value` | Search Key | character varying(40) |  |  |  | Search key for the record in the format required - must be unique |
| `hr_list_uu` | HR_List_UU | character varying(36) |  |  |  | HR_List_UU; default `NULL::character varying` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_list.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
