---
title: "HR_CONCEPT_ACCT"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7e1f55
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# HR_CONCEPT_ACCT

Area [HR](../../../source/data-model/hr/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_HR_Concept_Acct`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  | Business Partner Group |
| `isbalancing` | Balancing | character(1) |  |  | `Y` yes, `N` no | All transactions within an element value must balance (e.g. cost centers) |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) (code) |  |  | User defined list element #2 |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `hr_concept_acct_id` | Payroll Concept Account | numeric(10,0) | PK | yes |  | Payroll Concept Account |
| `hr_concept_id` | Payroll Concept | numeric(10,0) | → [HR_CONCEPT](../../../source/data-model/hr/hr_concept.md) | yes |  | Payroll Concept |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `hr_revenue_acct` | Payroll Revenue Account | numeric(10,0) |  | yes |  | Payroll Revenue Account |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `hr_expense_acct` | Payroll Expense Account | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | yes |  | Payroll Expense Account |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes |  | Rules for accounting |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `hr_concept_acct_uu` | HR_Concept_Acct_UU | character varying(36) |  |  |  | HR_Concept_Acct_UU; default `NULL::character varying` |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.hr_concept_acct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
