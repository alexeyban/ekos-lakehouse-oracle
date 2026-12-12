---
title: "C_BP_GROUP_ACCT"
order: 33
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.713a71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BP_GROUP_ACCT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_Group_Acct`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | PK → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | PK → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | yes | Business Partner Group |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_receivable_acct` | Customer Receivables | numeric(10,0) |  | yes | Account for Customer Receivables |
| `c_prepayment_acct` | Customer Prepayment | numeric(10,0) |  | yes | Account for customer prepayments |
| `v_liability_acct` | Vendor Liability | numeric(10,0) |  | yes | Account for Vendor Liability |
| `v_liability_services_acct` | Vendor Service Liability | numeric(10,0) |  |  | Account for Vendor Service Liability |
| `v_prepayment_acct` | Vendor Prepayment | numeric(10,0) |  | yes | Account for Vendor Prepayments |
| `paydiscount_exp_acct` | Payment Discount Expense | numeric(10,0) |  | yes | Payment Discount Expense Account |
| `paydiscount_rev_acct` | Payment Discount Revenue | numeric(10,0) |  | yes | Payment Discount Revenue Account |
| `writeoff_acct` | Write-off | numeric(10,0) |  | yes | Account for Receivables write-off |
| `notinvoicedreceipts_acct` | Not-invoiced Receipts | numeric(10,0) |  | yes | Account for not-invoiced Material Receipts |
| `unearnedrevenue_acct` | Unearned Revenue | numeric(10,0) |  |  | Account for unearned revenue |
| `notinvoicedrevenue_acct` |  | numeric(10,0) |  |  |  |
| `notinvoicedreceivables_acct` |  | numeric(10,0) |  |  |  |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `c_receivable_services_acct` | Receivable Services | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  | Customer Accounts Receivables Services Account |
| `c_bp_group_acct_uu` | C_BP_Group_Acct_UU | character varying(36) |  |  | C_BP_Group_Acct_UU; default `NULL::character varying` |

values is given for 2 of 24 rows only: `isactive` (`Y` yes, `N` no); `processing` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_bp_group_acct.c_bp_group_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_bp_group_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_bp_group_acct.c_bp_group_id → c_bp_group.c_bp_group_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_bp_group_acct.c_receivable_services_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_BP_GROUP_ACCT : ""
  C_BP_GROUP ||--o{ C_BP_GROUP_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BP_GROUP_ACCT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

43 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_Receivable_Services_Acct.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bp_group_acct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
