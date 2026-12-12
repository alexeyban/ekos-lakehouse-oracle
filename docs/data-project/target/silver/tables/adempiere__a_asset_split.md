---
title: "ADEMPIERE__A_ASSET_SPLIT"
order: 477
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.738787
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_SPLIT

The silver table `silver_ADEMPIERE.A_ASSET_SPLIT` holds the source table `ADEMPIERE.A_ASSET_SPLIT` cleaned and typed for use: 26 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_SPLIT](../../../source/data-model/a/a_asset_split.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_SPLIT` |
| Relation | `silver_ADEMPIERE.A_ASSET_SPLIT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_SPLIT.sql` |
| Materialized | table |
| Key | A_ASSET_SPLIT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_SPLIT_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_SPLIT.A_ASSET_SPLIT_ID](../../../source/data-model/a/a_asset_split.md) | `latest."a_asset_split_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.AD_CLIENT_ID](../../../source/data-model/a/a_asset_split.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.AD_ORG_ID](../../../source/data-model/a/a_asset_split.md) | `latest."ad_org_id"` |
| `A_AMOUNT_SPLIT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_SPLIT.A_AMOUNT_SPLIT](../../../source/data-model/a/a_asset_split.md) | `latest."a_amount_split"` |
| `A_ASSET_ACCT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.A_ASSET_ACCT_ID](../../../source/data-model/a/a_asset_split.md) | `latest."a_asset_acct_id"` |
| `A_PERCENT_ORIGINAL` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_SPLIT.A_PERCENT_ORIGINAL](../../../source/data-model/a/a_asset_split.md) | `latest."a_percent_original"` |
| `A_QTY_CURRENT` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_SPLIT.A_QTY_CURRENT](../../../source/data-model/a/a_asset_split.md) | `latest."a_qty_current"` |
| `A_SPLIT_TYPE` | `varchar` | not_null, accepted values `AMT` Amount, `PER` Percentage, `QTY` Quantity | [ADEMPIERE.A_ASSET_SPLIT.A_SPLIT_TYPE](../../../source/data-model/a/a_asset_split.md) | `latest."a_split_type"` |
| `C_PERIOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.A_ASSET_SPLIT.C_PERIOD_ID](../../../source/data-model/a/a_asset_split.md) | `latest."c_period_id"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.UPDATEDBY](../../../source/data-model/a/a_asset_split.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_SPLIT.UPDATED](../../../source/data-model/a/a_asset_split.md) | `latest."updated"` |
| `PROCESSING` | `boolean` | not_null | [ADEMPIERE.A_ASSET_SPLIT.PROCESSING](../../../source/data-model/a/a_asset_split.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_SPLIT.PROCESSED](../../../source/data-model/a/a_asset_split.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_ASSET_SPLIT.POSTINGTYPE](../../../source/data-model/a/a_asset_split.md) | `latest."postingtype"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_SPLIT.ISACTIVE](../../../source/data-model/a/a_asset_split.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_SPLIT.DATEACCT](../../../source/data-model/a/a_asset_split.md) | `latest."dateacct"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.CREATEDBY](../../../source/data-model/a/a_asset_split.md) | `latest."createdby"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_SPLIT.CREATED](../../../source/data-model/a/a_asset_split.md) | `latest."created"` |
| `A_TRANSFER_BALANCE_IS` | `boolean` | not_null | [ADEMPIERE.A_ASSET_SPLIT.A_TRANSFER_BALANCE_IS](../../../source/data-model/a/a_asset_split.md) | `CASE latest."a_transfer_balance_is" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_QTY_SPLIT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_SPLIT.A_QTY_SPLIT](../../../source/data-model/a/a_asset_split.md) | `latest."a_qty_split"` |
| `A_PERCENT_SPLIT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_SPLIT.A_PERCENT_SPLIT](../../../source/data-model/a/a_asset_split.md) | `latest."a_percent_split"` |
| `A_DEPRECIATION_WORKFILE_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.A_DEPRECIATION_WORKFILE_ID](../../../source/data-model/a/a_asset_split.md) | `latest."a_depreciation_workfile_id"` |
| `A_ASSET_COST` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_SPLIT.A_ASSET_COST](../../../source/data-model/a/a_asset_split.md) | `latest."a_asset_cost"` |
| `A_ASSET_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_SPLIT.A_ASSET_ID](../../../source/data-model/a/a_asset_split.md) | `latest."a_asset_id"` |
| `A_ASSET_ID_TO` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_SPLIT.A_ASSET_ID_TO](../../../source/data-model/a/a_asset_split.md) | `latest."a_asset_id_to"` |
| `A_ASSET_SPLIT_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_SPLIT.A_ASSET_SPLIT_UU](../../../source/data-model/a/a_asset_split.md) | `latest."a_asset_split_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_SPLIT_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_SPLIT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ACCT_ID` | not_null | not-null | the source column is NOT NULL |
| `A_QTY_CURRENT` | not_null | not-null | the source column is NOT NULL |
| `A_SPLIT_TYPE` | not_null | not-null | the source column is NOT NULL |
| `A_SPLIT_TYPE` | accepted values `AMT` Amount, `PER` Percentage, `QTY` Quantity | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_AASSETSPLIT |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSING` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `A_TRANSFER_BALANCE_IS` | not_null | not-null | the source column is NOT NULL |
| `A_DEPRECIATION_WORKFILE_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID_TO` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSETID_AASSETSPLIT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_SPLIT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_SPLIT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_SPLIT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_SPLIT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_AMOUNT_SPLIT",
    "A_ASSET_ACCT_ID",
    "A_PERCENT_ORIGINAL",
    "A_QTY_CURRENT",
    "A_SPLIT_TYPE",
    "C_PERIOD_ID",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "POSTINGTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "DATEACCT",
    "CREATEDBY",
    "CREATED",
    case "A_TRANSFER_BALANCE_IS" when 'Y' then true when 'N' then false end as "A_TRANSFER_BALANCE_IS",
    "A_QTY_SPLIT",
    "A_PERCENT_SPLIT",
    "A_DEPRECIATION_WORKFILE_ID",
    "A_ASSET_COST",
    "A_ASSET_ID",
    "A_ASSET_ID_TO",
    "A_ASSET_SPLIT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
