---
title: "A_DEPRECIATION_EXP"
order: 31
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d93d92
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_DEPRECIATION_EXP

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Exp`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_depreciation_exp_id` | numeric(10,0) | PK | yes | A_Depreciation_Exp_ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_entry_type` | character varying(3) |  | yes | Entry Type |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `expense` | numeric |  | yes | Expense |  |  |  |
| `isdepreciated` | character(1) |  | yes | Depreciate |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `description` | character varying(255) |  | yes | Description |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `a_period` | numeric(10,0) |  | yes | Asset Period |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_depreciation_exp_uu` | character varying(36) |  |  | A_Depreciation_Exp_UU |  |  |  |
| `dr_account_id` | numeric(10,0) |  |  | Account (debit) | [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  |
| `cr_account_id` | numeric(10,0) |  |  | Account (credit) | [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  |
| `expense_f` | numeric |  | yes | Expense (fiscal) |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `a_asset_cost` | numeric |  |  | Asset Cost |  |  |  |
| `a_accumulated_depr` | numeric |  |  | Accumulated Depreciation |  |  |  |
| `a_accumulated_depr_f` | numeric |  |  | Accumulated Depreciation (fiscal) |  |  |  |
| `uselifemonths` | numeric(10,0) |  |  | Usable Life - Months |  |  |  |
| `uselifemonths_f` | numeric(10,0) |  |  | Use Life - Months (fiscal) |  |  |  |
| `a_asset_remaining` | numeric |  |  | Remaining Amt |  |  |  |
| `a_asset_remaining_f` | numeric |  |  | Remaining Amt (fiscal) |  |  |  |
| `a_asset_cost_delta` | numeric |  | yes | Delta Asset Cost |  |  |  |
| `a_accumulated_depr_delta` | numeric |  | yes | Accumulated Depreciation (delta) |  |  |  |
| `a_accumulated_depr_f_delta` | numeric |  | yes | Accumulated Depreciation - fiscal (delta) |  |  |  |
| `a_asset_addition_id` | numeric(10,0) |  |  | Asset Addition | [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) |  |  |
| `a_asset_disposed_id` | numeric(10,0) |  |  | Asset Disposed | [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) |  |  |
| `a_depreciation_entry_id` | numeric(10,0) |  |  | Depreciation Entry | [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) |  |  |
| `a_account_number_acct` | numeric(10,0) |  |  | A_Account_Number_Acct |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  |  | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_exp.a_depreciation_exp_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_exp.a_depreciation_exp_isdepreciated_check` | `isdepreciated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_exp.a_depreciation_exp_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_depreciation_exp.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_depreciation_exp.a_asset_addition_id → a_asset_addition.a_asset_addition_id | NO ACTION |
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | a_depreciation_exp.a_asset_disposed_id → a_asset_disposed.a_asset_disposed_id | NO ACTION |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | a_depreciation_exp.a_depreciation_entry_id → a_depreciation_entry.a_depreciation_entry_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_depreciation_exp.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_depreciation_exp.a_account_number_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_DEPRECIATION_EXP : ""
  A_ASSET_ADDITION ||--o{ A_DEPRECIATION_EXP : ""
  A_ASSET_DISPOSED ||--o{ A_DEPRECIATION_EXP : ""
  A_DEPRECIATION_ENTRY ||--o{ A_DEPRECIATION_EXP : ""
  C_ACCTSCHEMA ||--o{ A_DEPRECIATION_EXP : ""
  C_VALIDCOMBINATION ||--o{ A_DEPRECIATION_EXP : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 7 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update, delete |  |  |

## Schema history

44 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.a_depreciation_exp.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
