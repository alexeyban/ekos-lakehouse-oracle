---
title: "ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL"
order: 489
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4a1d08
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL

The silver table `silver_ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL` holds the source table `ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL` cleaned and typed for use: 14 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL](../../../source/data-model/a/a_depreciation_table_detail.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL` |
| Relation | `silver_ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL.sql` |
| Materialized | table |
| Key | A_DEPRECIATION_TABLE_DETAIL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_DEPRECIATION_TABLE_DETAIL_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_TABLE_DETAIL_ID](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."a_depreciation_table_detail_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.AD_CLIENT_ID](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.AD_ORG_ID](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."ad_org_id"` |
| `A_PERIOD` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.A_PERIOD](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."a_period"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.CREATED](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."created"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.ISACTIVE](../../../source/data-model/a/a_depreciation_table_detail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.UPDATED](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.UPDATEDBY](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."updatedby"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.PROCESSED](../../../source/data-model/a/a_depreciation_table_detail.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.CREATEDBY](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."createdby"` |
| `A_TABLE_RATE_TYPE` | `varchar` | accepted values `AM` Amount, `RT` Rate | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.A_TABLE_RATE_TYPE](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."a_table_rate_type"` |
| `A_DEPRECIATION_RATE` | `decimal(38,5)` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_RATE](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."a_depreciation_rate"` |
| `A_DEPRECIATION_TABLE_CODE` | `varchar` | not_null | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_TABLE_CODE](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."a_depreciation_table_code"` |
| `A_DEPRECIATION_TABLE_DETAIL_UU` | `varchar` |  | [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL.A_DEPRECIATION_TABLE_DETAIL_UU](../../../source/data-model/a/a_depreciation_table_detail.md) | `latest."a_depreciation_table_detail_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_DEPRECIATION_TABLE_DETAIL_ID` | unique | primary-key | the source's primary key |
| `A_DEPRECIATION_TABLE_DETAIL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `A_PERIOD` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `A_TABLE_RATE_TYPE` | accepted values `AM` Amount, `RT` Rate | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_DEPRECIATION_RATE` | not_null | not-null | the source column is NOT NULL |
| `A_DEPRECIATION_TABLE_CODE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_DEPRECIATION_TABLE_DETAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_DEPRECIATION_TABLE_DETAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_DEPRECIATION_TABLE_DETAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_DEPRECIATION_TABLE_DETAIL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_PERIOD",
    "CREATED",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "CREATEDBY",
    "A_TABLE_RATE_TYPE",
    "A_DEPRECIATION_RATE",
    "A_DEPRECIATION_TABLE_CODE",
    "A_DEPRECIATION_TABLE_DETAIL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
