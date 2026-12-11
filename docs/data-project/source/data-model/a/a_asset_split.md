---
title: "A_ASSET_SPLIT"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.18313e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_SPLIT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Split`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_split_id` | numeric(10,0) | PK | yes | Asset Split |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_amount_split` | numeric |  |  | Amount Split |  |  |  |
| `a_asset_acct_id` | numeric(10,0) |  | yes | A_Asset_Acct_ID |  |  |  |
| `a_percent_original` | numeric |  |  | Original Percent |  |  |  |
| `a_qty_current` | numeric |  | yes | Current Qty |  |  |  |
| `a_split_type` | character varying(3) |  | yes | Split Type |  |  |  |
| `c_period_id` | numeric(10,0) |  | yes | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `a_transfer_balance_is` | character(1) |  | yes | A_Transfer_Balance_IS |  |  |  |
| `a_qty_split` | numeric |  |  | Qty. Split |  |  |  |
| `a_percent_split` | numeric |  |  | A_Percent_Split |  |  |  |
| `a_depreciation_workfile_id` | numeric(10,0) |  | yes | A_Depreciation_Workfile_ID |  |  |  |
| `a_asset_cost` | numeric |  |  | Asset Cost |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset |  |  |  |
| `a_asset_id_to` | numeric(10,0) |  |  | To Asset ID |  |  |  |
| `a_asset_split_uu` | character varying(36) |  |  | A_Asset_Split_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.a_asset_split.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
