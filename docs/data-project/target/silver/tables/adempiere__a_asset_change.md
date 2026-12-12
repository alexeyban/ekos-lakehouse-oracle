---
title: "ADEMPIERE__A_ASSET_CHANGE"
order: 459
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.46eb24
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_CHANGE

The silver table `silver_ADEMPIERE.A_ASSET_CHANGE` holds the source table `ADEMPIERE.A_ASSET_CHANGE` cleaned and typed for use: 79 column(s) checked by 33 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_CHANGE` |
| Relation | `silver_ADEMPIERE.A_ASSET_CHANGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_CHANGE.sql` |
| Materialized | table |
| Key | A_ASSET_CHANGE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_CHANGE_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CHANGE_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_change_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_CHANGE.AD_CLIENT_ID](../../../source/data-model/a/a_asset_change.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_CHANGE.AD_ORG_ID](../../../source/data-model/a/a_asset_change.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_CHANGE.ISACTIVE](../../../source/data-model/a/a_asset_change.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_CHANGE.CREATED](../../../source/data-model/a/a_asset_change.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_CHANGE.CREATEDBY](../../../source/data-model/a/a_asset_change.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_CHANGE.UPDATED](../../../source/data-model/a/a_asset_change.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_CHANGE.UPDATEDBY](../../../source/data-model/a/a_asset_change.md) | `latest."updatedby"` |
| `A_ASSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_id"` |
| `CHANGETYPE` | `varchar` | not_null, accepted values `ADD` Addition, `BAL` Balance, `CRT` Create, `DEP` Depreciation, `DIS` Disposal, `EXP` Expense, `FOR` Forecast, `IMP` Import, `RVL` Revaluation, `SET` Setup, `SPL` Split, `TRN` Transfer, `UPD` Update, `USE` Usage | [ADEMPIERE.A_ASSET_CHANGE.CHANGETYPE](../../../source/data-model/a/a_asset_change.md) | `latest."changetype"` |
| `CHANGEDATE` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.CHANGEDATE](../../../source/data-model/a/a_asset_change.md) | `latest."changedate"` |
| `CHANGEAMT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.CHANGEAMT](../../../source/data-model/a/a_asset_change.md) | `latest."changeamt"` |
| `USELIFEYEARS` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.USELIFEYEARS](../../../source/data-model/a/a_asset_change.md) | `latest."uselifeyears"` |
| `USELIFEMONTHS` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.USELIFEMONTHS](../../../source/data-model/a/a_asset_change.md) | `latest."uselifemonths"` |
| `LIFEUSEUNITS` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.LIFEUSEUNITS](../../../source/data-model/a/a_asset_change.md) | `latest."lifeuseunits"` |
| `ASSETDEPRECIATIONDATE` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETDEPRECIATIONDATE](../../../source/data-model/a/a_asset_change.md) | `latest."assetdepreciationdate"` |
| `A_ASSET_RETIREMENT_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_RETIREMENT_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_retirement_id"` |
| `A_ASSET_ADDITION_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ADDITION_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_addition_id"` |
| `SERNO` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.SERNO](../../../source/data-model/a/a_asset_change.md) | `latest."serno"` |
| `LOT` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.LOT](../../../source/data-model/a/a_asset_change.md) | `latest."lot"` |
| `VERSIONNO` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.VERSIONNO](../../../source/data-model/a/a_asset_change.md) | `latest."versionno"` |
| `A_ACCUMDEPRECIATION_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ACCUMDEPRECIATION_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_accumdepreciation_acct"` |
| `A_ASSET_CREATEDATE` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CREATEDATE](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_createdate"` |
| `A_ASSET_SPREAD_TYPE` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_SPREAD_TYPE](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_spread_type"` |
| `A_DEPRECIATION_CALC_TYPE` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_CALC_TYPE](../../../source/data-model/a/a_asset_change.md) | `latest."a_depreciation_calc_type"` |
| `A_DEPRECIATION_MANUAL_PERIOD` | `varchar` | accepted values `PR` Period, `YR` Yearly | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_MANUAL_PERIOD](../../../source/data-model/a/a_asset_change.md) | `latest."a_depreciation_manual_period"` |
| `A_QTY_ORIGINAL` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_QTY_ORIGINAL](../../../source/data-model/a/a_asset_change.md) | `latest."a_qty_original"` |
| `A_QTY_CURRENT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_QTY_CURRENT](../../../source/data-model/a/a_asset_change.md) | `latest."a_qty_current"` |
| `A_PERIOD_START` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_PERIOD_START](../../../source/data-model/a/a_asset_change.md) | `latest."a_period_start"` |
| `A_PERIOD_END` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_PERIOD_END](../../../source/data-model/a/a_asset_change.md) | `latest."a_period_end"` |
| `A_PARENT_ASSET_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_PARENT_ASSET_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_parent_asset_id"` |
| `A_DISPOSAL_REVENUE` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_REVENUE](../../../source/data-model/a/a_asset_change.md) | `latest."a_disposal_revenue"` |
| `A_DISPOSAL_LOSS` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_LOSS](../../../source/data-model/a/a_asset_change.md) | `latest."a_disposal_loss"` |
| `A_DEPRECIATION_VARIABLE_PERC` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_VARIABLE_PERC](../../../source/data-model/a/a_asset_change.md) | `latest."a_depreciation_variable_perc"` |
| `A_DEPRECIATION_TABLE_HEADER_ID` | `bigint` | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_TABLE_HEADER_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_depreciation_table_header_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_ACCTSCHEMA_ID](../../../source/data-model/a/a_asset_change.md) | `latest."c_acctschema_id"` |
| `ASSETVALUEAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.A_ASSET_CHANGE.ASSETVALUEAMT](../../../source/data-model/a/a_asset_change.md) | `latest."assetvalueamt"` |
| `ASSETSERVICEDATE` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETSERVICEDATE](../../../source/data-model/a/a_asset_change.md) | `latest."assetservicedate"` |
| `ASSETMARKETVALUEAMT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETMARKETVALUEAMT](../../../source/data-model/a/a_asset_change.md) | `latest."assetmarketvalueamt"` |
| `ASSETDISPOSALDATE` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETDISPOSALDATE](../../../source/data-model/a/a_asset_change.md) | `latest."assetdisposaldate"` |
| `ASSETBOOKVALUEAMT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETBOOKVALUEAMT](../../../source/data-model/a/a_asset_change.md) | `latest."assetbookvalueamt"` |
| `ASSETACCUMDEPRECIATIONAMT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.ASSETACCUMDEPRECIATIONAMT](../../../source/data-model/a/a_asset_change.md) | `latest."assetaccumdepreciationamt"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_ASSET_CHANGE.AD_USER_ID](../../../source/data-model/a/a_asset_change.md) | `latest."ad_user_id"` |
| `ISINPOSESSION` | `boolean` |  | [ADEMPIERE.A_ASSET_CHANGE.ISINPOSESSION](../../../source/data-model/a/a_asset_change.md) | `CASE latest."isinposession" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFULLYDEPRECIATED` | `boolean` |  | [ADEMPIERE.A_ASSET_CHANGE.ISFULLYDEPRECIATED](../../../source/data-model/a/a_asset_change.md) | `CASE latest."isfullydepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISPOSED` | `boolean` |  | [ADEMPIERE.A_ASSET_CHANGE.ISDISPOSED](../../../source/data-model/a/a_asset_change.md) | `CASE latest."isdisposed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEPRECIATED` | `boolean` |  | [ADEMPIERE.A_ASSET_CHANGE.ISDEPRECIATED](../../../source/data-model/a/a_asset_change.md) | `CASE latest."isdepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DEPRECIATIONTYPE` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.DEPRECIATIONTYPE](../../../source/data-model/a/a_asset_change.md) | `latest."depreciationtype"` |
| `DATEACCT` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.DATEACCT](../../../source/data-model/a/a_asset_change.md) | `latest."dateacct"` |
| `USEUNITS` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.USEUNITS](../../../source/data-model/a/a_asset_change.md) | `latest."useunits"` |
| `TEXTDETAILS` | `varchar` | not_null | [ADEMPIERE.A_ASSET_CHANGE.TEXTDETAILS](../../../source/data-model/a/a_asset_change.md) | `latest."textdetails"` |
| `POSTINGTYPE` | `varchar` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_ASSET_CHANGE.POSTINGTYPE](../../../source/data-model/a/a_asset_change.md) | `latest."postingtype"` |
| `ISOWNED` | `boolean` |  | [ADEMPIERE.A_ASSET_CHANGE.ISOWNED](../../../source/data-model/a/a_asset_change.md) | `CASE latest."isowned" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CONVENTIONTYPE` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.CONVENTIONTYPE](../../../source/data-model/a/a_asset_change.md) | `latest."conventiontype"` |
| `C_VALIDCOMBINATION_ID` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_VALIDCOMBINATION_ID](../../../source/data-model/a/a_asset_change.md) | `latest."c_validcombination_id"` |
| `C_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_LOCATION_ID](../../../source/data-model/a/a_asset_change.md) | `latest."c_location_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_BPARTNER_LOCATION_ID](../../../source/data-model/a/a_asset_change.md) | `latest."c_bpartner_location_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_ASSET_CHANGE.C_BPARTNER_ID](../../../source/data-model/a/a_asset_change.md) | `latest."c_bpartner_id"` |
| `A_SPLIT_PERCENT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_SPLIT_PERCENT](../../../source/data-model/a/a_asset_change.md) | `latest."a_split_percent"` |
| `A_SALVAGE_VALUE` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_SALVAGE_VALUE](../../../source/data-model/a/a_asset_change.md) | `latest."a_salvage_value"` |
| `A_REVAL_DEPEXP_OFFSET` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_DEPEXP_OFFSET](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_depexp_offset"` |
| `A_REVAL_COST_OFFSET_PRIOR` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET_PRIOR](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_cost_offset_prior"` |
| `A_REVAL_COST_OFFSET` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_cost_offset"` |
| `A_REVAL_CAL_METHOD` | `varchar` | accepted values `DFT` Default, `IDF` Inception to date, `YBF` Year Balances | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_CAL_METHOD](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_cal_method"` |
| `A_REVAL_ACCUMDEP_OFFSET_PRIOR` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ACCUMDEP_OFFSET_PRIOR](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_accumdep_offset_prior"` |
| `A_REVAL_ACCUMDEP_OFFSET_CUR` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ACCUMDEP_OFFSET_CUR](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_accumdep_offset_cur"` |
| `A_DEPRECIATION_MANUAL_AMOUNT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_MANUAL_AMOUNT](../../../source/data-model/a/a_asset_change.md) | `latest."a_depreciation_manual_amount"` |
| `A_DEPRECIATION_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DEPRECIATION_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_depreciation_acct"` |
| `A_ASSET_REVALDATE` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_REVALDATE](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_revaldate"` |
| `A_ASSET_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_acct"` |
| `A_ASSET_ACCT_ID` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_ACCT_ID](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_acct_id"` |
| `A_ASSET_CHANGE_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_CHANGE.A_ASSET_CHANGE_UU](../../../source/data-model/a/a_asset_change.md) | `latest."a_asset_change_uu"` |
| `A_DISPOSAL_REVENUE_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_REVENUE_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_disposal_revenue_acct"` |
| `A_DISPOSAL_LOSS_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_CHANGE.A_DISPOSAL_LOSS_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_disposal_loss_acct"` |
| `A_REVAL_DEPEXP_OFFSET_ACCT` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_DEPEXP_OFFSET_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_depexp_offset_acct"` |
| `A_REVAL_COST_OFFSET_PRIOR_ACCT` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET_PRIOR_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_cost_offset_prior_acct"` |
| `A_REVAL_COST_OFFSET_ACCT` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_COST_OFFSET_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_cost_offset_acct"` |
| `A_REVAL_ADEP_OFFSET_PRIOR_ACCT` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ADEP_OFFSET_PRIOR_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_adep_offset_prior_acct"` |
| `A_REVAL_ADEP_OFFSET_CUR_ACCT` | `bigint` |  | [ADEMPIERE.A_ASSET_CHANGE.A_REVAL_ADEP_OFFSET_CUR_ACCT](../../../source/data-model/a/a_asset_change.md) | `latest."a_reval_adep_offset_cur_acct"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_CHANGE_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_CHANGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETCHANGE |
| `CHANGETYPE` | not_null | not-null | the source column is NOT NULL |
| `CHANGETYPE` | accepted values `ADD` Addition, `BAL` Balance, `CRT` Create, `DEP` Depreciation, `DIS` Disposal, `EXP` Expense, `FOR` Forecast, `IMP` Import, `RVL` Revaluation, `SET` Setup, `SPL` Split, `TRN` Transfer, `UPD` Update, `USE` Usage | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_ASSET_RETIREMENT_ID` | relationships → ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID" | foreign-key | foreign key AARETIREMENT_AACHANGE |
| `A_ASSET_ADDITION_ID` | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID" | foreign-key | foreign key AAADDITION_AACHANGE |
| `A_ACCUMDEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AACCUMDEPRECIATION_AASSETCHANG |
| `A_DEPRECIATION_MANUAL_PERIOD` | accepted values `PR` Period, `YR` Yearly | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_PARENT_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key APARENTASSET_AASSETCHANGE |
| `A_DEPRECIATION_TABLE_HEADER_ID` | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID" | foreign-key | foreign key ADEPRECIATIONTABLEHEADER_AASS2 |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_AASSETCHANGE |
| `ASSETVALUEAMT` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_AASSETCHANGE |
| `TEXTDETAILS` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_VALIDCOMBINATION_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CVALIDCOMBINATI_AASSETCHANGE |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_AASSETCHANGE |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_AASSETCHANGE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_AASSETCHANGE |
| `A_REVAL_CAL_METHOD` | accepted values `DFT` Default, `IDF` Inception to date, `YBF` Year Balances | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_DEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADEPRECIATION_AASSETCHANGE |
| `A_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AASSETVC_AASSETCHANGE |
| `A_DISPOSAL_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALREVENUE_AASSETCHANGE |
| `A_DISPOSAL_LOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALLOSS_AASSETCHANGE |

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
