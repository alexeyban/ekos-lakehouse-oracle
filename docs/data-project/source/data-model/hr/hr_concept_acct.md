---
title: "HR_CONCEPT_ACCT"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a1b84e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# HR_CONCEPT_ACCT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Concept_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bp_group_id` | numeric(10,0) |  |  | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `isbalancing` | character(1) |  |  | Balancing |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `hr_concept_acct_id` | numeric(10,0) | PK | yes | Payroll Concept Account |  |  |  |
| `hr_concept_id` | numeric(10,0) |  | yes | Payroll Concept | [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `hr_revenue_acct` | numeric(10,0) |  | yes | Payroll Revenue Account |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `hr_expense_acct` | numeric(10,0) |  | yes | Payroll Expense Account |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `hr_concept_acct_uu` | character varying(36) |  |  | HR_Concept_Acct_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `hr_concept_acct.hr_concept_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `hr_concept_acct.hr_concept_acct_isbalancing_check` | `isbalancing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | hr_concept_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | hr_concept_acct.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | hr_concept_acct.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | hr_concept_acct.hr_expense_acct → c_validcombination.c_validcombination_id | NO ACTION |
| [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | hr_concept_acct.hr_concept_id → hr_concept.hr_concept_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ HR_CONCEPT_ACCT : ""
  C_BP_GROUP ||--o{ HR_CONCEPT_ACCT : ""
  C_ELEMENTVALUE ||--o{ HR_CONCEPT_ACCT : ""
  C_VALIDCOMBINATION ||--o{ HR_CONCEPT_ACCT : ""
  HR_CONCEPT ||--o{ HR_CONCEPT_ACCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.hr_concept_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
