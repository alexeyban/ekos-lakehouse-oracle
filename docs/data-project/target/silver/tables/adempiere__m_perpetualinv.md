---
title: "ADEMPIERE__M_PERPETUALINV"
order: 868
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.12f607
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PERPETUALINV

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PERPETUALINV](../../../source/tables/adempiere.m_perpetualinv.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PERPETUALINV` |
| Relation | `silver_ADEMPIERE.M_PERPETUALINV` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PERPETUALINV.sql` |
| Materialized | table |
| Key | M_PERPETUALINV_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PERPETUALINV_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PERPETUALINV.M_PERPETUALINV_ID](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."m_perpetualinv_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PERPETUALINV.AD_CLIENT_ID](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PERPETUALINV.AD_ORG_ID](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PERPETUALINV.ISACTIVE](../../../source/tables/adempiere.m_perpetualinv.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PERPETUALINV.CREATED](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PERPETUALINV.CREATEDBY](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PERPETUALINV.UPDATED](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PERPETUALINV.UPDATEDBY](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_PERPETUALINV.NAME](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_PERPETUALINV.DESCRIPTION](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."description"` |
| `NOINVENTORYCOUNT` | `bigint` | Number of Inventory Counts per Year | not_null | [ADEMPIERE.M_PERPETUALINV.NOINVENTORYCOUNT](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."noinventorycount"` |
| `NOPRODUCTCOUNT` | `bigint` | Number of times to count each product per year | not_null | [ADEMPIERE.M_PERPETUALINV.NOPRODUCTCOUNT](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."noproductcount"` |
| `COUNTHIGHMOVEMENT` | `boolean` | Count Proecucts with high movement every time | not_null | [ADEMPIERE.M_PERPETUALINV.COUNTHIGHMOVEMENT](../../../source/tables/adempiere.m_perpetualinv.md) | `CASE latest."counthighmovement" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.M_PERPETUALINV.PROCESSING](../../../source/tables/adempiere.m_perpetualinv.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATELASTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.M_PERPETUALINV.DATELASTRUN](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PERPETUALINV.DATENEXTRUN](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."datenextrun"` |
| `NUMBEROFRUNS` | `bigint` |  | not_null | [ADEMPIERE.M_PERPETUALINV.NUMBEROFRUNS](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."numberofruns"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.M_PERPETUALINV.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."m_product_category_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_PERPETUALINV.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."m_warehouse_id"` |
| `M_PERPETUALINV_UU` | `varchar` |  |  | [ADEMPIERE.M_PERPETUALINV.M_PERPETUALINV_UU](../../../source/tables/adempiere.m_perpetualinv.md) | `latest."m_perpetualinv_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_PERPETUALINV_ID` | unique | primary-key | the source's primary key | — |
| `M_PERPETUALINV_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `NOINVENTORYCOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `NOPRODUCTCOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `COUNTHIGHMOVEMENT` | not_null | not-null | the source column is NOT NULL | — |
| `DATENEXTRUN` | not_null | not-null | the source column is NOT NULL | — |
| `NUMBEROFRUNS` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODCATEGORY_MPERPETUALINV | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MPERPETUALINV | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PERPETUALINV') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PERPETUALINV') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PERPETUALINV_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PERPETUALINV_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "NOINVENTORYCOUNT",
    "NOPRODUCTCOUNT",
    case "COUNTHIGHMOVEMENT" when 'Y' then true when 'N' then false end as "COUNTHIGHMOVEMENT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "DATELASTRUN",
    "DATENEXTRUN",
    "NUMBEROFRUNS",
    "M_PRODUCT_CATEGORY_ID",
    "M_WAREHOUSE_ID",
    "M_PERPETUALINV_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
