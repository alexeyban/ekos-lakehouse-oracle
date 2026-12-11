---
title: "A_ASSET_CHANGE"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2d60f1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_CHANGE

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Change`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_change_id` | numeric(10,0) | PK | yes | A_Asset_Change_ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `changetype` | character varying(3) |  | yes | Change Type |  |  |  |
| `changedate` | timestamp without time zone |  |  | Change Date |  |  |  |
| `changeamt` | numeric |  |  | Change Amt |  |  |  |
| `uselifeyears` | numeric |  |  | Usable Life - Years |  |  |  |
| `uselifemonths` | numeric(10,0) |  |  | Usable Life - Months |  |  |  |
| `lifeuseunits` | numeric(10,0) |  |  | Life use |  |  |  |
| `assetdepreciationdate` | timestamp without time zone |  |  | Asset Depreciation Date |  |  |  |
| `a_asset_retirement_id` | numeric(10,0) |  |  | Asset Retirement |  |  |  |
| `a_asset_addition_id` | numeric(10,0) |  |  | Asset Addition |  |  |  |
| `serno` | character varying(40) |  |  | Serial No |  |  |  |
| `lot` | character varying(40) |  |  | Lot No |  |  |  |
| `versionno` | character varying(40) |  |  | Version No |  |  |  |
| `a_accumdepreciation_acct` | numeric(10,0) |  |  | Accumulated Depreciation Account |  |  |  |
| `a_asset_createdate` | timestamp without time zone |  |  | Create Date |  |  |  |
| `a_asset_spread_type` | character varying(10) |  |  |  |  |  |  |
| `a_depreciation_calc_type` | character varying(10) |  |  |  |  |  |  |
| `a_depreciation_manual_period` | character varying(2) |  |  | A_Depreciation_Manual_Period |  |  |  |
| `a_qty_original` | numeric |  |  | A_QTY_Original |  |  |  |
| `a_qty_current` | numeric |  |  | Current Qty |  |  |  |
| `a_period_start` | numeric(10,0) |  |  | A_Period_Start |  |  |  |
| `a_period_end` | numeric(10,0) |  |  | A_Period_End |  |  |  |
| `a_parent_asset_id` | numeric(10,0) |  |  | Parent Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_disposal_revenue` | character varying(22) |  |  |  |  |  |  |
| `a_disposal_loss` | character varying(22) |  |  |  |  |  |  |
| `a_depreciation_variable_perc` | numeric |  |  | Variable Percent |  |  |  |
| `a_depreciation_table_header_id` | numeric(10,0) |  |  | A_Depreciation_Table_Header_ID | [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  |  | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `assetvalueamt` | numeric |  | yes | Asset value |  |  |  |
| `assetservicedate` | timestamp without time zone |  |  | In Service Date |  |  |  |
| `assetmarketvalueamt` | numeric |  |  | Market value Amount |  |  |  |
| `assetdisposaldate` | timestamp without time zone |  |  | Asset Disposal Date |  |  |  |
| `assetbookvalueamt` | numeric |  |  | Asset Book Value Amt |  |  |  |
| `assetaccumdepreciationamt` | numeric |  |  | Asset Accum Depreciation Amt |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `isinposession` | character(1) |  |  | In Possession |  |  |  |
| `isfullydepreciated` | character(1) |  |  | Fully depreciated |  |  |  |
| `isdisposed` | character(1) |  |  | Disposed |  |  |  |
| `isdepreciated` | character(1) |  |  | Depreciate |  |  |  |
| `depreciationtype` | character varying(10) |  |  |  |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `useunits` | numeric(10,0) |  |  | Use units |  |  |  |
| `textdetails` | character varying(60) |  | yes | Details |  |  |  |
| `postingtype` | character varying(10) |  |  | Posting Type |  |  |  |
| `isowned` | character(1) |  |  | Owned |  |  |  |
| `conventiontype` | character varying(10) |  |  |  |  |  |  |
| `c_validcombination_id` | numeric(10,0) |  |  | Combination | [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  |
| `c_location_id` | numeric(10,0) |  |  | Address | [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  |  | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `a_split_percent` | numeric |  |  | Split Percent |  |  |  |
| `a_salvage_value` | numeric |  |  | Asset Salvage Value |  |  |  |
| `a_reval_depexp_offset` | numeric(10,0) |  |  | Revaluation Expense Offs |  |  |  |
| `a_reval_cost_offset_prior` | numeric(10,0) |  |  | Revaluation Cost Offset for Prior Year |  |  |  |
| `a_reval_cost_offset` | numeric(10,0) |  |  | Revaluation Cost Offset for Current Year |  |  |  |
| `a_reval_cal_method` | character varying(3) |  |  | A_Reval_Cal_Method |  |  |  |
| `a_reval_accumdep_offset_prior` | numeric(10,0) |  |  | Revaluation Accumulated Depreciation Offset for Prior Year |  |  |  |
| `a_reval_accumdep_offset_cur` | numeric(10,0) |  |  | Revaluation Accumulated Depreciation Offset for Current Year |  |  |  |
| `a_depreciation_manual_amount` | numeric |  |  | A_Depreciation_Manual_Amount |  |  |  |
| `a_depreciation_acct` | numeric(10,0) |  |  | Depreciation Account |  |  |  |
| `a_asset_revaldate` | timestamp without time zone |  |  | Revaluation Date |  |  |  |
| `a_asset_acct` | numeric(10,0) |  |  | Asset Acct |  |  |  |
| `a_asset_acct_id` | numeric(10,0) |  |  | A_Asset_Acct_ID |  |  |  |
| `a_asset_change_uu` | character varying(36) |  |  | A_Asset_Change_UU |  |  |  |
| `a_disposal_revenue_acct` | numeric(10,0) |  |  | Disposal Revenue Acct |  |  |  |
| `a_disposal_loss_acct` | numeric(10,0) |  |  | Disposal Loss Acct |  |  |  |
| `a_reval_depexp_offset_acct` | numeric(10,0) |  |  | Reval Depexp Offset Acct |  |  |  |
| `a_reval_cost_offset_prior_acct` | numeric(10,0) |  |  | Reval Cost Offset Prior Acct |  |  |  |
| `a_reval_cost_offset_acct` | numeric(10,0) |  |  | Reval Cost Offset Acct |  |  |  |
| `a_reval_adep_offset_prior_acct` | numeric(10,0) |  |  | A_Reval_Accumdep_Offset_Prior |  |  |  |
| `a_reval_adep_offset_cur_acct` | numeric(10,0) |  |  | A_Reval_Accumdep_Offset_Cur |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_asset_change.a_asset_change_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_change.a_asset_change_isdepreciated_check` | `isdepreciated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_change.a_asset_change_isdisposed_check` | `isdisposed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_change.a_asset_change_isfullydepreciated_check` | `isfullydepreciated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_change.a_asset_change_isinposession_check` | `isinposession = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_change.a_asset_change_isowned_check` | `isowned = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | a_asset_change.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_change.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_change.a_asset_addition_id → a_asset_addition.a_asset_addition_id | NO ACTION |
| [A_ASSET_RETIREMENT](../../../source/data-model/a/a_asset_retirement.md) | a_asset_change.a_asset_retirement_id → a_asset_retirement.a_asset_retirement_id | NO ACTION |
| [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) | a_asset_change.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_change.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_asset_change.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | a_asset_change.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | a_asset_change.c_location_id → c_location.c_location_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_asset_change.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_CHANGE_AMT](../../../source/data-model/a/a_asset_change_amt.md) | a_asset_change_amt.a_asset_change_id → a_asset_change.a_asset_change_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ A_ASSET_CHANGE : ""
  A_ASSET ||--o{ A_ASSET_CHANGE : ""
  A_ASSET_ADDITION ||--o{ A_ASSET_CHANGE : ""
  A_ASSET_CHANGE ||--o{ A_ASSET_CHANGE_AMT : ""
  A_ASSET_RETIREMENT ||--o{ A_ASSET_CHANGE : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_CHANGE : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_CHANGE : ""
  C_BPARTNER ||--o{ A_ASSET_CHANGE : ""
  C_BPARTNER_LOCATION ||--o{ A_ASSET_CHANGE : ""
  C_LOCATION ||--o{ A_ASSET_CHANGE : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_CHANGE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

83 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.a_asset_change.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
