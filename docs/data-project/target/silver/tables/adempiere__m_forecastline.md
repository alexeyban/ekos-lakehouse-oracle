---
title: "ADEMPIERE__M_FORECASTLINE"
order: 840
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6d4ca2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_FORECASTLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_FORECASTLINE](../../../source/tables/adempiere.m_forecastline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_FORECASTLINE` |
| Relation | `silver_ADEMPIERE.M_FORECASTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_FORECASTLINE.sql` |
| Materialized | table |
| Key | M_FORECASTLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_FORECASTLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_FORECASTLINE.M_FORECASTLINE_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."m_forecastline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_FORECASTLINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_FORECASTLINE.AD_ORG_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_FORECASTLINE.ISACTIVE](../../../source/tables/adempiere.m_forecastline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_FORECASTLINE.CREATED](../../../source/tables/adempiere.m_forecastline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_FORECASTLINE.CREATEDBY](../../../source/tables/adempiere.m_forecastline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_FORECASTLINE.UPDATED](../../../source/tables/adempiere.m_forecastline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_FORECASTLINE.UPDATEDBY](../../../source/tables/adempiere.m_forecastline.md) | `latest."updatedby"` |
| `M_FORECAST_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID" | [ADEMPIERE.M_FORECASTLINE.M_FORECAST_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."m_forecast_id"` |
| `C_PERIOD_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.M_FORECASTLINE.C_PERIOD_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."c_period_id"` |
| `QTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_FORECASTLINE.QTY](../../../source/tables/adempiere.m_forecastline.md) | `latest."qty"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_FORECASTLINE.M_PRODUCT_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."m_product_id"` |
| `QTYCALCULATED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_FORECASTLINE.QTYCALCULATED](../../../source/tables/adempiere.m_forecastline.md) | `latest."qtycalculated"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_FORECASTLINE.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."m_warehouse_id"` |
| `DATEPROMISED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_FORECASTLINE.DATEPROMISED](../../../source/tables/adempiere.m_forecastline.md) | `latest."datepromised"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_FORECASTLINE.SALESREP_ID](../../../source/tables/adempiere.m_forecastline.md) | `latest."salesrep_id"` |
| `M_FORECASTLINE_UU` | `varchar` |  |  | [ADEMPIERE.M_FORECASTLINE.M_FORECASTLINE_UU](../../../source/tables/adempiere.m_forecastline.md) | `latest."m_forecastline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_FORECASTLINE_ID` | unique | primary-key | the source's primary key | — |
| `M_FORECASTLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_FORECAST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_FORECAST_ID` | relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID" | foreign-key | foreign key MFORECAST_MFORECASTLINE | — |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_MFORECASTLINE | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MFORECASTLINE | — |
| `QTYCALCULATED` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MFORECASTLINE | — |
| `DATEPROMISED` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_MFORECASTLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_FORECASTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_FORECASTLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_FORECASTLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_FORECASTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_FORECAST_ID",
    "C_PERIOD_ID",
    "QTY",
    "M_PRODUCT_ID",
    "QTYCALCULATED",
    "M_WAREHOUSE_ID",
    "DATEPROMISED",
    "SALESREP_ID",
    "M_FORECASTLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
