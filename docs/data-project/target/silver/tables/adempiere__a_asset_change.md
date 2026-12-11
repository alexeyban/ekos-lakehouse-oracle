---
title: "ADEMPIERE__A_ASSET_CHANGE"
order: 459
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.870fdb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_CHANGE

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_CHANGE](../../../source/tables/adempiere.a_asset_change.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_CHANGE` |
| Relation | `silver_ADEMPIERE.A_ASSET_CHANGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_CHANGE.sql` |
| Materialized | table |
| Key | A_ASSET_CHANGE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_CHANGE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CHANGE_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_change_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.AD_ORG_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.ISACTIVE](../../../source/tables/adempiere.a_asset_change.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.CREATED](../../../source/tables/adempiere.a_asset_change.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.CREATEDBY](../../../source/tables/adempiere.a_asset_change.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.UPDATED](../../../source/tables/adempiere.a_asset_change.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.UPDATEDBY](../../../source/tables/adempiere.a_asset_change.md) | `latest."updatedby"` |
| `A_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_id"` |
| `CHANGETYPE` | `varchar` |  | not_null, accepted_values ['ADD', 'BAL', 'CRT', 'DEP', 'DIS', 'EXP', 'FOR', 'IMP', 'RVL', 'SET', 'SPL', 'TRN', 'UPD', 'USE'] | [ADEMPIERE.A_ASSET_CHANGE.CHANGETYPE](../../../source/tables/adempiere.a_asset_change.md) | `latest."changetype"` |
| `CHANGEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.CHANGEDATE](../../../source/tables/adempiere.a_asset_change.md) | `latest."changedate"` |
| `CHANGEAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.CHANGEAMT](../../../source/tables/adempiere.a_asset_change.md) | `latest."changeamt"` |
| `USELIFEYEARS` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.USELIFEYEARS](../../../source/tables/adempiere.a_asset_change.md) | `latest."uselifeyears"` |
| `USELIFEMONTHS` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.USELIFEMONTHS](../../../source/tables/adempiere.a_asset_change.md) | `latest."uselifemonths"` |
| `LIFEUSEUNITS` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.LIFEUSEUNITS](../../../source/tables/adempiere.a_asset_change.md) | `latest."lifeuseunits"` |
| `ASSETDEPRECIATIONDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETDEPRECIATIONDATE](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetdepreciationdate"` |
| `A_ASSET_RETIREMENT_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_RETIREMENT_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_retirement_id"` |
| `A_ASSET_ADDITION_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ADDITION_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_addition_id"` |
| `SERNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.SERNO](../../../source/tables/adempiere.a_asset_change.md) | `latest."serno"` |
| `LOT` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.LOT](../../../source/tables/adempiere.a_asset_change.md) | `latest."lot"` |
| `VERSIONNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.VERSIONNO](../../../source/tables/adempiere.a_asset_change.md) | `latest."versionno"` |
| `A_ACCUMDEPRECIATION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ACCUMDEPRECIATION_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_accumdepreciation_acct"` |
| `A_ASSET_CREATEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CREATEDATE](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_createdate"` |
| `A_ASSET_SPREAD_TYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_SPREAD_TYPE](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_spread_type"` |
| `A_DEPRECIATION_CALC_TYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_CALC_TYPE](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_depreciation_calc_type"` |
| `A_DEPRECIATION_MANUAL_PERIOD` | `varchar` |  | accepted_values ['PR', 'YR'] | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_MANUAL_PERIOD](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_depreciation_manual_period"` |
| `A_QTY_ORIGINAL` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_QTY_ORIGINAL](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_qty_original"` |
| `A_QTY_CURRENT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_QTY_CURRENT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_qty_current"` |
| `A_PERIOD_START` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_PERIOD_START](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_period_start"` |
| `A_PERIOD_END` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_PERIOD_END](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_period_end"` |
| `A_PARENT_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_PARENT_ASSET_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_parent_asset_id"` |
| `A_DISPOSAL_REVENUE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_REVENUE](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_disposal_revenue"` |
| `A_DISPOSAL_LOSS` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_LOSS](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_disposal_loss"` |
| `A_DEPRECIATION_VARIABLE_PERC` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_VARIABLE_PERC](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_depreciation_variable_perc"` |
| `A_DEPRECIATION_TABLE_HEADER_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_TABLE_HEADER_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_depreciation_table_header_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."c_acctschema_id"` |
| `ASSETVALUEAMT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.ASSETVALUEAMT](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetvalueamt"` |
| `ASSETSERVICEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETSERVICEDATE](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetservicedate"` |
| `ASSETMARKETVALUEAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETMARKETVALUEAMT](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetmarketvalueamt"` |
| `ASSETDISPOSALDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETDISPOSALDATE](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetdisposaldate"` |
| `ASSETBOOKVALUEAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETBOOKVALUEAMT](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetbookvalueamt"` |
| `ASSETACCUMDEPRECIATIONAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETACCUMDEPRECIATIONAMT](../../../source/tables/adempiere.a_asset_change.md) | `latest."assetaccumdepreciationamt"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_ASSET_CHANGE.AD_USER_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."ad_user_id"` |
| `ISINPOSESSION` | `boolean` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ISINPOSESSION](../../../source/tables/adempiere.a_asset_change.md) | `CASE latest."isinposession" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFULLYDEPRECIATED` | `boolean` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ISFULLYDEPRECIATED](../../../source/tables/adempiere.a_asset_change.md) | `CASE latest."isfullydepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISPOSED` | `boolean` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ISDISPOSED](../../../source/tables/adempiere.a_asset_change.md) | `CASE latest."isdisposed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEPRECIATED` | `boolean` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ISDEPRECIATED](../../../source/tables/adempiere.a_asset_change.md) | `CASE latest."isdepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DEPRECIATIONTYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.DEPRECIATIONTYPE](../../../source/tables/adempiere.a_asset_change.md) | `latest."depreciationtype"` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.DATEACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."dateacct"` |
| `USEUNITS` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.USEUNITS](../../../source/tables/adempiere.a_asset_change.md) | `latest."useunits"` |
| `TEXTDETAILS` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET_CHANGE.TEXTDETAILS](../../../source/tables/adempiere.a_asset_change.md) | `latest."textdetails"` |
| `POSTINGTYPE` | `varchar` |  | accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_ASSET_CHANGE.POSTINGTYPE](../../../source/tables/adempiere.a_asset_change.md) | `latest."postingtype"` |
| `ISOWNED` | `boolean` |  |  | [ADEMPIERE.A_ASSET_CHANGE.ISOWNED](../../../source/tables/adempiere.a_asset_change.md) | `CASE latest."isowned" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CONVENTIONTYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.CONVENTIONTYPE](../../../source/tables/adempiere.a_asset_change.md) | `latest."conventiontype"` |
| `C_VALIDCOMBINATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_VALIDCOMBINATION_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."c_validcombination_id"` |
| `C_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_LOCATION_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."c_location_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."c_bpartner_location_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_BPARTNER_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."c_bpartner_id"` |
| `A_SPLIT_PERCENT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_SPLIT_PERCENT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_split_percent"` |
| `A_SALVAGE_VALUE` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_SALVAGE_VALUE](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_salvage_value"` |
| `A_REVAL_DEPEXP_OFFSET` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_DEPEXP_OFFSET](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_depexp_offset"` |
| `A_REVAL_COST_OFFSET_PRIOR` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET_PRIOR](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_cost_offset_prior"` |
| `A_REVAL_COST_OFFSET` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_cost_offset"` |
| `A_REVAL_CAL_METHOD` | `varchar` |  | accepted_values ['DFT', 'IDF', 'YBF'] | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_CAL_METHOD](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_cal_method"` |
| `A_REVAL_ACCUMDEP_OFFSET_PRIOR` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ACCUMDEP_OFFSET_PRIOR](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_accumdep_offset_prior"` |
| `A_REVAL_ACCUMDEP_OFFSET_CUR` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ACCUMDEP_OFFSET_CUR](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_accumdep_offset_cur"` |
| `A_DEPRECIATION_MANUAL_AMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_MANUAL_AMOUNT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_depreciation_manual_amount"` |
| `A_DEPRECIATION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_depreciation_acct"` |
| `A_ASSET_REVALDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_REVALDATE](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_revaldate"` |
| `A_ASSET_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_acct"` |
| `A_ASSET_ACCT_ID` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ACCT_ID](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_acct_id"` |
| `A_ASSET_CHANGE_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CHANGE_UU](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_asset_change_uu"` |
| `A_DISPOSAL_REVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_REVENUE_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_disposal_revenue_acct"` |
| `A_DISPOSAL_LOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_LOSS_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_disposal_loss_acct"` |
| `A_REVAL_DEPEXP_OFFSET_ACCT` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_DEPEXP_OFFSET_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_depexp_offset_acct"` |
| `A_REVAL_COST_OFFSET_PRIOR_ACCT` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET_PRIOR_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_cost_offset_prior_acct"` |
| `A_REVAL_COST_OFFSET_ACCT` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_cost_offset_acct"` |
| `A_REVAL_ADEP_OFFSET_PRIOR_ACCT` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ADEP_OFFSET_PRIOR_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_adep_offset_prior_acct"` |
| `A_REVAL_ADEP_OFFSET_CUR_ACCT` | `bigint` |  |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ADEP_OFFSET_CUR_ACCT](../../../source/tables/adempiere.a_asset_change.md) | `latest."a_reval_adep_offset_cur_acct"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_CHANGE_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_CHANGE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETCHANGE | — |
| `CHANGETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `CHANGETYPE` | accepted_values ['ADD', 'BAL', 'CRT', 'DEP', 'DIS', 'EXP', 'FOR', 'IMP', 'RVL', 'SET', 'SPL', 'TRN', 'UPD', 'USE'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_ASSET_RETIREMENT_ID` | relationships → ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID" | foreign-key | foreign key AARETIREMENT_AACHANGE | — |
| `A_ASSET_ADDITION_ID` | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID" | foreign-key | foreign key AAADDITION_AACHANGE | — |
| `A_ACCUMDEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AACCUMDEPRECIATION_AASSETCHANG | — |
| `A_DEPRECIATION_MANUAL_PERIOD` | accepted_values ['PR', 'YR'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_PARENT_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key APARENTASSET_AASSETCHANGE | — |
| `A_DEPRECIATION_TABLE_HEADER_ID` | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID" | foreign-key | foreign key ADEPRECIATIONTABLEHEADER_AASS2 | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_AASSETCHANGE | — |
| `ASSETVALUEAMT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_AASSETCHANGE | — |
| `TEXTDETAILS` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_VALIDCOMBINATION_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CVALIDCOMBINATI_AASSETCHANGE | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_AASSETCHANGE | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_AASSETCHANGE | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_AASSETCHANGE | — |
| `A_REVAL_CAL_METHOD` | accepted_values ['DFT', 'IDF', 'YBF'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_DEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADEPRECIATION_AASSETCHANGE | — |
| `A_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AASSETVC_AASSETCHANGE | — |
| `A_DISPOSAL_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALREVENUE_AASSETCHANGE | — |
| `A_DISPOSAL_LOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALLOSS_AASSETCHANGE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_CHANGE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_CHANGE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_CHANGE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_CHANGE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_ID",
    "CHANGETYPE",
    "CHANGEDATE",
    "CHANGEAMT",
    "USELIFEYEARS",
    "USELIFEMONTHS",
    "LIFEUSEUNITS",
    "ASSETDEPRECIATIONDATE",
    "A_ASSET_RETIREMENT_ID",
    "A_ASSET_ADDITION_ID",
    "SERNO",
    "LOT",
    "VERSIONNO",
    "A_ACCUMDEPRECIATION_ACCT",
    "A_ASSET_CREATEDATE",
    "A_ASSET_SPREAD_TYPE",
    "A_DEPRECIATION_CALC_TYPE",
    "A_DEPRECIATION_MANUAL_PERIOD",
    "A_QTY_ORIGINAL",
    "A_QTY_CURRENT",
    "A_PERIOD_START",
    "A_PERIOD_END",
    "A_PARENT_ASSET_ID",
    "A_DISPOSAL_REVENUE",
    "A_DISPOSAL_LOSS",
    "A_DEPRECIATION_VARIABLE_PERC",
    "A_DEPRECIATION_TABLE_HEADER_ID",
    "C_ACCTSCHEMA_ID",
    "ASSETVALUEAMT",
    "ASSETSERVICEDATE",
    "ASSETMARKETVALUEAMT",
    "ASSETDISPOSALDATE",
    "ASSETBOOKVALUEAMT",
    "ASSETACCUMDEPRECIATIONAMT",
    "AD_USER_ID",
    case "ISINPOSESSION" when 'Y' then true when 'N' then false end as "ISINPOSESSION",
    case "ISFULLYDEPRECIATED" when 'Y' then true when 'N' then false end as "ISFULLYDEPRECIATED",
    case "ISDISPOSED" when 'Y' then true when 'N' then false end as "ISDISPOSED",
    case "ISDEPRECIATED" when 'Y' then true when 'N' then false end as "ISDEPRECIATED",
    "DEPRECIATIONTYPE",
    "DATEACCT",
    "USEUNITS",
    "TEXTDETAILS",
    "POSTINGTYPE",
    case "ISOWNED" when 'Y' then true when 'N' then false end as "ISOWNED",
    "CONVENTIONTYPE",
    "C_VALIDCOMBINATION_ID",
    "C_LOCATION_ID",
    "C_BPARTNER_LOCATION_ID",
    "C_BPARTNER_ID",
    "A_SPLIT_PERCENT",
    "A_SALVAGE_VALUE",
    "A_REVAL_DEPEXP_OFFSET",
    "A_REVAL_COST_OFFSET_PRIOR",
    "A_REVAL_COST_OFFSET",
    "A_REVAL_CAL_METHOD",
    "A_REVAL_ACCUMDEP_OFFSET_PRIOR",
    "A_REVAL_ACCUMDEP_OFFSET_CUR",
    "A_DEPRECIATION_MANUAL_AMOUNT",
    "A_DEPRECIATION_ACCT",
    "A_ASSET_REVALDATE",
    "A_ASSET_ACCT",
    "A_ASSET_ACCT_ID",
    "A_ASSET_CHANGE_UU",
    "A_DISPOSAL_REVENUE_ACCT",
    "A_DISPOSAL_LOSS_ACCT",
    "A_REVAL_DEPEXP_OFFSET_ACCT",
    "A_REVAL_COST_OFFSET_PRIOR_ACCT",
    "A_REVAL_COST_OFFSET_ACCT",
    "A_REVAL_ADEP_OFFSET_PRIOR_ACCT",
    "A_REVAL_ADEP_OFFSET_CUR_ACCT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
