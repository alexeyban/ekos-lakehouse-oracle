---
title: "ADEMPIERE__A_ASSET_TRANSFER"
order: 479
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.06feab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_TRANSFER

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_TRANSFER](../../../source/tables/adempiere.a_asset_transfer.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_TRANSFER` |
| Relation | `silver_ADEMPIERE.A_ASSET_TRANSFER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_TRANSFER.sql` |
| Materialized | table |
| Key | A_ASSET_TRANSFER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_ACCT_ID` | `bigint` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_ACCT_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_acct_id"` |
| `A_ASSET_TRANSFER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_TRANSFER_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_transfer_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.AD_ORG_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."ad_org_id"` |
| `A_ACCUMDEPRECIATION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_ACCUMDEPRECIATION_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_accumdepreciation_acct"` |
| `A_ASSET_ACCT_NEW` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_ACCT_NEW](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_acct_new"` |
| `A_DEPRECIATION_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_DEPRECIATION_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_depreciation_acct"` |
| `A_DEPRECIATION_ACCT_STR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DEPRECIATION_ACCT_STR](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_depreciation_acct_str"` |
| `A_DISPOSAL_LOSS_NEW` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_LOSS_NEW](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_loss_new"` |
| `A_TRANSFER_BALANCE_IS` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.A_TRANSFER_BALANCE_IS](../../../source/tables/adempiere.a_asset_transfer.md) | `CASE latest."a_transfer_balance_is" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_TRANSFER_BALANCE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.A_TRANSFER_BALANCE](../../../source/tables/adempiere.a_asset_transfer.md) | `CASE latest."a_transfer_balance" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_SPLIT_PERCENT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.A_SPLIT_PERCENT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_split_percent"` |
| `A_PERIOD_START` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.A_PERIOD_START](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_period_start"` |
| `A_PERIOD_END` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.A_PERIOD_END](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_period_end"` |
| `A_DISPOSAL_REVENUE_STR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_REVENUE_STR](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_revenue_str"` |
| `A_DISPOSAL_REVENUE_NEW` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_REVENUE_NEW](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_revenue_new"` |
| `A_DISPOSAL_REVENUE` | `bigint` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_REVENUE](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_revenue"` |
| `A_DISPOSAL_LOSS_STR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_LOSS_STR](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_loss_str"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.UPDATEDBY](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.UPDATED](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."updated"` |
| `PROCESSING` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.PROCESSING](../../../source/tables/adempiere.a_asset_transfer.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.PROCESSED](../../../source/tables/adempiere.a_asset_transfer.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_ASSET_TRANSFER.POSTINGTYPE](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."postingtype"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.ISACTIVE](../../../source/tables/adempiere.a_asset_transfer.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.DATEACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."dateacct"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.CREATEDBY](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."createdby"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_TRANSFER.CREATED](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."created"` |
| `C_PERIOD_ID` | `bigint` |  | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.A_ASSET_TRANSFER.C_PERIOD_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."c_period_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.A_ASSET_TRANSFER.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."c_acctschema_id"` |
| `A_DISPOSAL_LOSS` | `bigint` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_LOSS](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_loss"` |
| `A_DEPRECIATION_ACCT_NEW` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_DEPRECIATION_ACCT_NEW](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_depreciation_acct_new"` |
| `A_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_ID](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_id"` |
| `A_ASSET_ACCT_STR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_ACCT_STR](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_acct_str"` |
| `A_ACCUMDEPRECIATION_ACCT_NEW` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ACCUMDEPRECIATION_ACCT_NEW](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_accumdepreciation_acct_new"` |
| `A_ACCUMDEPRECIATION_ACCT_STR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ACCUMDEPRECIATION_ACCT_STR](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_accumdepreciation_acct_str"` |
| `A_ASSET_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_acct"` |
| `A_ASSET_TRANSFER_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_TRANSFER_UU](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_transfer_uu"` |
| `A_ACCUMDEPRECIATION_NEW_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_ACCUMDEPRECIATION_NEW_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_accumdepreciation_new_acct"` |
| `A_DEPRECIATION_NEW_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_DEPRECIATION_NEW_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_depreciation_new_acct"` |
| `A_DISPOSAL_LOSS_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_LOSS_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_loss_acct"` |
| `A_DISPOSAL_REVENUE_NEW_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_REVENUE_NEW_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_revenue_new_acct"` |
| `A_DISPOSAL_REVENUE_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_REVENUE_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_revenue_acct"` |
| `A_DISPOSAL_LOSS_NEW_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_DISPOSAL_LOSS_NEW_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_disposal_loss_new_acct"` |
| `A_ASSET_NEW_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.A_ASSET_TRANSFER.A_ASSET_NEW_ACCT](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_asset_new_acct"` |
| `DOCACTION` | `varchar` |  | not_null, accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.A_ASSET_TRANSFER.DOCACTION](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` |  | not_null, accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.A_ASSET_TRANSFER.DOCSTATUS](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."docstatus"` |
| `POSTED` | `boolean` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.POSTED](../../../source/tables/adempiere.a_asset_transfer.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_CAPVSEXP` | `varchar` |  | not_null, accepted_values ['Cap', 'Exp'] | [ADEMPIERE.A_ASSET_TRANSFER.A_CAPVSEXP](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_capvsexp"` |
| `A_ACCUMULATED_DEPR_F` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.A_ACCUMULATED_DEPR_F](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."a_accumulated_depr_f"` |
| `DOCUMENTNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.DOCUMENTNO](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."documentno"` |
| `DATEDOC` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.DATEDOC](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."datedoc"` |
| `PROCESSEDON` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET_TRANSFER.PROCESSEDON](../../../source/tables/adempiere.a_asset_transfer.md) | `latest."processedon"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_TRANSFER_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_TRANSFER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMDEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AACCUMDEPRECIATION_AASSETTRANS | — |
| `A_DEPRECIATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADEPRECIATION_AASSETTRANSFER | — |
| `A_TRANSFER_BALANCE_IS` | not_null | not-null | the source column is NOT NULL | — |
| `A_TRANSFER_BALANCE` | not_null | not-null | the source column is NOT NULL | — |
| `A_SPLIT_PERCENT` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_START` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_END` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_AASSETTRANSFER | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_AASSETTRANSFER | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETTRANSFER | — |
| `A_ASSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AASSETVC_AASSETTRANSFER | — |
| `A_ACCUMDEPRECIATION_NEW_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_ACCUMDEPRECIATION_NEW_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AACCUMDEPRECIATIONNEW_AASSETTR | — |
| `A_DEPRECIATION_NEW_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_DEPRECIATION_NEW_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADEPRECIATIONNEW_AASSETTRANSFE | — |
| `A_DISPOSAL_LOSS_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALLOSS_AASSETTRANSFER | — |
| `A_DISPOSAL_REVENUE_NEW_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_DISPOSAL_REVENUE_NEW_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALREVENUENEW_AASSETTRAN | — |
| `A_DISPOSAL_REVENUE_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALREVENUE_AASSETTRANSFE | — |
| `A_DISPOSAL_LOSS_NEW_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_DISPOSAL_LOSS_NEW_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key ADISPOSALLOSSNEW_AASSETTRANSFE | — |
| `A_ASSET_NEW_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_NEW_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key AASSETNEW_AASSETTRANSFER | — |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_CAPVSEXP` | not_null | not-null | the source column is NOT NULL | — |
| `A_CAPVSEXP` | accepted_values ['Cap', 'Exp'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_TRANSFER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_TRANSFER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_TRANSFER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_ACCT_ID",
    "A_ASSET_TRANSFER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_ACCUMDEPRECIATION_ACCT",
    "A_ASSET_ACCT_NEW",
    "A_DEPRECIATION_ACCT",
    "A_DEPRECIATION_ACCT_STR",
    "A_DISPOSAL_LOSS_NEW",
    case "A_TRANSFER_BALANCE_IS" when 'Y' then true when 'N' then false end as "A_TRANSFER_BALANCE_IS",
    case "A_TRANSFER_BALANCE" when 'Y' then true when 'N' then false end as "A_TRANSFER_BALANCE",
    "A_SPLIT_PERCENT",
    "A_PERIOD_START",
    "A_PERIOD_END",
    "A_DISPOSAL_REVENUE_STR",
    "A_DISPOSAL_REVENUE_NEW",
    "A_DISPOSAL_REVENUE",
    "A_DISPOSAL_LOSS_STR",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "POSTINGTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "DATEACCT",
    "CREATEDBY",
    "CREATED",
    "C_PERIOD_ID",
    "C_ACCTSCHEMA_ID",
    "A_DISPOSAL_LOSS",
    "A_DEPRECIATION_ACCT_NEW",
    "A_ASSET_ID",
    "A_ASSET_ACCT_STR",
    "A_ACCUMDEPRECIATION_ACCT_NEW",
    "A_ACCUMDEPRECIATION_ACCT_STR",
    "A_ASSET_ACCT",
    "A_ASSET_TRANSFER_UU",
    "A_ACCUMDEPRECIATION_NEW_ACCT",
    "A_DEPRECIATION_NEW_ACCT",
    "A_DISPOSAL_LOSS_ACCT",
    "A_DISPOSAL_REVENUE_NEW_ACCT",
    "A_DISPOSAL_REVENUE_ACCT",
    "A_DISPOSAL_LOSS_NEW_ACCT",
    "A_ASSET_NEW_ACCT",
    "DOCACTION",
    "DOCSTATUS",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "A_CAPVSEXP",
    "A_ACCUMULATED_DEPR_F",
    "DOCUMENTNO",
    "DATEDOC",
    "PROCESSEDON",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
