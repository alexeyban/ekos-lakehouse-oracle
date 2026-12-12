---
title: "HR_ATTRIBUTE"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0f3665
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_ATTRIBUTE

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Attribute`, access level 3 - Client - Org.

## Columns

28 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_rule_id` | Rule | numeric(10,0) | → [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  | Rule |
| `amount` | Amount | numeric |  |  |  | Amount in a defined currency |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `columntype` | Column Type | character(1) |  |  | `A` Amount, `D` Date, `Q` Quantity, [1 more](#codes) | Column Type |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `hr_attribute_acct` | Payroll Attribute Account | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  | Payroll Attribute Account |
| `hr_attribute_id` | Payroll Employee Attribute | numeric(10,0) | PK | yes |  | Payroll Employee Attribute |
| `hr_concept_id` | Payroll Concept | numeric(10,0) | → [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | yes |  | Payroll Concept |
| `hr_department_id` | Payroll Department | numeric(10,0) | → [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  | Payroll Department |
| `hr_employee_id` | Payroll Employee | numeric(10,0) | → [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) |  |  | Payroll Employee |
| `hr_job_id` | Payroll Job | numeric(10,0) | → [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  | Payroll Job |
| `hr_payroll_id` | Payroll | numeric(10,0) | → [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  | Payroll |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `isprinted` | Printed | character(1) |  |  | `Y` yes, `N` no | Indicates if this document / line is printed |
| `maxvalue` | Max Value | numeric(10,0) |  |  |  | Max Value |
| `minvalue` | Min Value | numeric(10,0) |  |  |  | Min Value |
| `qty` | Quantity | numeric |  |  |  | Quantity |
| `servicedate` | Service date | timestamp without time zone |  |  |  | Date service was provided |
| `textmsg` | Text Message | character varying(255) |  |  |  | Text Message |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  | yes |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `hr_attribute_uu` | HR_Attribute_UU | character varying(36) |  |  |  | HR_Attribute_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `hr_attribute.hr_attribute_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_attribute.hr_attribute_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 8 rows).

| table | columns |
|---|---|
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | hr_attribute.ad_rule_id → ad_rule.ad_rule_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_attribute.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | hr_attribute.hr_attribute_acct → c_validcombination.c_validcombination_id |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_attribute.hr_concept_id → hr_concept.hr_concept_id |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_attribute.hr_department_id → hr_department.hr_department_id |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_attribute.hr_employee_id → hr_employee.hr_employee_id |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_attribute.hr_job_id → hr_job.hr_job_id |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_attribute.hr_payroll_id → hr_payroll.hr_payroll_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_RULE ||--o{ HR_ATTRIBUTE : ""
  C_BPARTNER ||--o{ HR_ATTRIBUTE : ""
  C_VALIDCOMBINATION ||--o{ HR_ATTRIBUTE : ""
  HR_CONCEPT ||--o{ HR_ATTRIBUTE : ""
  HR_DEPARTMENT ||--o{ HR_ATTRIBUTE : ""
  HR_EMPLOYEE ||--o{ HR_ATTRIBUTE : ""
  HR_JOB ||--o{ HR_ATTRIBUTE : ""
  HR_PAYROLL ||--o{ HR_ATTRIBUTE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COLUMNTYPE` | `A` | Amount |
| `COLUMNTYPE` | `D` | Date |
| `COLUMNTYPE` | `Q` | Quantity |
| `COLUMNTYPE` | `T` | Text |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

35 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_attribute.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
