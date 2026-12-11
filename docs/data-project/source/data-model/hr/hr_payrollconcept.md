---
title: "HR_PAYROLLCONCEPT"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.42ae30
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_PAYROLLCONCEPT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_PayrollConcept`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `name` | character varying(60) |  |  | Name |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_rule_id` | numeric(10,0) |  |  | Rule | [AD_RULE](../../../source/data-model/ad/ad_rule.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `hr_concept_id` | numeric(10,0) |  | yes | Payroll Concept | [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) |  |  |
| `hr_payrollconcept_id` | numeric(10,0) | PK | yes | Payroll Concept |  |  |  |
| `hr_payroll_id` | numeric(10,0) |  | yes | Payroll | [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isdisplayed` | character(1) |  |  | Displayed |  |  |  |
| `isinclude` | character(1) |  |  | Included |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `hr_payrollconcept_uu` | character varying(36) |  |  | HR_PayrollConcept_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_payrollconcept.hr_payrollconcept_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_payrollconcept.hr_payrollconcept_isdisplayed_check` | `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_payrollconcept.hr_payrollconcept_isinclude_check` | `isinclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_payrollconcept.hr_payrollconcept_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | hr_payrollconcept.ad_rule_id → ad_rule.ad_rule_id | NO ACTION |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_payrollconcept.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_payrollconcept.hr_payroll_id → hr_payroll.hr_payroll_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_RULE ||--o{ HR_PAYROLLCONCEPT : ""
  HR_CONCEPT ||--o{ HR_PAYROLLCONCEPT : ""
  HR_PAYROLL ||--o{ HR_PAYROLLCONCEPT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HR_PAYROLLCONCEPT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

## Notes

<!-- ekos:manual id="table.hr_payrollconcept.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
