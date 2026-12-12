---
title: "A_ASSET_CHANGE"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d22c75
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_CHANGE

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Change`, access level 7 - System - Client - Org.

## Columns

79 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_asset_change_id` | A_Asset_Change_ID | numeric(10,0) | PK | yes |  | A_Asset_Change_ID |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `a_asset_id` | Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) | yes |  | Asset used internally or by customers |
| `changetype` | Change Type | character varying(3) |  | yes | `ADD` Addition, `BAL` Balance, `CRT` Create, [11 more](#codes) | Change Type |
| `changedate` | Change Date | timestamp without time zone |  |  |  | Change Date |
| `changeamt` | Change Amt | numeric |  |  |  | Change Amt |
| `uselifeyears` | Usable Life - Years | numeric |  |  |  | Years of the usable life of the asset |
| `uselifemonths` | Usable Life - Months | numeric(10,0) |  |  |  | Months of the usable life of the asset |
| `lifeuseunits` | Life use | numeric(10,0) |  |  |  | Units of use until the asset is not usable anymore |
| `assetdepreciationdate` | Asset Depreciation Date | timestamp without time zone |  |  |  | Date of last depreciation |
| `a_asset_retirement_id` | Asset Retirement | numeric(10,0) | → [A_ASSET_RETIREMENT](../../../source/data-model/a/a_asset_retirement.md) |  |  | Internally used asset is not longer used. |
| `a_asset_addition_id` | Asset Addition | numeric(10,0) | → [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) |  |  | Asset Addition |
| `serno` | Serial No | character varying(40) |  |  |  | Product Serial Number |
| `lot` | Lot No | character varying(40) |  |  |  | Lot number (alphanumeric) |
| `versionno` | Version No | character varying(40) |  |  |  | Version Number |
| `a_accumdepreciation_acct` | Accumulated Depreciation Account | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) |  |  | Accumulated Depreciation Account |
| `a_asset_createdate` | Create Date | timestamp without time zone |  |  |  | Create Date |
| `a_asset_spread_type` |  | character varying(10) |  |  |  |  |
| `a_depreciation_calc_type` |  | character varying(10) |  |  |  |  |
| `a_depreciation_manual_period` | A_Depreciation_Manual_Period | character varying(2) |  |  | `PR` Period, `YR` Yearly | A_Depreciation_Manual_Period |
| `a_qty_original` | A_QTY_Original | numeric |  |  |  | A_QTY_Original |
| `a_qty_current` | Current Qty | numeric |  |  |  | Current Qty |
| `a_period_start` | A_Period_Start | numeric(10,0) |  |  |  | A_Period_Start |
| `a_period_end` | A_Period_End | numeric(10,0) |  |  |  | A_Period_End |
| `a_parent_asset_id` | Parent Asset | numeric(10,0) | → [A_ASSET](../../../source/data-model/a/a_asset.md) (code) |  |  | Parent Asset |
| `a_disposal_revenue` |  | character varying(22) |  |  |  |  |
| `a_disposal_loss` |  | character varying(22) |  |  |  |  |
| `a_depreciation_variable_perc` | Variable Percent | numeric |  |  |  | Variable Percent |
| `a_depreciation_table_header_id` | A_Depreciation_Table_Header_ID | numeric(10,0) | → [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) |  |  | A_Depreciation_Table_Header_ID |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  | Rules for accounting |
| `assetvalueamt` | Asset value | numeric |  | yes |  | Book Value of the asset; default `(0)::numeric` |
| `assetservicedate` | In Service Date | timestamp without time zone |  |  |  | Date when Asset was put into service |
| `assetmarketvalueamt` | Market value Amount | numeric |  |  |  | Market value of the asset |
| `assetdisposaldate` | Asset Disposal Date | timestamp without time zone |  |  |  | Date when the asset is/was disposed |
| `assetbookvalueamt` | Asset Book Value Amt | numeric |  |  |  | Asset Book Value Amt |
| `assetaccumdepreciationamt` | Asset Accum Depreciation Amt | numeric |  |  |  | Asset Accum Depreciation Amt |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `isinposession` | In Possession | character(1) |  |  | `Y` yes, `N` no | The asset is in the possession of the organization |
| `isfullydepreciated` | Fully depreciated | character(1) |  |  | `Y` yes, `N` no | The asset is fully depreciated |
| `isdisposed` | Disposed | character(1) |  |  | `Y` yes, `N` no | The asset is disposed |
| `isdepreciated` | Depreciate | character(1) |  |  | `Y` yes, `N` no | The asset will be depreciated |
| `depreciationtype` |  | character varying(10) |  |  |  |  |
| `dateacct` | Account Date | timestamp without time zone |  |  |  | Accounting Date |
| `useunits` | Use units | numeric(10,0) |  |  |  | Currently used units of the assets |
| `textdetails` | Details | character varying(60) |  | yes |  | Details |
| `postingtype` | Posting Type | character varying(10) |  |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::character varying` |
| `isowned` | Owned | character(1) |  |  | `Y` yes, `N` no | The asset is owned by the organization |
| `conventiontype` |  | character varying(10) |  |  |  |  |
| `c_validcombination_id` | Combination | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) (code) |  |  | Valid Account Combination |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `a_split_percent` | Split Percent | numeric |  |  |  | Split Percent; default `(1)::numeric` |
| `a_salvage_value` | Asset Salvage Value | numeric |  |  |  | Asset Salvage Value |
| `a_reval_depexp_offset` | Revaluation Expense Offs | numeric(10,0) |  |  |  | Revaluation Expense Offs |
| `a_reval_cost_offset_prior` | Revaluation Cost Offset for Prior Year | numeric(10,0) |  |  |  | Revaluation Cost Offset for Prior Year |
| `a_reval_cost_offset` | Revaluation Cost Offset for Current Year | numeric(10,0) |  |  |  | Revaluation Cost Offset for Current Year |
| `a_reval_cal_method` | A_Reval_Cal_Method | character varying(3) |  |  | `DFT` Default, `IDF` Inception to date, `YBF` Year Balances | A_Reval_Cal_Method |
| `a_reval_accumdep_offset_prior` | Revaluation Accumulated Depreciation Offset for Prior Year | numeric(10,0) |  |  |  | Revaluation Accumulated Depreciation Offset for Prior Year |
| `a_reval_accumdep_offset_cur` | Revaluation Accumulated Depreciation Offset for Current Year | numeric(10,0) |  |  |  | Revaluation Accumulated Depreciation Offset for Current Year |
| `a_depreciation_manual_amount` | A_Depreciation_Manual_Amount | numeric |  |  |  | A_Depreciation_Manual_Amount |
| `a_depreciation_acct` | Depreciation Account | numeric(10,0) |  |  |  | Depreciation Account |
| `a_asset_revaldate` | Revaluation Date | timestamp without time zone |  |  |  | Revaluation Date |
| `a_asset_acct` | Asset Acct | numeric(10,0) |  |  |  | Asset Acct |
| `a_asset_acct_id` | A_Asset_Acct_ID | numeric(10,0) |  |  |  | A_Asset_Acct_ID |
| `a_asset_change_uu` | A_Asset_Change_UU | character varying(36) |  |  |  | A_Asset_Change_UU; default `NULL::character varying` |
| `a_disposal_revenue_acct` | Disposal Revenue Acct | numeric(10,0) |  |  |  | Disposal Revenue Acct; default `NULL::numeric` |
| `a_disposal_loss_acct` | Disposal Loss Acct | numeric(10,0) |  |  |  | Disposal Loss Acct; default `NULL::numeric` |
| `a_reval_depexp_offset_acct` | Reval Depexp Offset Acct | numeric(10,0) |  |  |  | Reval Depexp Offset Acct; default `NULL::numeric` |
| `a_reval_cost_offset_prior_acct` | Reval Cost Offset Prior Acct | numeric(10,0) |  |  |  | Reval Cost Offset Prior Acct; default `NULL::numeric` |
| `a_reval_cost_offset_acct` | Reval Cost Offset Acct | numeric(10,0) |  |  |  | Reval Cost Offset Acct; default `NULL::numeric` |
| `a_reval_adep_offset_prior_acct` | A_Reval_Accumdep_Offset_Prior | numeric(10,0) |  |  |  | A_Reval_Accumdep_Offset_Prior; default `NULL::numeric` |
| `a_reval_adep_offset_cur_acct` | A_Reval_Accumdep_Offset_Cur | numeric(10,0) |  |  |  | A_Reval_Accumdep_Offset_Cur; default `NULL::numeric` |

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

on delete: NO ACTION (all 10 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | a_asset_change.ad_user_id → ad_user.ad_user_id |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset_change.a_asset_id → a_asset.a_asset_id |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_change.a_asset_addition_id → a_asset_addition.a_asset_addition_id |
| [A_ASSET_RETIREMENT](../../../source/data-model/a/a_asset_retirement.md) | a_asset_change.a_asset_retirement_id → a_asset_retirement.a_asset_retirement_id |
| [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) | a_asset_change.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_change.c_acctschema_id → c_acctschema.c_acctschema_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | a_asset_change.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | a_asset_change.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | a_asset_change.c_location_id → c_location.c_location_id |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_asset_change.a_accumdepreciation_acct → c_validcombination.c_validcombination_id |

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

## Codes

The values the application's code names for 4 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_DEPRECIATION_MANUAL_PERIOD` | `PR` | Period |
| `A_DEPRECIATION_MANUAL_PERIOD` | `YR` | Yearly |
| `A_REVAL_CAL_METHOD` | `DFT` | Default |
| `A_REVAL_CAL_METHOD` | `IDF` | Inception to date |
| `A_REVAL_CAL_METHOD` | `YBF` | Year Balances |
| `CHANGETYPE` | `ADD` | Addition |
| `CHANGETYPE` | `BAL` | Balance |
| `CHANGETYPE` | `CRT` | Create |
| `CHANGETYPE` | `DEP` | Depreciation |
| `CHANGETYPE` | `DIS` | Disposal |
| `CHANGETYPE` | `EXP` | Expense |
| `CHANGETYPE` | `FOR` | Forecast |
| `CHANGETYPE` | `IMP` | Import |
| `CHANGETYPE` | `RVL` | Revaluation |
| `CHANGETYPE` | `SET` | Setup |
| `CHANGETYPE` | `SPL` | Split |
| `CHANGETYPE` | `TRN` | Transfer |
| `CHANGETYPE` | `UPD` | Update |
| `CHANGETYPE` | `USE` | Usage |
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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_change.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
