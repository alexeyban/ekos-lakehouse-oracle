---
title: "A_ASSET_GROUP_ACCT"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.da1c89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_GROUP_ACCT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Group_Acct`, access level 3 - Client - Org.

## Columns

53 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `a_asset_group_id` | Asset Group | numeric(10,0) | → [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | yes | Group of Assets |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes | Rules for accounting |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  |  | The record is active in the system |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  |  | User who updated this records |
| `a_asset_acct` | Asset Acct | numeric(10,0) |  | yes | Asset Acct |
| `a_depreciation_acct` | Depreciation Account | numeric(10,0) |  | yes | Depreciation Account |
| `a_accumdepreciation_acct` | Accumulated Depreciation Account | numeric(10,0) | → [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | yes | Accumulated Depreciation Account |
| `a_disposal_loss` |  | character varying(22) |  |  |  |
| `a_disposal_gain` |  | character varying(10) |  |  |  |
| `a_depreciation_id` | Depreciation | numeric(10,0) | → [A_DEPRECIATION](../../../source/data-model/a/a_depreciation.md) | yes | Depreciation |
| `a_asset_group_acct_id` | Asset Group Accounting | numeric(10,0) | PK | yes | Asset Group Accounting |
| `a_depreciation_manual_period` | A_Depreciation_Manual_Period | character varying(2) |  |  | A_Depreciation_Manual_Period |
| `a_depreciation_variable_perc` | Variable Percent | numeric |  |  | Variable Percent |
| `a_split_percent` | Split Percent | numeric |  | yes | Split Percent; default `(1)::numeric` |
| `a_reval_depexp_offset` |  | character varying(22) |  |  |  |
| `a_reval_cost_offset_prior` |  | character varying(22) |  |  |  |
| `a_reval_cost_offset` |  | character varying(22) |  |  |  |
| `a_reval_cal_method` | A_Reval_Cal_Method | character varying(22) |  |  | A_Reval_Cal_Method |
| `a_reval_accumdep_offset_prior` |  | character varying(22) |  |  |  |
| `a_reval_accumdep_offset_cur` |  | character varying(22) |  |  |  |
| `a_disposal_revenue` |  | character varying(22) |  |  |  |
| `uselifeyears` | Usable Life - Years | numeric |  |  | Years of the usable life of the asset |
| `uselifemonths` | Usable Life - Months | numeric(10,0) |  |  | Months of the usable life of the asset; default `(0)::numeric` |
| `processing` | Process Now | character(1) |  |  | Process Now |
| `postingtype` | Posting Type | character(1) |  | yes | The type of posted amount for the transaction; default `'A'::bpchar` |
| `depreciationtype` |  | character varying(10) |  |  |  |
| `conventiontype` |  | character varying(10) |  |  |  |
| `a_depreciation_table_header_id` | A_Depreciation_Table_Header_ID | numeric(10,0) | → [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) |  | A_Depreciation_Table_Header_ID |
| `a_depreciation_manual_amount` | A_Depreciation_Manual_Amount | numeric |  |  | A_Depreciation_Manual_Amount |
| `a_depreciation_calc_type` |  | character varying(10) |  |  |  |
| `a_asset_spread_type` |  | character varying(10) |  |  |  |
| `a_reval_depexp_offset_acct` | Reval Depexp Offset Acct | numeric(10,0) |  |  | Reval Depexp Offset Acct; default `NULL::numeric` |
| `a_reval_cost_offset_prior_acct` | Reval Cost Offset Prior Acct | numeric(10,0) |  |  | Reval Cost Offset Prior Acct; default `NULL::numeric` |
| `a_reval_cost_offset_acct` | Reval Cost Offset Acct | numeric(10,0) |  |  | Reval Cost Offset Acct; default `NULL::numeric` |
| `a_reval_adep_offset_prior_acct` | A_Reval_Accumdep_Offset_Prior | numeric(10,0) |  |  | A_Reval_Accumdep_Offset_Prior; default `NULL::numeric` |
| `a_reval_adep_offset_cur_acct` | A_Reval_Accumdep_Offset_Cur | numeric(10,0) |  |  | A_Reval_Accumdep_Offset_Cur; default `NULL::numeric` |
| `a_disposal_gain_acct` | Disposal Gain Acct | numeric(10,0) |  |  | Disposal Gain Acct; default `NULL::numeric` |
| `a_depreciation_method_id` | Depreciation Method | numeric(10,0) | → [A_DEPRECIATION_METHOD](../../../source/data-model/a/a_depreciation_method.md) |  | Depreciation Method |
| `a_depreciation_conv_f_id` | Depreciation Convention (fiscal) | numeric(10,0) | → [A_DEPRECIATION_CONVENTION](../../../source/data-model/a/a_depreciation_convention.md) (code) |  | Depreciation Convention (fiscal) |
| `a_depreciation_conv_id` | Convention Type | numeric(10,0) | → [A_DEPRECIATION_CONVENTION](../../../source/data-model/a/a_depreciation_convention.md) |  | Convention Type |
| `a_depreciation_method_f_id` | Depreciation Method (fiscal) | numeric(10,0) | → [A_DEPRECIATION_METHOD](../../../source/data-model/a/a_depreciation_method.md) (code) |  | Depreciation Method (fiscal) |
| `a_depreciation_variable_perc_f` | Variable Percent (fiscal) | numeric |  |  | Variable Percent (fiscal) |
| `a_depreciation_f_id` | Depreciation (fiscal) | numeric(10,0) | → [A_DEPRECIATION](../../../source/data-model/a/a_depreciation.md) (code) | yes | Depreciation (fiscal) |
| `uselifeyears_f` | Use Life - Years (fiscal) | numeric |  | yes | Use Life - Years (fiscal); default `'0'::numeric` |
| `uselifemonths_f` | Use Life - Months (fiscal) | numeric(10,0) |  | yes | Use Life - Months (fiscal); default `(0)::numeric` |
| `a_disposal_revenue_acct` | Disposal Revenue Acct | numeric(10,0) |  |  | Disposal Revenue Acct; default `NULL::numeric` |
| `a_disposal_loss_acct` | Disposal Loss Acct | numeric(10,0) |  |  | Disposal Loss Acct; default `NULL::numeric` |
| `a_asset_group_acct_uu` | A_Asset_Group_Acct_UU | character varying(36) |  |  | A_Asset_Group_Acct_UU; default `NULL::character varying` |

values is given for 5 of 53 rows only: `isactive` (`Y` yes, `N` no); `a_depreciation_manual_period` (`PR` Period, `YR` Yearly); `a_reval_cal_method` (`DFT` Default, `IDF` Inception to date, `YBF` Year Balances); `processing` (`Y` yes, `N` no); `postingtype` (`A` Actual, `B` Budget, `E` Commitment, [2 more](#codes)).

## Check constraints

| name | expression |
|---|---|
| `a_asset_group_acct.aassetgroupacctisactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_asset_group_acct.aassetgroupacctprocessingchck` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | a_asset_group_acct.a_asset_group_id → a_asset_group.a_asset_group_id | CASCADE |
| [A_DEPRECIATION](../../../source/data-model/a/a_depreciation.md) | a_asset_group_acct.a_depreciation_id → a_depreciation.a_depreciation_id | NO ACTION |
| [A_DEPRECIATION_CONVENTION](../../../source/data-model/a/a_depreciation_convention.md) | a_asset_group_acct.a_depreciation_conv_id → a_depreciation_convention.a_depreciation_convention_id | NO ACTION |
| [A_DEPRECIATION_METHOD](../../../source/data-model/a/a_depreciation_method.md) | a_asset_group_acct.a_depreciation_method_id → a_depreciation_method.a_depreciation_method_id | NO ACTION |
| [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) | a_asset_group_acct.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_asset_group_acct.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | a_asset_group_acct.a_accumdepreciation_acct → c_validcombination.c_validcombination_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_METHOD ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_GROUP_ACCT : ""
  C_ACCTSCHEMA ||--o{ A_ASSET_GROUP_ACCT : ""
  C_VALIDCOMBINATION ||--o{ A_ASSET_GROUP_ACCT : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_DEPRECIATION_MANUAL_PERIOD` | `PR` | Period |
| `A_DEPRECIATION_MANUAL_PERIOD` | `YR` | Yearly |
| `A_REVAL_CAL_METHOD` | `DFT` | Default |
| `A_REVAL_CAL_METHOD` | `IDF` | Inception to date |
| `A_REVAL_CAL_METHOD` | `YBF` | Year Balances |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

89 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears_F | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears_F | IDEMPIERE-5474 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.A_Disposal_Loss_Acct.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.A_Disposal_Revenue_Acct.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_group_acct.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
