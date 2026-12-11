---
title: "ADEMPIERE__M_WAREHOUSE"
order: 926
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.96fc8f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_WAREHOUSE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_WAREHOUSE](../../../source/tables/adempiere.m_warehouse.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_WAREHOUSE` |
| Relation | `silver_ADEMPIERE.M_WAREHOUSE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_WAREHOUSE.sql` |
| Materialized | table |
| Key | M_WAREHOUSE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_WAREHOUSE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_warehouse.md) | `bronze."m_warehouse_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_WAREHOUSE.AD_CLIENT_ID](../../../source/tables/adempiere.m_warehouse.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_WAREHOUSE.AD_ORG_ID](../../../source/tables/adempiere.m_warehouse.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_WAREHOUSE.ISACTIVE](../../../source/tables/adempiere.m_warehouse.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_WAREHOUSE.CREATED](../../../source/tables/adempiere.m_warehouse.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_WAREHOUSE.CREATEDBY](../../../source/tables/adempiere.m_warehouse.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_WAREHOUSE.UPDATED](../../../source/tables/adempiere.m_warehouse.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_WAREHOUSE.UPDATEDBY](../../../source/tables/adempiere.m_warehouse.md) | `bronze."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.M_WAREHOUSE.VALUE](../../../source/tables/adempiere.m_warehouse.md) | `bronze."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_WAREHOUSE.NAME](../../../source/tables/adempiere.m_warehouse.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_WAREHOUSE.DESCRIPTION](../../../source/tables/adempiere.m_warehouse.md) | `bronze."description"` |
| `C_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.M_WAREHOUSE.C_LOCATION_ID](../../../source/tables/adempiere.m_warehouse.md) | `bronze."c_location_id"` |
| `SEPARATOR` | `varchar` |  | not_null | [ADEMPIERE.M_WAREHOUSE.SEPARATOR](../../../source/tables/adempiere.m_warehouse.md) | `bronze."separator"` |
| `M_WAREHOUSESOURCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSESOURCE_ID](../../../source/tables/adempiere.m_warehouse.md) | `bronze."m_warehousesource_id"` |
| `REPLENISHMENTCLASS` | `varchar` |  |  | [ADEMPIERE.M_WAREHOUSE.REPLENISHMENTCLASS](../../../source/tables/adempiere.m_warehouse.md) | `bronze."replenishmentclass"` |
| `ISINTRANSIT` | `boolean` |  |  | [ADEMPIERE.M_WAREHOUSE.ISINTRANSIT](../../../source/tables/adempiere.m_warehouse.md) | `CASE bronze."isintransit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISALLOWNEGATIVEINV` | `boolean` |  | not_null | [ADEMPIERE.M_WAREHOUSE.ISDISALLOWNEGATIVEINV](../../../source/tables/adempiere.m_warehouse.md) | `CASE bronze."isdisallownegativeinv" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_WAREHOUSE_UU` | `varchar` |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_UU](../../../source/tables/adempiere.m_warehouse.md) | `bronze."m_warehouse_uu"` |
| `M_RESERVELOCATOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_WAREHOUSE.M_RESERVELOCATOR_ID](../../../source/tables/adempiere.m_warehouse.md) | `bronze."m_reservelocator_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_WAREHOUSE_ID` | unique | primary-key | the source's primary key | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key M_WAREHOUSE_CLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key M_WAREHOUSE_ORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key C_LOCATION_WAREHOUSE | — |
| `SEPARATOR` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSESOURCE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSESOURCE_MWAREHOUSE | — |
| `ISDISALLOWNEGATIVEINV` | not_null | not-null | the source column is NOT NULL | — |
| `M_RESERVELOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MRESERVELOCATOR_MWAREHOUSE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_WAREHOUSE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_WAREHOUSE') }}
)

select
    "M_WAREHOUSE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "C_LOCATION_ID",
    "SEPARATOR",
    "M_WAREHOUSESOURCE_ID",
    "REPLENISHMENTCLASS",
    case "ISINTRANSIT" when 'Y' then true when 'N' then false end as "ISINTRANSIT",
    case "ISDISALLOWNEGATIVEINV" when 'Y' then true when 'N' then false end as "ISDISALLOWNEGATIVEINV",
    "M_WAREHOUSE_UU",
    "M_RESERVELOCATOR_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
