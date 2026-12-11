---
title: "ADEMPIERE__A_DEPRECIATION_EXP"
order: 486
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a2846a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_DEPRECIATION_EXP

|  |  |
|---|---|
| Source | [ADEMPIERE.A_DEPRECIATION_EXP](../../../source/tables/adempiere.a_depreciation_exp.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_DEPRECIATION_EXP` |
| Relation | `silver_ADEMPIERE.A_DEPRECIATION_EXP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_DEPRECIATION_EXP.sql` |
| Materialized | table |
| Key | A_DEPRECIATION_EXP_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_DEPRECIATION_EXP_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_DEPRECIATION_EXP.A_DEPRECIATION_EXP_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_depreciation_exp_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.AD_CLIENT_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.AD_ORG_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."ad_org_id"` |
| `A_ENTRY_TYPE` | `varchar` |  | not_null, accepted_values ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN'] | [ADEMPIERE.A_DEPRECIATION_EXP.A_ENTRY_TYPE](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_entry_type"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.CREATED](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."created"` |
| `DATEACCT` | `timestamp(6)` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.DATEACCT](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."dateacct"` |
| `EXPENSE` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.EXPENSE](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."expense"` |
| `ISDEPRECIATED` | `boolean` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.ISDEPRECIATED](../../../source/tables/adempiere.a_depreciation_exp.md) | `CASE bronze."isdepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.PROCESSED](../../../source/tables/adempiere.a_depreciation_exp.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.UPDATEDBY](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.UPDATED](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."updated"` |
| `POSTINGTYPE` | `varchar` |  | accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_DEPRECIATION_EXP.POSTINGTYPE](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."postingtype"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.ISACTIVE](../../../source/tables/adempiere.a_depreciation_exp.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.DESCRIPTION](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."description"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.CREATEDBY](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."createdby"` |
| `A_PERIOD` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.A_PERIOD](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_period"` |
| `A_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_id"` |
| `A_DEPRECIATION_EXP_UU` | `varchar` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.A_DEPRECIATION_EXP_UU](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_depreciation_exp_uu"` |
| `DR_ACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.DR_ACCOUNT_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."dr_account_id"` |
| `CR_ACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.CR_ACCOUNT_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."cr_account_id"` |
| `EXPENSE_F` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.EXPENSE_F](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."expense_f"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.PROCESSING](../../../source/tables/adempiere.a_depreciation_exp.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.HELP](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."help"` |
| `A_ASSET_COST` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_COST](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_cost"` |
| `A_ACCUMULATED_DEPR` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.A_ACCUMULATED_DEPR](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_accumulated_depr"` |
| `A_ACCUMULATED_DEPR_F` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.A_ACCUMULATED_DEPR_F](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_accumulated_depr_f"` |
| `USELIFEMONTHS` | `bigint` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.USELIFEMONTHS](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."uselifemonths"` |
| `USELIFEMONTHS_F` | `bigint` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.USELIFEMONTHS_F](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."uselifemonths_f"` |
| `A_ASSET_REMAINING` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_REMAINING](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_remaining"` |
| `A_ASSET_REMAINING_F` | `decimal(38,10)` |  |  | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_REMAINING_F](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_remaining_f"` |
| `A_ASSET_COST_DELTA` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_COST_DELTA](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_cost_delta"` |
| `A_ACCUMULATED_DEPR_DELTA` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.A_ACCUMULATED_DEPR_DELTA](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_accumulated_depr_delta"` |
| `A_ACCUMULATED_DEPR_F_DELTA` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_EXP.A_ACCUMULATED_DEPR_F_DELTA](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_accumulated_depr_f_delta"` |
| `A_ASSET_ADDITION_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_ADDITION_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_addition_id"` |
| `A_ASSET_DISPOSED_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_DISPOSED."A_ASSET_DISPOSED_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.A_ASSET_DISPOSED_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_asset_disposed_id"` |
| `A_DEPRECIATION_ENTRY_ID` | `bigint` |  | relationships → ADEMPIERE__A_DEPRECIATION_ENTRY."A_DEPRECIATION_ENTRY_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.A_DEPRECIATION_ENTRY_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_depreciation_entry_id"` |
| `A_ACCOUNT_NUMBER_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.A_ACCOUNT_NUMBER_ACCT](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."a_account_number_acct"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_DEPRECIATION_EXP.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.a_depreciation_exp.md) | `bronze."c_acctschema_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_DEPRECIATION_EXP_ID` | unique | primary-key | the source's primary key | — |
| `A_DEPRECIATION_EXP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ENTRY_TYPE` | not_null | not-null | the source column is NOT NULL | — |
| `A_ENTRY_TYPE` | accepted_values ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `EXPENSE` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEPRECIATED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_ADEPRECIATIONEXP | — |
| `DR_ACCOUNT_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key DRACCOU_ADEPRECIATIONEXP | — |
| `CR_ACCOUNT_ID` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key CRACCOU_ADEPRECIATIONEXP | — |
| `EXPENSE_F` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_COST_DELTA` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMULATED_DEPR_DELTA` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMULATED_DEPR_F_DELTA` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ADDITION_ID` | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID" | foreign-key | foreign key AASSETADDITION_ADEPRECIATIONEX | — |
| `A_ASSET_DISPOSED_ID` | relationships → ADEMPIERE__A_ASSET_DISPOSED."A_ASSET_DISPOSED_ID" | foreign-key | foreign key AASSETDISPOSED_ADEPRECIATIONEX | — |
| `A_DEPRECIATION_ENTRY_ID` | relationships → ADEMPIERE__A_DEPRECIATION_ENTRY."A_DEPRECIATION_ENTRY_ID" | foreign-key | foreign key ADEPRECIATIONENTRY_ADEPRECIATI | — |
| `A_ACCOUNT_NUMBER_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AACCOUNTNUMBER_ADEPRECIATIONEX | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_ADEPRECIATIONEXP | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_DEPRECIATION_EXP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_DEPRECIATION_EXP') }}
)

select
    "A_DEPRECIATION_EXP_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_ENTRY_TYPE",
    "CREATED",
    "DATEACCT",
    "EXPENSE",
    case "ISDEPRECIATED" when 'Y' then true when 'N' then false end as "ISDEPRECIATED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "UPDATEDBY",
    "UPDATED",
    "POSTINGTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "DESCRIPTION",
    "CREATEDBY",
    "A_PERIOD",
    "A_ASSET_ID",
    "A_DEPRECIATION_EXP_UU",
    "DR_ACCOUNT_ID",
    "CR_ACCOUNT_ID",
    "EXPENSE_F",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "HELP",
    "A_ASSET_COST",
    "A_ACCUMULATED_DEPR",
    "A_ACCUMULATED_DEPR_F",
    "USELIFEMONTHS",
    "USELIFEMONTHS_F",
    "A_ASSET_REMAINING",
    "A_ASSET_REMAINING_F",
    "A_ASSET_COST_DELTA",
    "A_ACCUMULATED_DEPR_DELTA",
    "A_ACCUMULATED_DEPR_F_DELTA",
    "A_ASSET_ADDITION_ID",
    "A_ASSET_DISPOSED_ID",
    "A_DEPRECIATION_ENTRY_ID",
    "A_ACCOUNT_NUMBER_ACCT",
    "C_ACCTSCHEMA_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
