---
title: "ADEMPIERE__M_FREIGHT"
order: 841
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a4ad8d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_FREIGHT

|  |  |
|---|---|
| Source | [ADEMPIERE.M_FREIGHT](../../../source/tables/adempiere.m_freight.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_FREIGHT` |
| Relation | `silver_ADEMPIERE.M_FREIGHT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_FREIGHT.sql` |
| Materialized | table |
| Key | M_FREIGHT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_FREIGHT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_FREIGHT.M_FREIGHT_ID](../../../source/tables/adempiere.m_freight.md) | `latest."m_freight_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_FREIGHT.AD_CLIENT_ID](../../../source/tables/adempiere.m_freight.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_FREIGHT.AD_ORG_ID](../../../source/tables/adempiere.m_freight.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_FREIGHT.ISACTIVE](../../../source/tables/adempiere.m_freight.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_FREIGHT.CREATED](../../../source/tables/adempiere.m_freight.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_FREIGHT.CREATEDBY](../../../source/tables/adempiere.m_freight.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_FREIGHT.UPDATED](../../../source/tables/adempiere.m_freight.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_FREIGHT.UPDATEDBY](../../../source/tables/adempiere.m_freight.md) | `latest."updatedby"` |
| `M_SHIPPER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_FREIGHT.M_SHIPPER_ID](../../../source/tables/adempiere.m_freight.md) | `latest."m_shipper_id"` |
| `M_FREIGHTCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID" | [ADEMPIERE.M_FREIGHT.M_FREIGHTCATEGORY_ID](../../../source/tables/adempiere.m_freight.md) | `latest."m_freightcategory_id"` |
| `VALIDFROM` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_FREIGHT.VALIDFROM](../../../source/tables/adempiere.m_freight.md) | `latest."validfrom"` |
| `C_COUNTRY_ID` | `bigint` |  | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.M_FREIGHT.C_COUNTRY_ID](../../../source/tables/adempiere.m_freight.md) | `latest."c_country_id"` |
| `TO_COUNTRY_ID` | `bigint` |  | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.M_FREIGHT.TO_COUNTRY_ID](../../../source/tables/adempiere.m_freight.md) | `latest."to_country_id"` |
| `C_REGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | [ADEMPIERE.M_FREIGHT.C_REGION_ID](../../../source/tables/adempiere.m_freight.md) | `latest."c_region_id"` |
| `TO_REGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | [ADEMPIERE.M_FREIGHT.TO_REGION_ID](../../../source/tables/adempiere.m_freight.md) | `latest."to_region_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_FREIGHT.C_CURRENCY_ID](../../../source/tables/adempiere.m_freight.md) | `latest."c_currency_id"` |
| `FREIGHTAMT` | `decimal(38,2)` |  | not_null | [ADEMPIERE.M_FREIGHT.FREIGHTAMT](../../../source/tables/adempiere.m_freight.md) | `latest."freightamt"` |
| `M_FREIGHT_UU` | `varchar` |  |  | [ADEMPIERE.M_FREIGHT.M_FREIGHT_UU](../../../source/tables/adempiere.m_freight.md) | `latest."m_freight_uu"` |
| `MAXWEIGHT` | `decimal(38,3)` |  |  | [ADEMPIERE.M_FREIGHT.MAXWEIGHT](../../../source/tables/adempiere.m_freight.md) | `latest."maxweight"` |
| `MAXDIMENSION` | `decimal(38,1)` |  |  | [ADEMPIERE.M_FREIGHT.MAXDIMENSION](../../../source/tables/adempiere.m_freight.md) | `latest."maxdimension"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_FREIGHT_ID` | unique | primary-key | the source's primary key | — |
| `M_FREIGHT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_SHIPPER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MFREIGHT | — |
| `M_FREIGHTCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_FREIGHTCATEGORY_ID` | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID" | foreign-key | foreign key MFREIGHTCATEGORY_MFREIGHT | — |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL | — |
| `C_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key CCOUNTRY_MFREIGHT | — |
| `TO_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key CCOUNTRYTO_MFREIGHT | — |
| `C_REGION_ID` | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | foreign-key | foreign key CREGION_MFREIGHT | — |
| `TO_REGION_ID` | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | foreign-key | foreign key CREGIONTO_MFREIGHT | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MFREIGHT | — |
| `FREIGHTAMT` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_FREIGHT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_FREIGHT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_FREIGHT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_FREIGHT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_SHIPPER_ID",
    "M_FREIGHTCATEGORY_ID",
    "VALIDFROM",
    "C_COUNTRY_ID",
    "TO_COUNTRY_ID",
    "C_REGION_ID",
    "TO_REGION_ID",
    "C_CURRENCY_ID",
    "FREIGHTAMT",
    "M_FREIGHT_UU",
    "MAXWEIGHT",
    "MAXDIMENSION",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
