---
title: "ADEMPIERE__M_FORECAST"
order: 839
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.dedb2c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_FORECAST

The silver table `silver_ADEMPIERE.M_FORECAST` holds the source table `ADEMPIERE.M_FORECAST` cleaned and typed for use: 17 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_FORECAST](../../../source/data-model/m/m_forecast.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_FORECAST` |
| Relation | `silver_ADEMPIERE.M_FORECAST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_FORECAST.sql` |
| Materialized | table |
| Key | M_FORECAST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_FORECAST_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_FORECAST.M_FORECAST_ID](../../../source/data-model/m/m_forecast.md) | `latest."m_forecast_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_FORECAST.AD_CLIENT_ID](../../../source/data-model/m/m_forecast.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_FORECAST.AD_ORG_ID](../../../source/data-model/m/m_forecast.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_FORECAST.ISACTIVE](../../../source/data-model/m/m_forecast.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_FORECAST.CREATED](../../../source/data-model/m/m_forecast.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_FORECAST.CREATEDBY](../../../source/data-model/m/m_forecast.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_FORECAST.UPDATED](../../../source/data-model/m/m_forecast.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_FORECAST.UPDATEDBY](../../../source/data-model/m/m_forecast.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_FORECAST.NAME](../../../source/data-model/m/m_forecast.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_FORECAST.DESCRIPTION](../../../source/data-model/m/m_forecast.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.M_FORECAST.HELP](../../../source/data-model/m/m_forecast.md) | `latest."help"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.M_FORECAST.ISDEFAULT](../../../source/data-model/m/m_forecast.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CALENDAR_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | [ADEMPIERE.M_FORECAST.C_CALENDAR_ID](../../../source/data-model/m/m_forecast.md) | `latest."c_calendar_id"` |
| `C_YEAR_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_YEAR."C_YEAR_ID" | [ADEMPIERE.M_FORECAST.C_YEAR_ID](../../../source/data-model/m/m_forecast.md) | `latest."c_year_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_FORECAST.PROCESSING](../../../source/data-model/m/m_forecast.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRICELIST_ID` | `bigint` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.M_FORECAST.M_PRICELIST_ID](../../../source/data-model/m/m_forecast.md) | `latest."m_pricelist_id"` |
| `M_FORECAST_UU` | `varchar` |  | [ADEMPIERE.M_FORECAST.M_FORECAST_UU](../../../source/data-model/m/m_forecast.md) | `latest."m_forecast_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_FORECAST_ID` | unique | primary-key | the source's primary key |
| `M_FORECAST_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `C_CALENDAR_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CALENDAR_ID` | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | foreign-key | foreign key CCALENDAR_MFORECAST |
| `C_YEAR_ID` | not_null | not-null | the source column is NOT NULL |
| `C_YEAR_ID` | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID" | foreign-key | foreign key CYEAR_MFORECAST |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_MFORECAST |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_FORECAST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_FORECAST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_FORECAST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_FORECAST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "C_CALENDAR_ID",
    "C_YEAR_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "M_PRICELIST_ID",
    "M_FORECAST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
