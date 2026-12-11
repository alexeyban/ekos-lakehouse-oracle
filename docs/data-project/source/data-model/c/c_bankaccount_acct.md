---
title: "C_BANKACCOUNT_ACCT"
order: 18
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1b2959
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKACCOUNT_ACCT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankAccount_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bankaccount_id` | numeric(10,0) | PK | yes | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `c_acctschema_id` | numeric(10,0) | PK | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `b_intransit_acct` | numeric(10,0) |  | yes | Bank In Transit |  |  |  |
| `b_asset_acct` | numeric(10,0) |  | yes | Bank Asset |  |  |  |
| `b_expense_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_interestrev_acct` | numeric(10,0) |  | yes | Bank Interest Revenue |  |  |  |
| `b_interestexp_acct` | numeric(10,0) |  | yes | Bank Interest Expense |  |  |  |
| `b_unidentified_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_unallocatedcash_acct` | numeric(10,0) |  | yes | Unallocated Cash |  |  |  |
| `b_paymentselect_acct` | numeric(10,0) |  | yes | Payment Selection |  |  |  |
| `b_settlementgain_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_settlementloss_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_revaluationgain_acct` | numeric(10,0) |  |  |  |  |  |  |
| `b_revaluationloss_acct` | numeric(10,0) |  |  |  |  |  |  |
| `c_bankaccount_acct_uu` | character varying(36) |  |  | C_BankAccount_Acct_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_bankaccount_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
