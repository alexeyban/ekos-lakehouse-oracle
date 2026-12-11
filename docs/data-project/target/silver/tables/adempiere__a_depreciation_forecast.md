---
title: "ADEMPIERE__A_DEPRECIATION_FORECAST"
order: 487
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.87bb74
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_DEPRECIATION_FORECAST

|  |  |
|---|---|
| Source | [ADEMPIERE.A_DEPRECIATION_FORECAST](../../../source/tables/adempiere.a_depreciation_forecast.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_DEPRECIATION_FORECAST` |
| Relation | `silver_ADEMPIERE.A_DEPRECIATION_FORECAST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_DEPRECIATION_FORECAST.sql` |
| Materialized | table |
| Key | A_DEPRECIATION_FORECAST_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_DEPRECIATION_FORECAST_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.A_DEPRECIATION_FORECAST_ID](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."a_depreciation_forecast_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.AD_CLIENT_ID](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."ad_client_id"` |
| `A_END_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_DEPRECIATION_FORECAST.A_END_ASSET_ID](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."a_end_asset_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.CREATED](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."created"` |
| `DATEDOC` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.DATEDOC](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."datedoc"` |
| `POSTINGTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.A_DEPRECIATION_FORECAST.POSTINGTYPE](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."postingtype"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.A_DEPRECIATION_FORECAST.PROCESSING](../../../source/tables/adempiere.a_depreciation_forecast.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.UPDATEDBY](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."updatedby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.UPDATED](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."updated"` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.A_DEPRECIATION_FORECAST.PROCESSED](../../../source/tables/adempiere.a_depreciation_forecast.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.ISACTIVE](../../../source/tables/adempiere.a_depreciation_forecast.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.CREATEDBY](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."createdby"` |
| `A_START_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_DEPRECIATION_FORECAST.A_START_ASSET_ID](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."a_start_asset_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_DEPRECIATION_FORECAST.AD_ORG_ID](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."ad_org_id"` |
| `A_DEPRECIATION_FORECAST_UU` | `varchar` |  |  | [ADEMPIERE.A_DEPRECIATION_FORECAST.A_DEPRECIATION_FORECAST_UU](../../../source/tables/adempiere.a_depreciation_forecast.md) | `latest."a_depreciation_forecast_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_DEPRECIATION_FORECAST_ID` | unique | primary-key | the source's primary key | — |
| `A_DEPRECIATION_FORECAST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_END_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_END_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AENDASSET_ADEPRECIATIONFORECAS | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `A_START_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_START_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key ASTARTASSET_ADEPRECIATIONFOREC | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_DEPRECIATION_FORECAST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_DEPRECIATION_FORECAST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_DEPRECIATION_FORECAST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_DEPRECIATION_FORECAST_ID",
    "AD_CLIENT_ID",
    "A_END_ASSET_ID",
    "CREATED",
    "DATEDOC",
    "POSTINGTYPE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATEDBY",
    "UPDATED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATEDBY",
    "A_START_ASSET_ID",
    "AD_ORG_ID",
    "A_DEPRECIATION_FORECAST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
