---
title: "C_BANKACCOUNT_ACCT"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c76b91
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKACCOUNT_ACCT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankAccount_Acct`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_bankaccount_id` | Bank Account | numeric(10,0) | PK → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | yes | Account at the Bank |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | PK → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `b_intransit_acct` | Bank In Transit | numeric(10,0) |  | yes | Bank In Transit Account |
| `b_asset_acct` | Bank Asset | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | yes | Bank Asset Account |
| `b_expense_acct` |  | numeric(10,0) |  |  |  |
| `b_interestrev_acct` | Bank Interest Revenue | numeric(10,0) |  | yes | Bank Interest Revenue Account |
| `b_interestexp_acct` | Bank Interest Expense | numeric(10,0) |  | yes | Bank Interest Expense Account |
| `b_unidentified_acct` |  | numeric(10,0) |  |  |  |
| `b_unallocatedcash_acct` | Unallocated Cash | numeric(10,0) |  | yes | Unallocated Cash Clearing Account |
| `b_paymentselect_acct` | Payment Selection | numeric(10,0) |  | yes | AP Payment Selection Clearing Account |
| `b_settlementgain_acct` |  | numeric(10,0) |  |  |  |
| `b_settlementloss_acct` |  | numeric(10,0) |  |  |  |
| `b_revaluationgain_acct` |  | numeric(10,0) |  |  |  |
| `b_revaluationloss_acct` |  | numeric(10,0) |  |  |  |
| `c_bankaccount_acct_uu` | C_BankAccount_Acct_UU | character varying(36) |  |  | C_BankAccount_Acct_UU; default `NULL::character varying` |

values is given for 1 of 22 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_bankaccount_acct.c_bankaccount_acct_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_bankaccount_acct.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_bankaccount_acct.c_bankaccount_id → c_bankaccount.c_bankaccount_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_bankaccount_acct.b_asset_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_BANKACCOUNT_ACCT : ""
  C_BANKACCOUNT ||--o{ C_BANKACCOUNT_ACCT : ""
  C_VALIDCOMBINATION ||--o{ C_BANKACCOUNT_ACCT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, insert, update |  |  |
| component | `org.adempiere.base` | read |  |  |

## Schema history

33 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bankaccount_acct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
