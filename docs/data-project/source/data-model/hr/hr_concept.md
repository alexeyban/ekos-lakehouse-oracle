---
title: "HR_CONCEPT"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7a0e8e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_CONCEPT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Concept`, access level 7 - System - Client - Org.

## Columns

30 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `accountsign` | Account Sign | character(1) |  |  | `C` Credit, `D` Debit, `N` Natural | Indicates the Natural Sign of the Account as a Debit or Credit |
| `isreadwrite` | Read Write | character(1) |  |  | `Y` yes, `N` no | Field is read / write |
| `isreceipt` | Receipt | character(1) |  |  | `Y` yes, `N` no | This is a sales transaction (receipt) |
| `ispaid` | Paid | character(1) |  |  | `Y` yes, `N` no | The document is fully paid |
| `value` | Search Key | character varying(40) |  |  |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `hr_concept_category_id` | Payroll Concept Category | numeric(10,0) | → [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) |  |  | Payroll Concept Category |
| `hr_concept_id` | Payroll Concept | numeric(10,0) | PK | yes |  | Payroll Concept |
| `hr_department_id` | Payroll Department | numeric(10,0) | → [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  | Payroll Department |
| `hr_job_id` | Payroll Job | numeric(10,0) | → [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  | Payroll Job |
| `hr_payroll_id` | Payroll | numeric(10,0) | → [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  | Payroll |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `isemployee` | Employee | character(1) |  |  | `Y` yes, `N` no | Indicates if  this Business Partner is an employee |
| `isprinted` | Printed | character(1) |  |  | `Y` yes, `N` no | Indicates if this document / line is printed |
| `isregistered` | Registered | character(1) |  |  | `Y` yes, `N` no | The application is registered. |
| `type` | Type | character(1) |  | yes | `C` Concept, `E` Rule Engine, `I` Information, [1 more](#codes) | Type of Validation (SQL, Java Script, Java Language) |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `isdefault` | Default | character(1) |  |  | `Y` yes, `N` no | Default value |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `columntype` | Column Type | character(1) |  | yes | `A` Amount, `D` Date, `Q` Quantity, [1 more](#codes) | Column Type |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation; default `NULL::numeric` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `hr_concept_uu` | HR_Concept_UU | character varying(36) |  |  |  | HR_Concept_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `hr_concept.hr_concept_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_isemployee_check` | `isemployee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_ispaid_check` | `ispaid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_isreadwrite_check` | `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_isreceipt_check` | `isreceipt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept.hr_concept_isregistered_check` | `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | hr_concept.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) | hr_concept.hr_concept_category_id → hr_concept_category.hr_concept_category_id | NO ACTION |
| [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) | hr_concept.hr_department_id → hr_department.hr_department_id | NO ACTION |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_concept.hr_job_id → hr_job.hr_job_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_concept.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| [HR_CONCEPT_ACCT](../../../source/data-model/hr/hr_concept_acct.md) | hr_concept_acct.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| [HR_PAYROLLCONCEPT](../../../source/data-model/hr/hr_payrollconcept.md) | hr_payrollconcept.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| `I_HR_MOVEMENT` | i_hr_movement.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |

```mermaid
erDiagram
  AD_REFERENCE ||--o{ HR_CONCEPT : ""
  HR_CONCEPT ||--o{ HR_ATTRIBUTE : ""
  HR_CONCEPT ||--o{ HR_CONCEPT_ACCT : ""
  HR_CONCEPT ||--o{ HR_MOVEMENT : ""
  HR_CONCEPT ||--o{ HR_PAYROLLCONCEPT : ""
  HR_CONCEPT ||--o{ I_HR_MOVEMENT : ""
  HR_CONCEPT_CATEGORY ||--o{ HR_CONCEPT : ""
  HR_DEPARTMENT ||--o{ HR_CONCEPT : ""
  HR_JOB ||--o{ HR_CONCEPT : ""
  HR_PAYROLL ||--o{ HR_CONCEPT : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCOUNTSIGN` | `C` | Credit |
| `ACCOUNTSIGN` | `D` | Debit |
| `ACCOUNTSIGN` | `N` | Natural |
| `COLUMNTYPE` | `A` | Amount |
| `COLUMNTYPE` | `D` | Date |
| `COLUMNTYPE` | `Q` | Quantity |
| `COLUMNTYPE` | `T` | Text |
| `TYPE` | `C` | Concept |
| `TYPE` | `E` | Rule Engine |
| `TYPE` | `I` | Information |
| `TYPE` | `R` | Reference |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_concept.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
