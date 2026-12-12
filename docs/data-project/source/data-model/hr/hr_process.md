---
title: "HR_PROCESS"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5fd44b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_PROCESS

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Process`, access level 3 - Client - Org.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `hr_job_id` | Payroll Job | numeric(10,0) | → [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  | Payroll Job |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  | Document type or rules |
| `c_payselection_id` | Payment Selection | numeric(10,0) | → [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) |  |  | Payment Selection |
| `hr_process_id` | Payroll Process | numeric(10,0) | PK | yes |  | Payroll Process; default `(- (1)::numeric)` |
| `hr_employee_id` | Payroll Employee | numeric(10,0) | → [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) |  |  | Payroll Employee |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `c_doctypetarget_id` | Target Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) | yes |  | Target document type for conversing documents |
| `columnsql` | Column SQL | character varying(255) |  |  |  | Virtual Column (r/o) |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `docstatus` | Document Status | character varying(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |
| `documentno` | Document No | character varying(90) |  |  |  | Document sequence number of the document |
| `hr_department_id` | Payroll Department | numeric(10,0) | → [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  | Payroll Department |
| `hr_payroll_id` | Payroll | numeric(10,0) | → [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | yes |  | Payroll |
| `hr_period_id` | Payroll Period | numeric(10,0) | → [HR_PERIOD](../../../source/data-model/hr/hr_period.md) |  |  | Payroll Period |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  | Workflow or combination of tasks |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `reversal_id` | Reversal ID | numeric(10,0) | → [HR_PROCESS](../../../source/data-model/hr/hr_process.md) |  |  | ID of document reversal |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `hr_process_uu` | HR_Process_UU | character varying(36) |  |  |  | HR_Process_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `hr_process.hr_process_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_process.hr_process_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 12 rows).

| table | columns |
|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | hr_process.ad_printformat_id → ad_printformat.ad_printformat_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | hr_process.ad_workflow_id → ad_workflow.ad_workflow_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | hr_process.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | hr_process.c_charge_id → c_charge.c_charge_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | hr_process.c_doctype_id → c_doctype.c_doctype_id |
| [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | hr_process.c_payselection_id → c_payselection.c_payselection_id |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_process.hr_department_id → hr_department.hr_department_id |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_process.hr_employee_id → hr_employee.hr_employee_id |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_process.hr_job_id → hr_job.hr_job_id |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_process.hr_payroll_id → hr_payroll.hr_payroll_id |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_process.hr_period_id → hr_period.hr_period_id |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.reversal_id → hr_process.hr_process_id |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

57 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_process.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
