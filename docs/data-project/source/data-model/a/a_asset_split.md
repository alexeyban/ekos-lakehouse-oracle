---
title: "A_ASSET_SPLIT"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b5b4cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_SPLIT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Split`, access level 7 - System - Client - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_split_id` | Asset Split | numeric(10,0) | PK | yes |  | Asset Split |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_amount_split` | Amount Split | numeric |  |  |  | Amount Split |
| `a_asset_acct_id` | A_Asset_Acct_ID | numeric(10,0) |  | yes |  | A_Asset_Acct_ID |
| `a_percent_original` | Original Percent | numeric |  |  |  | Original Percent |
| `a_qty_current` | Current Qty | numeric |  | yes |  | Current Qty |
| `a_split_type` | Split Type | character varying(3) |  | yes | `AMT` Amount, `PER` Percentage, `QTY` Quantity | Split Type |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes |  | Period of the Calendar |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `processing` | Process Now | character(1) |  | yes | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `a_transfer_balance_is` | A_Transfer_Balance_IS | character(1) |  | yes | `Y` yes, `N` no | A_Transfer_Balance_IS |
| `a_qty_split` | Qty. Split | numeric |  |  |  | Qty. Split |
| `a_percent_split` | A_Percent_Split | numeric |  |  |  | A_Percent_Split |
| `a_depreciation_workfile_id` | A_Depreciation_Workfile_ID | numeric(10,0) |  | yes |  | A_Depreciation_Workfile_ID |
| `a_asset_cost` | Asset Cost | numeric |  |  |  | Asset Cost |
| `a_asset_id` | Asset | numeric(10,0) |  | yes |  | Asset used internally or by customers |
| `a_asset_id_to` | To Asset ID | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  | To Asset ID |
| `a_asset_split_uu` | A_Asset_Split_UU | character varying(36) |  |  |  | A_Asset_Split_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `a_asset_split.a_asset_split_a_transfer_balance_is_check` | `a_transfer_balance_is = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_split.a_asset_split_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_split.a_asset_split_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_split.a_asset_id_to → a_asset.a_asset_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_asset_split.c_period_id → c_period.c_period_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_SPLIT : ""
  C_PERIOD ||--o{ A_ASSET_SPLIT : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_SPLIT_TYPE` | `AMT` | Amount |
| `A_SPLIT_TYPE` | `PER` | Percentage |
| `A_SPLIT_TYPE` | `QTY` | Quantity |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_SPLIT_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_SPLIT_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_SPLIT_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_SPLIT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-06-13T17:16 | i7.1z | `modify_column` | a_asset_id_to | IDEMPIERE-4334 |
| 2020-06-13T17:16 | i7.1z | `add_constraint` |  | IDEMPIERE-4334 |
| 2020-06-13T17:16 | i7.1z | `add_constraint` |  | IDEMPIERE-4334 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_split.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
