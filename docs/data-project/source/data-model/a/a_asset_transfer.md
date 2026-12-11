---
title: "A_ASSET_TRANSFER"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.08553f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_TRANSFER

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Transfer`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_acct_id` | numeric(10,0) |  |  | A_Asset_Acct_ID |  |  |  |
| `a_asset_transfer_id` | numeric(10,0) | PK | yes | A_Asset_Transfer_ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_accumdepreciation_acct` | numeric(10,0) |  |  | Accumulated Depreciation Account |  |  |  |
| `a_asset_acct_new` | character varying(22) |  |  |  |  |  |  |
| `a_depreciation_acct` | numeric(10,0) |  |  | Depreciation Account |  |  |  |
| `a_depreciation_acct_str` | character varying(40) |  |  | A_Depreciation_Acct_Str |  |  |  |
| `a_disposal_loss_new` | character varying(22) |  |  |  |  |  |  |
| `a_transfer_balance_is` | character(1) |  | yes | A_Transfer_Balance_IS |  |  |  |
| `a_transfer_balance` | character(1) |  | yes | A_Transfer_Balance |  |  |  |
| `a_split_percent` | numeric |  | yes | Split Percent |  |  |  |
| `a_period_start` | numeric(10,0) |  | yes | A_Period_Start |  |  |  |
| `a_period_end` | numeric(10,0) |  | yes | A_Period_End |  |  |  |
| `a_disposal_revenue_str` | character varying(40) |  |  | Disposal Revenue Str |  |  |  |
| `a_disposal_revenue_new` | character varying(22) |  |  |  |  |  |  |
| `a_disposal_revenue` | numeric(10,0) |  |  | Disposal Revenue |  |  |  |
| `a_disposal_loss_str` | character varying(40) |  |  | Disposal Loss Str |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `a_disposal_loss` | numeric(10,0) |  |  | Loss on Disposal |  |  |  |
| `a_depreciation_acct_new` | character varying(22) |  |  |  |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_asset_acct_str` | character varying(40) |  |  | A_Asset_Acct_Str |  |  |  |
| `a_accumdepreciation_acct_new` | character varying(22) |  |  |  |  |  |  |
| `a_accumdepreciation_acct_str` | character varying(40) |  |  | Old Asset Cost Acct |  |  |  |
| `a_asset_acct` | numeric(10,0) |  |  | Asset Acct |  |  |  |
| `a_asset_transfer_uu` | character varying(36) |  |  | A_Asset_Transfer_UU |  |  |  |
| `a_accumdepreciation_new_acct` | numeric(10,0) |  | yes | Accumulated Depreciation Account (new) |  |  |  |
| `a_depreciation_new_acct` | numeric(10,0) |  | yes | Depreciation Acct (new) |  |  |  |
| `a_disposal_loss_acct` | numeric(10,0) |  |  | Disposal Loss Acct |  |  |  |
| `a_disposal_revenue_new_acct` | numeric(10,0) |  | yes | Disposal Revenue Acct (new) |  |  |  |
| `a_disposal_revenue_acct` | numeric(10,0) |  |  | Disposal Revenue Acct |  |  |  |
| `a_disposal_loss_new_acct` | numeric(10,0) |  | yes | Disposal Loss Acct (new) |  |  |  |
| `a_asset_new_acct` | numeric(10,0) |  | yes | Asset Acct (new) |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `posted` | character(1) |  |  | Posted |  |  |  |
| `a_capvsexp` | character varying(3) |  | yes | Capital/Expense |  |  |  |
| `a_accumulated_depr_f` | numeric |  |  | Accumulated Depreciation (fiscal) |  |  |  |
| `documentno` | character varying(30) |  |  | Document No |  |  |  |
| `datedoc` | timestamp without time zone |  |  | Document Date |  |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_transfer.a_asset_transfer_a_transfer_balance_check` | `a_transfer_balance = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_transfer.a_asset_transfer_a_transfer_balance_is_check` | `a_transfer_balance_is = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_transfer.a_asset_transfer_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_transfer.a_asset_transfer_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_transfer.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_transfer.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | a_asset_transfer.c_period_id → c_period.c_period_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_asset_transfer.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_TRANSFER : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_TRANSFER : ""
  C_PERIOD ||--o{ A_ASSET_TRANSFER : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_TRANSFER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

80 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.a_asset_transfer.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
