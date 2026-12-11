---
title: "ADEMPIERE__A_ASSET_SPREAD"
order: 478
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.129ec0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_SPREAD

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_SPREAD](../../../source/tables/adempiere.a_asset_spread.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_SPREAD` |
| Relation | `silver_ADEMPIERE.A_ASSET_SPREAD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_SPREAD.sql` |
| Materialized | table |
| Key | A_ASSET_SPREAD_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_SPREAD_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_SPREAD.A_ASSET_SPREAD_ID](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_asset_spread_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.A_ASSET_SPREAD.DESCRIPTION](../../../source/tables/adempiere.a_asset_spread.md) | `latest."description"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_spread.md) | `latest."ad_client_id"` |
| `A_ASSET_SPREAD_TYPE` | `varchar` |  |  | [ADEMPIERE.A_ASSET_SPREAD.A_ASSET_SPREAD_TYPE](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_asset_spread_type"` |
| `A_PERIOD_10` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_10](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_10"` |
| `A_PERIOD_12` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_12](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_12"` |
| `A_PERIOD_14` | `decimal(38,0)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_14](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_14"` |
| `A_PERIOD_3` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_3](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_3"` |
| `A_PERIOD_5` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_5](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_5"` |
| `A_PERIOD_7` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_7](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_7"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.UPDATEDBY](../../../source/tables/adempiere.a_asset_spread.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.UPDATED](../../../source/tables/adempiere.a_asset_spread.md) | `latest."updated"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.ISACTIVE](../../../source/tables/adempiere.a_asset_spread.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.CREATEDBY](../../../source/tables/adempiere.a_asset_spread.md) | `latest."createdby"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.CREATED](../../../source/tables/adempiere.a_asset_spread.md) | `latest."created"` |
| `A_PERIOD_9` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_9](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_9"` |
| `A_PERIOD_8` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_8](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_8"` |
| `A_PERIOD_6` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_6](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_6"` |
| `A_PERIOD_4` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_4](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_4"` |
| `A_PERIOD_2` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_2](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_2"` |
| `A_PERIOD_13` | `decimal(38,0)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_13](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_13"` |
| `A_PERIOD_11` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_11](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_11"` |
| `A_PERIOD_1` | `decimal(38,5)` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.A_PERIOD_1](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_period_1"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_SPREAD.AD_ORG_ID](../../../source/tables/adempiere.a_asset_spread.md) | `latest."ad_org_id"` |
| `A_ASSET_SPREAD_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_SPREAD.A_ASSET_SPREAD_UU](../../../source/tables/adempiere.a_asset_spread.md) | `latest."a_asset_spread_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_SPREAD_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_SPREAD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_10` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_12` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_14` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_3` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_5` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_7` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_9` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_8` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_6` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_4` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_2` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_13` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_11` | not_null | not-null | the source column is NOT NULL | — |
| `A_PERIOD_1` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_SPREAD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_SPREAD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_SPREAD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_SPREAD_ID",
    "DESCRIPTION",
    "AD_CLIENT_ID",
    "A_ASSET_SPREAD_TYPE",
    "A_PERIOD_10",
    "A_PERIOD_12",
    "A_PERIOD_14",
    "A_PERIOD_3",
    "A_PERIOD_5",
    "A_PERIOD_7",
    "UPDATEDBY",
    "UPDATED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATEDBY",
    "CREATED",
    "A_PERIOD_9",
    "A_PERIOD_8",
    "A_PERIOD_6",
    "A_PERIOD_4",
    "A_PERIOD_2",
    "A_PERIOD_13",
    "A_PERIOD_11",
    "A_PERIOD_1",
    "AD_ORG_ID",
    "A_ASSET_SPREAD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
