---
title: "ADEMPIERE__M_REPLENISH"
order: 900
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.08c291
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_REPLENISH

The silver table `silver_ADEMPIERE.M_REPLENISH` holds the source table `ADEMPIERE.M_REPLENISH` cleaned and typed for use: 16 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_REPLENISH](../../../source/data-model/m/m_replenish.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_REPLENISH` |
| Relation | `silver_ADEMPIERE.M_REPLENISH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_REPLENISH.sql` |
| Materialized | table |
| Key | M_PRODUCT_ID, M_WAREHOUSE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_REPLENISH.M_PRODUCT_ID](../../../source/data-model/m/m_replenish.md) | `bronze."m_product_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_REPLENISH.M_WAREHOUSE_ID](../../../source/data-model/m/m_replenish.md) | `bronze."m_warehouse_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_REPLENISH.AD_CLIENT_ID](../../../source/data-model/m/m_replenish.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_REPLENISH.AD_ORG_ID](../../../source/data-model/m/m_replenish.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_REPLENISH.ISACTIVE](../../../source/data-model/m/m_replenish.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_REPLENISH.CREATED](../../../source/data-model/m/m_replenish.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_REPLENISH.CREATEDBY](../../../source/data-model/m/m_replenish.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_REPLENISH.UPDATED](../../../source/data-model/m/m_replenish.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_REPLENISH.UPDATEDBY](../../../source/data-model/m/m_replenish.md) | `bronze."updatedby"` |
| `REPLENISHTYPE` | `varchar` | not_null, accepted values `0` Manual, `1` Reorder below Minimum Level, `2` Maintain Maximum Level, `9` Custom | [ADEMPIERE.M_REPLENISH.REPLENISHTYPE](../../../source/data-model/m/m_replenish.md) | `bronze."replenishtype"` |
| `LEVEL_MIN` | `decimal(38,0)` | not_null | [ADEMPIERE.M_REPLENISH.LEVEL_MIN](../../../source/data-model/m/m_replenish.md) | `bronze."level_min"` |
| `LEVEL_MAX` | `decimal(38,0)` | not_null | [ADEMPIERE.M_REPLENISH.LEVEL_MAX](../../../source/data-model/m/m_replenish.md) | `bronze."level_max"` |
| `M_WAREHOUSESOURCE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_REPLENISH.M_WAREHOUSESOURCE_ID](../../../source/data-model/m/m_replenish.md) | `bronze."m_warehousesource_id"` |
| `M_LOCATOR_ID` | `bigint` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_REPLENISH.M_LOCATOR_ID](../../../source/data-model/m/m_replenish.md) | `bronze."m_locator_id"` |
| `M_REPLENISH_UU` | `varchar` |  | [ADEMPIERE.M_REPLENISH.M_REPLENISH_UU](../../../source/data-model/m/m_replenish.md) | `bronze."m_replenish_uu"` |
| `QTYBATCHSIZE` | `decimal(38,10)` |  | [ADEMPIERE.M_REPLENISH.QTYBATCHSIZE](../../../source/data-model/m/m_replenish.md) | `bronze."qtybatchsize"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (M_PRODUCT_ID, M_WAREHOUSE_ID) | primary-key | the source's primary key |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key M_PRODUCT_REPLENISH |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key M_WAREHOUSE_REPLENISH |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `REPLENISHTYPE` | not_null | not-null | the source column is NOT NULL |
| `REPLENISHTYPE` | accepted values `0` Manual, `1` Reorder below Minimum Level, `2` Maintain Maximum Level, `9` Custom | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LEVEL_MIN` | not_null | not-null | the source column is NOT NULL |
| `LEVEL_MAX` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSESOURCE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSESOURCE_MREPLENISH |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MREPLENISH |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_REPLENISH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_REPLENISH') }}
)

select
    "M_PRODUCT_ID",
    "M_WAREHOUSE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "REPLENISHTYPE",
    "LEVEL_MIN",
    "LEVEL_MAX",
    "M_WAREHOUSESOURCE_ID",
    "M_LOCATOR_ID",
    "M_REPLENISH_UU",
    "QTYBATCHSIZE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
