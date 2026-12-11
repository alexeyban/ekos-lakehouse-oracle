---
title: "ADEMPIERE__A_DEPRECIATION_WORKFILE"
order: 491
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1d101f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_DEPRECIATION_WORKFILE

|  |  |
|---|---|
| Source | [ADEMPIERE.A_DEPRECIATION_WORKFILE](../../../source/tables/adempiere.a_depreciation_workfile.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_DEPRECIATION_WORKFILE` |
| Relation | `silver_ADEMPIERE.A_DEPRECIATION_WORKFILE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_DEPRECIATION_WORKFILE.sql` |
| Materialized | table |
| Key | A_DEPRECIATION_WORKFILE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_DEPRECIATION_WORKFILE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_DEPRECIATION_WORKFILE_ID](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_depreciation_workfile_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.AD_CLIENT_ID](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.AD_ORG_ID](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."ad_org_id"` |
| `A_ACCUMULATED_DEPR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ACCUMULATED_DEPR](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_accumulated_depr"` |
| `A_ASSET_COST` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_COST](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_cost"` |
| `A_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_ID](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_id"` |
| `A_ASSET_LIFE_CURRENT_YEAR` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_LIFE_CURRENT_YEAR](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_life_current_year"` |
| `A_PERIOD_FORECAST` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_PERIOD_FORECAST](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_period_forecast"` |
| `A_PRIOR_YEAR_ACCUMULATED_DEPR` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_PRIOR_YEAR_ACCUMULATED_DEPR](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_prior_year_accumulated_depr"` |
| `POSTINGTYPE` | `varchar` |  | accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_DEPRECIATION_WORKFILE.POSTINGTYPE](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."postingtype"` |
| `ISDEPRECIATED` | `boolean` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.ISDEPRECIATED](../../../source/tables/adempiere.a_depreciation_workfile.md) | `CASE bronze."isdepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.ISACTIVE](../../../source/tables/adempiere.a_depreciation_workfile.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.DATEACCT](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."dateacct"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.CREATEDBY](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."createdby"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.CREATED](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."created"` |
| `ASSETDEPRECIATIONDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.ASSETDEPRECIATIONDATE](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."assetdepreciationdate"` |
| `A_SALVAGE_VALUE` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_SALVAGE_VALUE](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_salvage_value"` |
| `A_QTY_CURRENT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_QTY_CURRENT](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_qty_current"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.UPDATEDBY](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.UPDATED](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."updated"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.PROCESSING](../../../source/tables/adempiere.a_depreciation_workfile.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_PERIOD_POSTED` | `bigint` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_PERIOD_POSTED](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_period_posted"` |
| `A_LIFE_PERIOD` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_LIFE_PERIOD](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_life_period"` |
| `A_ASSET_LIFE_YEARS` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_LIFE_YEARS](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_life_years"` |
| `A_BASE_AMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_BASE_AMOUNT](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_base_amount"` |
| `A_CALC_ACCUMULATED_DEPR` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_CALC_ACCUMULATED_DEPR](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_calc_accumulated_depr"` |
| `A_CURR_DEP_EXP` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_CURR_DEP_EXP](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_curr_dep_exp"` |
| `A_CURRENT_PERIOD` | `bigint` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_CURRENT_PERIOD](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_current_period"` |
| `A_DEPRECIATION_WORKFILE_UU` | `varchar` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_DEPRECIATION_WORKFILE_UU](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_depreciation_workfile_uu"` |
| `A_ACCUMULATED_DEPR_F` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ACCUMULATED_DEPR_F](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_accumulated_depr_f"` |
| `A_ASSET_LIFE_YEARS_F` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_LIFE_YEARS_F](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_life_years_f"` |
| `A_LIFE_PERIOD_F` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_LIFE_PERIOD_F](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_life_period_f"` |
| `USELIFEYEARS` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.USELIFEYEARS](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."uselifeyears"` |
| `USELIFEMONTHS` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.USELIFEMONTHS](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."uselifemonths"` |
| `USELIFEYEARS_F` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.USELIFEYEARS_F](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."uselifeyears_f"` |
| `USELIFEMONTHS_F` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.USELIFEMONTHS_F](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."uselifemonths_f"` |
| `A_ASSET_REMAINING` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_REMAINING](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_remaining"` |
| `A_ASSET_REMAINING_F` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_ASSET_REMAINING_F](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_asset_remaining_f"` |
| `A_TIP_FINANTARE` | `varchar` |  | not_null, accepted_values ['C', 'P', 'T'] | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_TIP_FINANTARE](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_tip_finantare"` |
| `A_VALOARE_COFINANTARE` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_VALOARE_COFINANTARE](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_valoare_cofinantare"` |
| `A_VALOARE_TERT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_VALOARE_TERT](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_valoare_tert"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.A_DEPRECIATION_WORKFILE.DESCRIPTION](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."description"` |
| `A_FUNDINGMODE_ID` | `bigint` |  | relationships → ADEMPIERE__A_FUNDINGMODE."A_FUNDINGMODE_ID" | [ADEMPIERE.A_DEPRECIATION_WORKFILE.A_FUNDINGMODE_ID](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."a_fundingmode_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.A_DEPRECIATION_WORKFILE.PROCESSED](../../../source/tables/adempiere.a_depreciation_workfile.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_DEPRECIATION_WORKFILE.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.a_depreciation_workfile.md) | `bronze."c_acctschema_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_DEPRECIATION_WORKFILE_ID` | unique | primary-key | the source's primary key | — |
| `A_DEPRECIATION_WORKFILE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMULATED_DEPR` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_COST` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_ADEPRECIATIONWORKFILE | — |
| `A_ASSET_LIFE_CURRENT_YEAR` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `A_SALVAGE_VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `A_QTY_CURRENT` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `A_LIFE_PERIOD` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_LIFE_YEARS` | not_null | not-null | the source column is NOT NULL | — |
| `A_CURR_DEP_EXP` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMULATED_DEPR_F` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_LIFE_YEARS_F` | not_null | not-null | the source column is NOT NULL | — |
| `A_LIFE_PERIOD_F` | not_null | not-null | the source column is NOT NULL | — |
| `USELIFEYEARS` | not_null | not-null | the source column is NOT NULL | — |
| `USELIFEMONTHS` | not_null | not-null | the source column is NOT NULL | — |
| `USELIFEYEARS_F` | not_null | not-null | the source column is NOT NULL | — |
| `USELIFEMONTHS_F` | not_null | not-null | the source column is NOT NULL | — |
| `A_TIP_FINANTARE` | not_null | not-null | the source column is NOT NULL | — |
| `A_TIP_FINANTARE` | accepted_values ['C', 'P', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_FUNDINGMODE_ID` | relationships → ADEMPIERE__A_FUNDINGMODE."A_FUNDINGMODE_ID" | foreign-key | foreign key AFUNDINGMODE_ADEPRECIATIONWORK | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_ADEPRECIATIONWORKF | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_DEPRECIATION_WORKFILE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_DEPRECIATION_WORKFILE') }}
)

select
    "A_DEPRECIATION_WORKFILE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_ACCUMULATED_DEPR",
    "A_ASSET_COST",
    "A_ASSET_ID",
    "A_ASSET_LIFE_CURRENT_YEAR",
    "A_PERIOD_FORECAST",
    "A_PRIOR_YEAR_ACCUMULATED_DEPR",
    "POSTINGTYPE",
    case "ISDEPRECIATED" when 'Y' then true when 'N' then false end as "ISDEPRECIATED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "DATEACCT",
    "CREATEDBY",
    "CREATED",
    "ASSETDEPRECIATIONDATE",
    "A_SALVAGE_VALUE",
    "A_QTY_CURRENT",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "A_PERIOD_POSTED",
    "A_LIFE_PERIOD",
    "A_ASSET_LIFE_YEARS",
    "A_BASE_AMOUNT",
    "A_CALC_ACCUMULATED_DEPR",
    "A_CURR_DEP_EXP",
    "A_CURRENT_PERIOD",
    "A_DEPRECIATION_WORKFILE_UU",
    "A_ACCUMULATED_DEPR_F",
    "A_ASSET_LIFE_YEARS_F",
    "A_LIFE_PERIOD_F",
    "USELIFEYEARS",
    "USELIFEMONTHS",
    "USELIFEYEARS_F",
    "USELIFEMONTHS_F",
    "A_ASSET_REMAINING",
    "A_ASSET_REMAINING_F",
    "A_TIP_FINANTARE",
    "A_VALOARE_COFINANTARE",
    "A_VALOARE_TERT",
    "DESCRIPTION",
    "A_FUNDINGMODE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_ACCTSCHEMA_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
