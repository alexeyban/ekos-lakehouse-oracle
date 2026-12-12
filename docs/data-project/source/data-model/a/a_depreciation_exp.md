---
title: "A_DEPRECIATION_EXP"
order: 31
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4b013f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_DEPRECIATION_EXP

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Exp`, access level 3 - Client - Org.

## Columns

38 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_depreciation_exp_id` | A_Depreciation_Exp_ID | numeric(10,0) | PK | yes |  | A_Depreciation_Exp_ID |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_entry_type` | Entry Type | character varying(3) |  | yes | `DEP` Depreciation, `DIS` Disposals, `FOR` Forecasts, [3 more](#codes) | Entry Type |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `dateacct` | Account Date | timestamp without time zone |  |  |  | Accounting Date |
| `expense` | Expense | numeric |  | yes |  | Expense; default `(0)::numeric` |
| `isdepreciated` | Depreciate | character(1) |  | yes | `Y` yes, `N` no | The asset will be depreciated |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `postingtype` | Posting Type | character(1) |  |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::bpchar` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `description` | Description | character varying(255) |  | yes |  | Optional short description of the record |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `a_period` | Asset Period | numeric(10,0) |  | yes |  | Asset Period |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes |  | Asset used internally or by customers |
| `a_depreciation_exp_uu` | A_Depreciation_Exp_UU | character varying(36) |  |  |  | A_Depreciation_Exp_UU; default `NULL::character varying` |
| `dr_account_id` | Account (debit) | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) (code) |  |  | Account used; default `NULL::numeric` |
| `cr_account_id` | Account (credit) | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) (code) |  |  | Account used; default `NULL::numeric` |
| `expense_f` | Expense (fiscal) | numeric |  | yes |  | Expense (fiscal); default `(0)::numeric` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `a_asset_cost` | Asset Cost | numeric |  |  |  | Asset Cost |
| `a_accumulated_depr` | Accumulated Depreciation | numeric |  |  |  | Accumulated Depreciation |
| `a_accumulated_depr_f` | Accumulated Depreciation (fiscal) | numeric |  |  |  | Accumulated Depreciation (fiscal) |
| `uselifemonths` | Usable Life - Months | numeric(10,0) |  |  |  | Months of the usable life of the asset; default `NULL::numeric` |
| `uselifemonths_f` | Use Life - Months (fiscal) | numeric(10,0) |  |  |  | Use Life - Months (fiscal); default `NULL::numeric` |
| `a_asset_remaining` | Remaining Amt | numeric |  |  |  | Remaining Amt |
| `a_asset_remaining_f` | Remaining Amt (fiscal) | numeric |  |  |  | Remaining Amt (fiscal) |
| `a_asset_cost_delta` | Delta Asset Cost | numeric |  | yes |  | Delta Asset Cost; default `(0)::numeric` |
| `a_accumulated_depr_delta` | Accumulated Depreciation (delta) | numeric |  | yes |  | Accumulated Depreciation (delta); default `(0)::numeric` |
| `a_accumulated_depr_f_delta` | Accumulated Depreciation - fiscal (delta) | numeric |  | yes |  | Accumulated Depreciation - fiscal (delta); default `(0)::numeric` |
| `a_asset_addition_id` | Asset Addition | numeric(10,0) | → [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) |  |  | Asset Addition; default `NULL::numeric` |
| `a_asset_disposed_id` | Asset Disposed | numeric(10,0) | → [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) |  |  | Asset Disposed; default `NULL::numeric` |
| `a_depreciation_entry_id` | Depreciation Entry | numeric(10,0) | → [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) |  |  | Depreciation Entry; default `NULL::numeric` |
| `a_account_number_acct` | A_Account_Number_Acct | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  | A_Account_Number_Acct; ⚠️ may hold personal data (bank account); default `NULL::numeric` |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  | Rules for accounting; default `NULL::numeric` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_ENTRY_TYPE` | `DEP` | Depreciation |
| `A_ENTRY_TYPE` | `DIS` | Disposals |
| `A_ENTRY_TYPE` | `FOR` | Forecasts |
| `A_ENTRY_TYPE` | `NEW` | New |
| `A_ENTRY_TYPE` | `SPL` | Splits |
| `A_ENTRY_TYPE` | `TRN` | Transfers |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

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

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_depreciation_exp.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
