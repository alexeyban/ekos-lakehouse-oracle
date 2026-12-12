---
title: "A_DEPRECIATION_WORKFILE"
order: 36
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cf1d40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_DEPRECIATION_WORKFILE

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Workfile`, access level 7 - System - Client - Org.

## Columns

45 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `a_depreciation_workfile_id` | A_Depreciation_Workfile_ID | numeric(10,0) | yes |  | A_Depreciation_Workfile_ID |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `a_accumulated_depr` | Accumulated Depreciation | numeric | yes |  | Accumulated Depreciation; default `(0)::numeric` |
| `a_asset_cost` | Asset Cost | numeric | yes |  | Asset Cost; default `(0)::numeric` |
| `a_asset_id` | Asset | numeric(10,0) | yes |  | Asset used internally or by customers |
| `a_asset_life_current_year` | A_Asset_Life_Current_Year | numeric | yes |  | A_Asset_Life_Current_Year; default `(0)::numeric` |
| `a_period_forecast` | A_Period_Forecast | numeric |  |  | A_Period_Forecast |
| `a_prior_year_accumulated_depr` | A_Prior_Year_Accumulated_Depr | numeric |  |  | A_Prior_Year_Accumulated_Depr |
| `postingtype` | Posting Type | character(1) |  | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction; default `'A'::bpchar` |
| `isdepreciated` | Depreciate | character(1) |  | `Y` yes, `N` no | The asset will be depreciated |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `dateacct` | Account Date | timestamp without time zone |  |  | Accounting Date |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `assetdepreciationdate` | Asset Depreciation Date | timestamp without time zone |  |  | Date of last depreciation |
| `a_salvage_value` | Asset Salvage Value | numeric | yes |  | Asset Salvage Value; default `(0)::numeric` |
| `a_qty_current` | Current Qty | numeric | yes |  | Current Qty |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now; default `'N'::bpchar` |
| `a_period_posted` | A_Period_Posted | numeric(10,0) |  |  | A_Period_Posted |
| `a_life_period` | Life Periods | numeric(10,0) | yes |  | Life Periods; default `(0)::numeric` |
| `a_asset_life_years` | Life Years | numeric | yes |  | Life Years; default `'0'::numeric` |
| `a_base_amount` | A_Base_Amount | numeric |  |  | A_Base_Amount |
| `a_calc_accumulated_depr` | A_Calc_Accumulated_Depr | numeric |  |  | A_Calc_Accumulated_Depr; default `(0)::numeric` |
| `a_curr_dep_exp` | A_Curr_Dep_Exp | numeric | yes |  | A_Curr_Dep_Exp; default `(0)::numeric` |
| `a_current_period` | Current Period | numeric(10,0) |  |  | Current Period |
| `a_depreciation_workfile_uu` | A_Depreciation_Workfile_UU | character varying(36) |  |  | A_Depreciation_Workfile_UU; default `NULL::character varying` |
| `a_accumulated_depr_f` | Accumulated Depreciation (fiscal) | numeric | yes |  | Accumulated Depreciation (fiscal); default `(0)::numeric` |
| `a_asset_life_years_f` | Life Years (fiscal) | numeric | yes |  | Life Years (fiscal); default `'0'::numeric` |
| `a_life_period_f` | Life Period (fiscal) | numeric(10,0) | yes |  | Life Period (fiscal); default `(0)::numeric` |
| `uselifeyears` | Usable Life - Years | numeric | yes |  | Years of the usable life of the asset; default `'0'::numeric` |
| `uselifemonths` | Usable Life - Months | numeric(10,0) | yes |  | Months of the usable life of the asset; default `(0)::numeric` |
| `uselifeyears_f` | Use Life - Years (fiscal) | numeric | yes |  | Use Life - Years (fiscal); default `'0'::numeric` |
| `uselifemonths_f` | Use Life - Months (fiscal) | numeric(10,0) | yes |  | Use Life - Months (fiscal); default `(0)::numeric` |
| `a_asset_remaining` | Remaining Amt | numeric |  |  | Remaining Amt |
| `a_asset_remaining_f` | Remaining Amt (fiscal) | numeric |  |  | Remaining Amt (fiscal) |
| `a_tip_finantare` | Financing Type | character(1) | yes | `C` Cofinantare, `P` Proprie, `T` Terti | Financing Type; default `'P'::bpchar` |
| `a_valoare_cofinantare` | Own contribution | numeric |  |  | Own contribution |
| `a_valoare_tert` | Third contribution | numeric |  |  | Third contribution |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `a_fundingmode_id` | Asset Funding Mode | numeric(10,0) |  |  | Asset Funding Mode; default `NULL::numeric` |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) |  |  | Rules for accounting; default `NULL::numeric` |

key is given for 4 of 45 rows only: `a_depreciation_workfile_id` (PK); `a_asset_id` (→ [A_ASSET](../../../source/data-model/a/a_asset.md)); `a_fundingmode_id` (→ [A_FUNDINGMODE](../../../source/data-model/a/a_fundingmode.md)); `c_acctschema_id` (→ [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md)).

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_TIP_FINANTARE` | `C` | Cofinantare |
| `A_TIP_FINANTARE` | `P` | Proprie |
| `A_TIP_FINANTARE` | `T` | Terti |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_depreciation_workfile.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
