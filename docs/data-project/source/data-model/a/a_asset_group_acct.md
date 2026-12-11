---
title: "A_ASSET_GROUP_ACCT"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3e0565
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_ASSET_GROUP_ACCT

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Group_Acct`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_asset_group_id` | numeric(10,0) |  | yes | Asset Group | [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  |  | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  |  | Updated By |  |  |  |
| `a_asset_acct` | numeric(10,0) |  | yes | Asset Acct |  |  |  |
| `a_depreciation_acct` | numeric(10,0) |  | yes | Depreciation Account |  |  |  |
| `a_accumdepreciation_acct` | numeric(10,0) |  | yes | Accumulated Depreciation Account |  |  |  |
| `a_disposal_loss` | character varying(22) |  |  |  |  |  |  |
| `a_disposal_gain` | character varying(10) |  |  |  |  |  |  |
| `a_depreciation_id` | numeric(10,0) |  | yes | Depreciation | [A_DEPRECIATION](../../../source/data-model/a/a_depreciation.md) |  |  |
| `a_asset_group_acct_id` | numeric(10,0) | PK | yes | Asset Group Accounting |  |  |  |
| `a_depreciation_manual_period` | character varying(2) |  |  | A_Depreciation_Manual_Period |  |  |  |
| `a_depreciation_variable_perc` | numeric |  |  | Variable Percent |  |  |  |
| `a_split_percent` | numeric |  | yes | Split Percent |  |  |  |
| `a_reval_depexp_offset` | character varying(22) |  |  |  |  |  |  |
| `a_reval_cost_offset_prior` | character varying(22) |  |  |  |  |  |  |
| `a_reval_cost_offset` | character varying(22) |  |  |  |  |  |  |
| `a_reval_cal_method` | character varying(22) |  |  | A_Reval_Cal_Method |  |  |  |
| `a_reval_accumdep_offset_prior` | character varying(22) |  |  |  |  |  |  |
| `a_reval_accumdep_offset_cur` | character varying(22) |  |  |  |  |  |  |
| `a_disposal_revenue` | character varying(22) |  |  |  |  |  |  |
| `uselifeyears` | numeric |  |  | Usable Life - Years |  |  |  |
| `uselifemonths` | numeric(10,0) |  |  | Usable Life - Months |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `depreciationtype` | character varying(10) |  |  |  |  |  |  |
| `conventiontype` | character varying(10) |  |  |  |  |  |  |
| `a_depreciation_table_header_id` | numeric(10,0) |  |  | A_Depreciation_Table_Header_ID | [A_DEPRECIATION_TABLE_HEADER](../../../source/data-model/a/a_depreciation_table_header.md) |  |  |
| `a_depreciation_manual_amount` | numeric |  |  | A_Depreciation_Manual_Amount |  |  |  |
| `a_depreciation_calc_type` | character varying(10) |  |  |  |  |  |  |
| `a_asset_spread_type` | character varying(10) |  |  |  |  |  |  |
| `a_reval_depexp_offset_acct` | numeric(10,0) |  |  | Reval Depexp Offset Acct |  |  |  |
| `a_reval_cost_offset_prior_acct` | numeric(10,0) |  |  | Reval Cost Offset Prior Acct |  |  |  |
| `a_reval_cost_offset_acct` | numeric(10,0) |  |  | Reval Cost Offset Acct |  |  |  |
| `a_reval_adep_offset_prior_acct` | numeric(10,0) |  |  | A_Reval_Accumdep_Offset_Prior |  |  |  |
| `a_reval_adep_offset_cur_acct` | numeric(10,0) |  |  | A_Reval_Accumdep_Offset_Cur |  |  |  |
| `a_disposal_gain_acct` | numeric(10,0) |  |  | Disposal Gain Acct |  |  |  |
| `a_depreciation_method_id` | numeric(10,0) |  |  | Depreciation Method | [A_DEPRECIATION_METHOD](../../../source/data-model/a/a_depreciation_method.md) |  |  |
| `a_depreciation_conv_f_id` | numeric(10,0) |  |  | Depreciation Convention (fiscal) | [A_DEPRECIATION_CONVENTION](../../../source/data-model/a/a_depreciation_convention.md) |  |  |
| `a_depreciation_conv_id` | numeric(10,0) |  |  | Convention Type | [A_DEPRECIATION_CONVENTION](../../../source/data-model/a/a_depreciation_convention.md) |  |  |
| `a_depreciation_method_f_id` | numeric(10,0) |  |  | Depreciation Method (fiscal) | [A_DEPRECIATION_METHOD](../../../source/data-model/a/a_depreciation_method.md) |  |  |
| `a_depreciation_variable_perc_f` | numeric |  |  | Variable Percent (fiscal) |  |  |  |
| `a_depreciation_f_id` | numeric(10,0) |  | yes | Depreciation (fiscal) | [A_DEPRECIATION](../../../source/data-model/a/a_depreciation.md) |  |  |
| `uselifeyears_f` | numeric |  | yes | Use Life - Years (fiscal) |  |  |  |
| `uselifemonths_f` | numeric(10,0) |  | yes | Use Life - Months (fiscal) |  |  |  |
| `a_disposal_revenue_acct` | numeric(10,0) |  |  | Disposal Revenue Acct |  |  |  |
| `a_disposal_loss_acct` | numeric(10,0) |  |  | Disposal Loss Acct |  |  |  |
| `a_asset_group_acct_uu` | character varying(36) |  |  | A_Asset_Group_Acct_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.a_asset_group_acct.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
