---
title: "HR_ATTRIBUTE"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.763283
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_ATTRIBUTE

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Attribute`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_rule_id` | numeric(10,0) |  |  | Rule | [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  |
| `amount` | numeric |  |  | Amount |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `columntype` | character(1) |  |  | Column Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `hr_attribute_acct` | numeric(10,0) |  |  | Payroll Attribute Account |  |  |  |
| `hr_attribute_id` | numeric(10,0) | PK | yes | Payroll Employee Attribute |  |  |  |
| `hr_concept_id` | numeric(10,0) |  | yes | Payroll Concept | [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) |  |  |
| `hr_department_id` | numeric(10,0) |  |  | Payroll Department | [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  |
| `hr_employee_id` | numeric(10,0) |  |  | Payroll Employee | [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) |  |  |
| `hr_job_id` | numeric(10,0) |  |  | Payroll Job | [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  |
| `hr_payroll_id` | numeric(10,0) |  |  | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isprinted` | character(1) |  |  | Printed |  |  |  |
| `maxvalue` | numeric(10,0) |  |  | Max Value |  |  |  |
| `minvalue` | numeric(10,0) |  |  | Min Value |  |  |  |
| `qty` | numeric |  |  | Quantity |  |  |  |
| `servicedate` | timestamp without time zone |  |  | Service date |  |  |  |
| `textmsg` | character varying(255) |  |  | Text Message |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  | yes | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `hr_attribute_uu` | character varying(36) |  |  | HR_Attribute_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_attribute.hr_attribute_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_attribute.hr_attribute_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | hr_attribute.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_attribute.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | hr_attribute.hr_attribute_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_attribute.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_attribute.hr_department_id → hr_department.hr_department_id | NO ACTION |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_attribute.hr_employee_id → hr_employee.hr_employee_id | NO ACTION |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_attribute.hr_job_id → hr_job.hr_job_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_attribute.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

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

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

35 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.hr_attribute.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
