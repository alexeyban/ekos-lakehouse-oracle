---
title: "ADEMPIERE__A_DEPRECIATION_BUILD"
order: 483
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1f1dff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_DEPRECIATION_BUILD

The silver table `silver_ADEMPIERE.A_DEPRECIATION_BUILD` holds the source table `ADEMPIERE.A_DEPRECIATION_BUILD` cleaned and typed for use: 18 column(s) checked by 8 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_DEPRECIATION_BUILD](../../../source/data-model/a/a_depreciation_build.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_DEPRECIATION_BUILD` |
| Relation | `silver_ADEMPIERE.A_DEPRECIATION_BUILD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_DEPRECIATION_BUILD.sql` |
| Materialized | table |
| Key | A_DEPRECIATION_BUILD_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_DEPRECIATION_BUILD_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_DEPRECIATION_BUILD.A_DEPRECIATION_BUILD_ID](../../../source/data-model/a/a_depreciation_build.md) | `latest."a_depreciation_build_id"` |
| `AD_CLIENT_ID` | `bigint` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.AD_CLIENT_ID](../../../source/data-model/a/a_depreciation_build.md) | `latest."ad_client_id"` |
| `A_END_ASSET_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_DEPRECIATION_BUILD.A_END_ASSET_ID](../../../source/data-model/a/a_depreciation_build.md) | `latest."a_end_asset_id"` |
| `C_PERIOD_ID` | `bigint` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.A_DEPRECIATION_BUILD.C_PERIOD_ID](../../../source/data-model/a/a_depreciation_build.md) | `latest."c_period_id"` |
| `CREATEDBY` | `bigint` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.CREATEDBY](../../../source/data-model/a/a_depreciation_build.md) | `latest."createdby"` |
| `DATEDOC` | `timestamp(6)` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.DATEDOC](../../../source/data-model/a/a_depreciation_build.md) | `latest."datedoc"` |
| `PERIODNO` | `bigint` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.PERIODNO](../../../source/data-model/a/a_depreciation_build.md) | `latest."periodno"` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.PROCESSED](../../../source/data-model/a/a_depreciation_build.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_BUILD.UPDATED](../../../source/data-model/a/a_depreciation_build.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.UPDATEDBY](../../../source/data-model/a/a_depreciation_build.md) | `latest."updatedby"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.PROCESSING](../../../source/data-model/a/a_depreciation_build.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTINGTYPE` | `varchar` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_DEPRECIATION_BUILD.POSTINGTYPE](../../../source/data-model/a/a_depreciation_build.md) | `latest."postingtype"` |
| `ISACTIVE` | `boolean` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.ISACTIVE](../../../source/data-model/a/a_depreciation_build.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEACCT` | `timestamp(6)` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.DATEACCT](../../../source/data-model/a/a_depreciation_build.md) | `latest."dateacct"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_BUILD.CREATED](../../../source/data-model/a/a_depreciation_build.md) | `latest."created"` |
| `A_START_ASSET_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_DEPRECIATION_BUILD.A_START_ASSET_ID](../../../source/data-model/a/a_depreciation_build.md) | `latest."a_start_asset_id"` |
| `AD_ORG_ID` | `bigint` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.AD_ORG_ID](../../../source/data-model/a/a_depreciation_build.md) | `latest."ad_org_id"` |
| `A_DEPRECIATION_BUILD_UU` | `varchar` |  | [ADEMPIERE.A_DEPRECIATION_BUILD.A_DEPRECIATION_BUILD_UU](../../../source/data-model/a/a_depreciation_build.md) | `latest."a_depreciation_build_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_DEPRECIATION_BUILD_ID` | unique | primary-key | the source's primary key |
| `A_DEPRECIATION_BUILD_ID` | not_null | not-null | the source column is NOT NULL |
| `A_END_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AENDASSET_ADEPRECIATIONBUILD |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_ADEPRECIATIONBUILD |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `A_START_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key ASTARTASSET_ADEPRECIATIONBUILD |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_DEPRECIATION_BUILD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_DEPRECIATION_BUILD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_DEPRECIATION_BUILD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_DEPRECIATION_BUILD_ID",
    "AD_CLIENT_ID",
    "A_END_ASSET_ID",
    "C_PERIOD_ID",
    "CREATEDBY",
    "DATEDOC",
    "PERIODNO",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "UPDATED",
    "UPDATEDBY",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "POSTINGTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "DATEACCT",
    "CREATED",
    "A_START_ASSET_ID",
    "AD_ORG_ID",
    "A_DEPRECIATION_BUILD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
