---
title: "HR_CONCEPT"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.715460
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_CONCEPT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Concept`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `accountsign` | character(1) |  |  | Account Sign |  |  |  |
| `isreadwrite` | character(1) |  |  | Read Write |  |  |  |
| `isreceipt` | character(1) |  |  | Receipt |  |  |  |
| `ispaid` | character(1) |  |  | Paid |  |  |  |
| `value` | character varying(40) |  |  | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `hr_concept_category_id` | numeric(10,0) |  |  | Payroll Concept Category | [HR_CONCEPT_CATEGORY](../../../source/data-model/hr/hr_concept_category.md) |  |  |
| `hr_concept_id` | numeric(10,0) | PK | yes | Payroll Concept |  |  |  |
| `hr_department_id` | numeric(10,0) |  |  | Payroll Department | [HR_DEPARTMENT](../../../source/data-model/hr/hr_department.md) |  |  |
| `hr_job_id` | numeric(10,0) |  |  | Payroll Job | [HR_JOB](../../../source/data-model/hr/hr_job.md) |  |  |
| `hr_payroll_id` | numeric(10,0) |  |  | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `isemployee` | character(1) |  |  | Employee |  |  |  |
| `isprinted` | character(1) |  |  | Printed |  |  |  |
| `isregistered` | character(1) |  |  | Registered |  |  |  |
| `type` | character(1) |  | yes | Type |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `validfrom` | timestamp without time zone |  |  | Valid from |  |  |  |
| `validto` | timestamp without time zone |  |  | Valid to |  |  |  |
| `isdefault` | character(1) |  |  | Default |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `columntype` | character(1) |  | yes | Column Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `hr_concept_uu` | character varying(36) |  |  | HR_Concept_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.hr_concept.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
