---
title: "A_DEPRECIATION_WORKFILE"
order: 36
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8933d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# A_DEPRECIATION_WORKFILE

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Workfile`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_depreciation_workfile_id` | numeric(10,0) | PK | yes | A_Depreciation_Workfile_ID |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_accumulated_depr` | numeric |  | yes | Accumulated Depreciation |  |  |  |
| `a_asset_cost` | numeric |  | yes | Asset Cost |  |  |  |
| `a_asset_id` | numeric(10,0) |  | yes | Asset | [A_ASSET](../../../source/data-model/a/a_asset.md) |  |  |
| `a_asset_life_current_year` | numeric |  | yes | A_Asset_Life_Current_Year |  |  |  |
| `a_period_forecast` | numeric |  |  | A_Period_Forecast |  |  |  |
| `a_prior_year_accumulated_depr` | numeric |  |  | A_Prior_Year_Accumulated_Depr |  |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `isdepreciated` | character(1) |  |  | Depreciate |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `assetdepreciationdate` | timestamp without time zone |  |  | Asset Depreciation Date |  |  |  |
| `a_salvage_value` | numeric |  | yes | Asset Salvage Value |  |  |  |
| `a_qty_current` | numeric |  | yes | Current Qty |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `a_period_posted` | numeric(10,0) |  |  | A_Period_Posted |  |  |  |
| `a_life_period` | numeric(10,0) |  | yes | Life Periods |  |  |  |
| `a_asset_life_years` | numeric |  | yes | Life Years |  |  |  |
| `a_base_amount` | numeric |  |  | A_Base_Amount |  |  |  |
| `a_calc_accumulated_depr` | numeric |  |  | A_Calc_Accumulated_Depr |  |  |  |
| `a_curr_dep_exp` | numeric |  | yes | A_Curr_Dep_Exp |  |  |  |
| `a_current_period` | numeric(10,0) |  |  | Current Period |  |  |  |
| `a_depreciation_workfile_uu` | character varying(36) |  |  | A_Depreciation_Workfile_UU |  |  |  |
| `a_accumulated_depr_f` | numeric |  | yes | Accumulated Depreciation (fiscal) |  |  |  |
| `a_asset_life_years_f` | numeric |  | yes | Life Years (fiscal) |  |  |  |
| `a_life_period_f` | numeric(10,0) |  | yes | Life Period (fiscal) |  |  |  |
| `uselifeyears` | numeric |  | yes | Usable Life - Years |  |  |  |
| `uselifemonths` | numeric(10,0) |  | yes | Usable Life - Months |  |  |  |
| `uselifeyears_f` | numeric |  | yes | Use Life - Years (fiscal) |  |  |  |
| `uselifemonths_f` | numeric(10,0) |  | yes | Use Life - Months (fiscal) |  |  |  |
| `a_asset_remaining` | numeric |  |  | Remaining Amt |  |  |  |
| `a_asset_remaining_f` | numeric |  |  | Remaining Amt (fiscal) |  |  |  |
| `a_tip_finantare` | character(1) |  | yes | Financing Type |  |  |  |
| `a_valoare_cofinantare` | numeric |  |  | Own contribution |  |  |  |
| `a_valoare_tert` | numeric |  |  | Third contribution |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `a_fundingmode_id` | numeric(10,0) |  |  | Asset Funding Mode | [A_FUNDINGMODE](../../../source/data-model/a/a_fundingmode.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  |  | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_workfile.a_depreciation_workfile_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_workfile.a_depreciation_workfile_isdepreciated_check` | `isdepreciated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_workfile.a_depreciation_workfile_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_workfile.a_depreciation_workfile_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_depreciation_workfile.a_asset_id → a_asset.a_asset_id | NO ACTION |
| [A_FUNDINGMODE](../../../source/data-model/a/a_fundingmode.md) | a_depreciation_workfile.a_fundingmode_id → a_fundingmode.a_fundingmode_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | a_depreciation_workfile.c_acctschema_id → c_acctschema.c_acctschema_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  A_ASSET ||--o{ A_DEPRECIATION_WORKFILE : ""
  A_FUNDINGMODE ||--o{ A_DEPRECIATION_WORKFILE : ""
  C_ACCTSCHEMA ||--o{ A_DEPRECIATION_WORKFILE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-11T22:36 | i9 | `modify_column` | A_Asset_Life_Years_F | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears_F | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears_F | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | A_Asset_Life_Years | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | A_Asset_Life_Years_F | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | A_Asset_Life_Years | IDEMPIERE-5474 |
| 2022-11-11T22:36 | i9 | `modify_column` | UseLifeYears | IDEMPIERE-5474 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.a_depreciation_workfile.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
