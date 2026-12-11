---
title: "ADEMPIERE__A_ASSET_GROUP_ACCT"
order: 465
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ae1ed0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_GROUP_ACCT

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_GROUP_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_GROUP_ACCT` |
| Relation | `silver_ADEMPIERE.A_ASSET_GROUP_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_GROUP_ACCT.sql` |
| Materialized | table |
| Key | A_ASSET_GROUP_ACCT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_GROUP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_ASSET_GROUP_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_asset_group_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.AD_ORG_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.ISACTIVE](../../../source/tables/adempiere.a_asset_group_acct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.CREATED](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.CREATEDBY](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.UPDATED](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.UPDATEDBY](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."updatedby"` |
| `A_ASSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_ASSET_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_asset_acct"` |
| `A_DEPRECIATION_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_acct"` |
| `A_ACCUMDEPRECIATION_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_ACCUMDEPRECIATION_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_accumdepreciation_acct"` |
| `A_DISPOSAL_LOSS` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DISPOSAL_LOSS](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_disposal_loss"` |
| `A_DISPOSAL_GAIN` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DISPOSAL_GAIN](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_disposal_gain"` |
| `A_DEPRECIATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_id"` |
| `A_ASSET_GROUP_ACCT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_ASSET_GROUP_ACCT_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_asset_group_acct_id"` |
| `A_DEPRECIATION_MANUAL_PERIOD` | `varchar` |  | accepted_values ['PR', 'YR'] | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_MANUAL_PERIOD](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_manual_period"` |
| `A_DEPRECIATION_VARIABLE_PERC` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_VARIABLE_PERC](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_variable_perc"` |
| `A_SPLIT_PERCENT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_SPLIT_PERCENT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_split_percent"` |
| `A_REVAL_DEPEXP_OFFSET` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_DEPEXP_OFFSET](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_depexp_offset"` |
| `A_REVAL_COST_OFFSET_PRIOR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_COST_OFFSET_PRIOR](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_cost_offset_prior"` |
| `A_REVAL_COST_OFFSET` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_COST_OFFSET](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_cost_offset"` |
| `A_REVAL_CAL_METHOD` | `varchar` |  | accepted_values ['DFT', 'IDF', 'YBF'] | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_CAL_METHOD](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_cal_method"` |
| `A_REVAL_ACCUMDEP_OFFSET_PRIOR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_ACCUMDEP_OFFSET_PRIOR](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_accumdep_offset_prior"` |
| `A_REVAL_ACCUMDEP_OFFSET_CUR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_ACCUMDEP_OFFSET_CUR](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_accumdep_offset_cur"` |
| `A_DISPOSAL_REVENUE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DISPOSAL_REVENUE](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_disposal_revenue"` |
| `USELIFEYEARS` | `decimal(38,0)` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.USELIFEYEARS](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."uselifeyears"` |
| `USELIFEMONTHS` | `bigint` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.USELIFEMONTHS](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."uselifemonths"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.PROCESSING](../../../source/tables/adempiere.a_asset_group_acct.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_ASSET_GROUP_ACCT.POSTINGTYPE](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."postingtype"` |
| `DEPRECIATIONTYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.DEPRECIATIONTYPE](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."depreciationtype"` |
| `CONVENTIONTYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.CONVENTIONTYPE](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."conventiontype"` |
| `A_DEPRECIATION_TABLE_HEADER_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_TABLE_HEADER_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_table_header_id"` |
| `A_DEPRECIATION_MANUAL_AMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_MANUAL_AMOUNT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_manual_amount"` |
| `A_DEPRECIATION_CALC_TYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_CALC_TYPE](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_calc_type"` |
| `A_ASSET_SPREAD_TYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_ASSET_SPREAD_TYPE](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_asset_spread_type"` |
| `A_REVAL_DEPEXP_OFFSET_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_DEPEXP_OFFSET_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_depexp_offset_acct"` |
| `A_REVAL_COST_OFFSET_PRIOR_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_COST_OFFSET_PRIOR_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_cost_offset_prior_acct"` |
| `A_REVAL_COST_OFFSET_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_COST_OFFSET_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_cost_offset_acct"` |
| `A_REVAL_ADEP_OFFSET_PRIOR_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_ADEP_OFFSET_PRIOR_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_adep_offset_prior_acct"` |
| `A_REVAL_ADEP_OFFSET_CUR_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_REVAL_ADEP_OFFSET_CUR_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_reval_adep_offset_cur_acct"` |
| `A_DISPOSAL_GAIN_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DISPOSAL_GAIN_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_disposal_gain_acct"` |
| `A_DEPRECIATION_METHOD_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_METHOD_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_method_id"` |
| `A_DEPRECIATION_CONV_F_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_CONV_F_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_conv_f_id"` |
| `A_DEPRECIATION_CONV_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_CONV_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_conv_id"` |
| `A_DEPRECIATION_METHOD_F_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_METHOD_F_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_method_f_id"` |
| `A_DEPRECIATION_VARIABLE_PERC_F` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_VARIABLE_PERC_F](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_variable_perc_f"` |
| `A_DEPRECIATION_F_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DEPRECIATION_F_ID](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_depreciation_f_id"` |
| `USELIFEYEARS_F` | `decimal(38,0)` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.USELIFEYEARS_F](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."uselifeyears_f"` |
| `USELIFEMONTHS_F` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP_ACCT.USELIFEMONTHS_F](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."uselifemonths_f"` |
| `A_DISPOSAL_REVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DISPOSAL_REVENUE_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_disposal_revenue_acct"` |
| `A_DISPOSAL_LOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_DISPOSAL_LOSS_ACCT](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_disposal_loss_acct"` |
| `A_ASSET_GROUP_ACCT_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP_ACCT.A_ASSET_GROUP_ACCT_UU](../../../source/tables/adempiere.a_asset_group_acct.md) | `latest."a_asset_group_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_GROUP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_GROUP_ID` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | foreign-key | foreign key AASSETGROUP_AASSETGROUPACCT | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_AASSETGROUPACCT | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AASSET_AASSETGROUPACCT | — |
| `A_DEPRECIATION_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_DEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADEPRECIATIONVC_AASSETGROUPACC | — |
| `A_ACCUMDEPRECIATION_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMDEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AACCUMDEPRECIATION_AASSETGROUP | — |
| `A_DEPRECIATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_DEPRECIATION_ID` | relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID" | foreign-key | foreign key ADEPRECIATION_AASSETGROUPACCT | — |
| `A_ASSET_GROUP_ACCT_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_GROUP_ACCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_DEPRECIATION_MANUAL_PERIOD` | accepted_values ['PR', 'YR'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_SPLIT_PERCENT` | not_null | not-null | the source column is NOT NULL | — |
| `A_REVAL_CAL_METHOD` | accepted_values ['DFT', 'IDF', 'YBF'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_DEPRECIATION_TABLE_HEADER_ID` | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID" | foreign-key | foreign key ADEPRECIATIONTABLEHEADER_AASS3 | — |
| `A_REVAL_DEPEXP_OFFSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AREVALDEPEXPOFFSET_AASSETGROUP | — |
| `A_REVAL_COST_OFFSET_PRIOR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AREVALCOSTOFFSETPRIOR_AASSETGR | — |
| `A_REVAL_COST_OFFSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AREVALCOSTOFFSET_AASSETGROUPAC | — |
| `A_REVAL_ADEP_OFFSET_PRIOR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AREVALADEPOFFSETPRIOR_AASSETGR | — |
| `A_REVAL_ADEP_OFFSET_CUR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AREVALADEPOFFSETCUR_AASSETGROU | — |
| `A_DISPOSAL_GAIN_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALGAIN_AASSETGROUPACCT | — |
| `A_DEPRECIATION_METHOD_ID` | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID" | foreign-key | foreign key ADEPRECIATIONMETHOD_AASSETGROU | — |
| `A_DEPRECIATION_CONV_F_ID` | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID" | foreign-key | foreign key ADEPRECIATIONCONVF_AASSETGROUP | — |
| `A_DEPRECIATION_CONV_ID` | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID" | foreign-key | foreign key ADEPRECIATIONCONV_AASSETGROUPA | — |
| `A_DEPRECIATION_METHOD_F_ID` | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID" | foreign-key | foreign key ADEPRECIATIONMETHODF_AASSETGRO | — |
| `A_DEPRECIATION_F_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_DEPRECIATION_F_ID` | relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID" | foreign-key | foreign key ADEPRECIATIONF_AASSETGROUPACCT | — |
| `USELIFEYEARS_F` | not_null | not-null | the source column is NOT NULL | — |
| `USELIFEMONTHS_F` | not_null | not-null | the source column is NOT NULL | — |
| `A_DISPOSAL_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALREVENUE_AASSETGROUPAC | — |
| `A_DISPOSAL_LOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALLOSS_AASSETGROUPACCT | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_GROUP_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_GROUP_ACCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_GROUP_ACCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_GROUP_ID",
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_ACCT",
    "A_DEPRECIATION_ACCT",
    "A_ACCUMDEPRECIATION_ACCT",
    "A_DISPOSAL_LOSS",
    "A_DISPOSAL_GAIN",
    "A_DEPRECIATION_ID",
    "A_ASSET_GROUP_ACCT_ID",
    "A_DEPRECIATION_MANUAL_PERIOD",
    "A_DEPRECIATION_VARIABLE_PERC",
    "A_SPLIT_PERCENT",
    "A_REVAL_DEPEXP_OFFSET",
    "A_REVAL_COST_OFFSET_PRIOR",
    "A_REVAL_COST_OFFSET",
    "A_REVAL_CAL_METHOD",
    "A_REVAL_ACCUMDEP_OFFSET_PRIOR",
    "A_REVAL_ACCUMDEP_OFFSET_CUR",
    "A_DISPOSAL_REVENUE",
    "USELIFEYEARS",
    "USELIFEMONTHS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "POSTINGTYPE",
    "DEPRECIATIONTYPE",
    "CONVENTIONTYPE",
    "A_DEPRECIATION_TABLE_HEADER_ID",
    "A_DEPRECIATION_MANUAL_AMOUNT",
    "A_DEPRECIATION_CALC_TYPE",
    "A_ASSET_SPREAD_TYPE",
    "A_REVAL_DEPEXP_OFFSET_ACCT",
    "A_REVAL_COST_OFFSET_PRIOR_ACCT",
    "A_REVAL_COST_OFFSET_ACCT",
    "A_REVAL_ADEP_OFFSET_PRIOR_ACCT",
    "A_REVAL_ADEP_OFFSET_CUR_ACCT",
    "A_DISPOSAL_GAIN_ACCT",
    "A_DEPRECIATION_METHOD_ID",
    "A_DEPRECIATION_CONV_F_ID",
    "A_DEPRECIATION_CONV_ID",
    "A_DEPRECIATION_METHOD_F_ID",
    "A_DEPRECIATION_VARIABLE_PERC_F",
    "A_DEPRECIATION_F_ID",
    "USELIFEYEARS_F",
    "USELIFEMONTHS_F",
    "A_DISPOSAL_REVENUE_ACCT",
    "A_DISPOSAL_LOSS_ACCT",
    "A_ASSET_GROUP_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
