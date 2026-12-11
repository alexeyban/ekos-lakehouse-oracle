---
title: "HR_PROCESS"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d63a58
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_PROCESS

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Process`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `hr_job_id` | numeric(10,0) |  |  | Payroll Job | [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_payselection_id` | numeric(10,0) |  |  | Payment Selection | [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) |  |  |
| `hr_process_id` | numeric(10,0) | PK | yes | Payroll Process |  |  |  |
| `hr_employee_id` | numeric(10,0) |  |  | Payroll Employee | [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `c_doctypetarget_id` | numeric(10,0) |  | yes | Target Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `columnsql` | character varying(255) |  |  | Column SQL |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `documentno` | character varying(90) |  |  | Document No |  |  |  |
| `hr_department_id` | numeric(10,0) |  |  | Payroll Department | [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  |
| `hr_payroll_id` | numeric(10,0) |  | yes | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `hr_period_id` | numeric(10,0) |  |  | Payroll Period | [HR_PERIOD](../../../source/data-model/hr/hr_period.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [HR_PROCESS](../../../source/data-model/hr/hr_process.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `hr_process_uu` | character varying(36) |  |  | HR_Process_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_process.hr_process_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_process.hr_process_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | hr_process.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | hr_process.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_process.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | hr_process.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | hr_process.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | hr_process.c_payselection_id → c_payselection.c_payselection_id | NO ACTION |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_process.hr_department_id → hr_department.hr_department_id | NO ACTION |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_process.hr_employee_id → hr_employee.hr_employee_id | NO ACTION |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_process.hr_job_id → hr_job.hr_job_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_process.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_process.hr_period_id → hr_period.hr_period_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.reversal_id → hr_process.hr_process_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.hr_process_id → hr_process.hr_process_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.reversal_id → hr_process.hr_process_id | NO ACTION |
| `I_HR_MOVEMENT` | i_hr_movement.hr_process_id → hr_process.hr_process_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTFORMAT ||--o{ HR_PROCESS : ""
  AD_WORKFLOW ||--o{ HR_PROCESS : ""
  C_BPARTNER ||--o{ HR_PROCESS : ""
  C_CHARGE ||--o{ HR_PROCESS : ""
  C_DOCTYPE ||--o{ HR_PROCESS : ""
  C_PAYSELECTION ||--o{ HR_PROCESS : ""
  HR_DEPARTMENT ||--o{ HR_PROCESS : ""
  HR_EMPLOYEE ||--o{ HR_PROCESS : ""
  HR_JOB ||--o{ HR_PROCESS : ""
  HR_PAYROLL ||--o{ HR_PROCESS : ""
  HR_PERIOD ||--o{ HR_PROCESS : ""
  HR_PROCESS ||--o{ HR_MOVEMENT : ""
  HR_PROCESS ||--o{ HR_PROCESS : ""
  HR_PROCESS ||--o{ I_HR_MOVEMENT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

57 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.hr_process.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
