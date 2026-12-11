---
title: "ADEMPIERE__S_RESOURCE"
order: 1012
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.53ab11
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__S_RESOURCE

|  |  |
|---|---|
| Source | [ADEMPIERE.S_RESOURCE](../../../source/tables/adempiere.s_resource.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_RESOURCE` |
| Relation | `silver_ADEMPIERE.S_RESOURCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_RESOURCE.sql` |
| Materialized | table |
| Key | S_RESOURCE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `S_RESOURCE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.S_RESOURCE.S_RESOURCE_ID](../../../source/tables/adempiere.s_resource.md) | `latest."s_resource_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCE.AD_CLIENT_ID](../../../source/tables/adempiere.s_resource.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCE.AD_ORG_ID](../../../source/tables/adempiere.s_resource.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCE.ISACTIVE](../../../source/tables/adempiere.s_resource.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_RESOURCE.CREATED](../../../source/tables/adempiere.s_resource.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCE.CREATEDBY](../../../source/tables/adempiere.s_resource.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_RESOURCE.UPDATED](../../../source/tables/adempiere.s_resource.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCE.UPDATEDBY](../../../source/tables/adempiere.s_resource.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.S_RESOURCE.VALUE](../../../source/tables/adempiere.s_resource.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.S_RESOURCE.NAME](../../../source/tables/adempiere.s_resource.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.S_RESOURCE.DESCRIPTION](../../../source/tables/adempiere.s_resource.md) | `latest."description"` |
| `S_RESOURCETYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__S_RESOURCETYPE."S_RESOURCETYPE_ID" | [ADEMPIERE.S_RESOURCE.S_RESOURCETYPE_ID](../../../source/tables/adempiere.s_resource.md) | `latest."s_resourcetype_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.S_RESOURCE.M_WAREHOUSE_ID](../../../source/tables/adempiere.s_resource.md) | `latest."m_warehouse_id"` |
| `ISAVAILABLE` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCE.ISAVAILABLE](../../../source/tables/adempiere.s_resource.md) | `CASE latest."isavailable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.S_RESOURCE.AD_USER_ID](../../../source/tables/adempiere.s_resource.md) | `latest."ad_user_id"` |
| `CHARGEABLEQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.S_RESOURCE.CHARGEABLEQTY](../../../source/tables/adempiere.s_resource.md) | `latest."chargeableqty"` |
| `PERCENTUTILIZATION` | `decimal(38,0)` |  | not_null | [ADEMPIERE.S_RESOURCE.PERCENTUTILIZATION](../../../source/tables/adempiere.s_resource.md) | `latest."percentutilization"` |
| `DAILYCAPACITY` | `decimal(38,0)` |  |  | [ADEMPIERE.S_RESOURCE.DAILYCAPACITY](../../../source/tables/adempiere.s_resource.md) | `latest."dailycapacity"` |
| `ISMANUFACTURINGRESOURCE` | `boolean` |  |  | [ADEMPIERE.S_RESOURCE.ISMANUFACTURINGRESOURCE](../../../source/tables/adempiere.s_resource.md) | `CASE latest."ismanufacturingresource" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WAITINGTIME` | `decimal(38,0)` |  |  | [ADEMPIERE.S_RESOURCE.WAITINGTIME](../../../source/tables/adempiere.s_resource.md) | `latest."waitingtime"` |
| `MANUFACTURINGRESOURCETYPE` | `varchar` |  | accepted_values ['PL', 'PT', 'WC', 'WS'] | [ADEMPIERE.S_RESOURCE.MANUFACTURINGRESOURCETYPE](../../../source/tables/adempiere.s_resource.md) | `latest."manufacturingresourcetype"` |
| `QUEUINGTIME` | `decimal(38,0)` |  |  | [ADEMPIERE.S_RESOURCE.QUEUINGTIME](../../../source/tables/adempiere.s_resource.md) | `latest."queuingtime"` |
| `PLANNINGHORIZON` | `bigint` |  |  | [ADEMPIERE.S_RESOURCE.PLANNINGHORIZON](../../../source/tables/adempiere.s_resource.md) | `latest."planninghorizon"` |
| `S_RESOURCE_UU` | `varchar` |  |  | [ADEMPIERE.S_RESOURCE.S_RESOURCE_UU](../../../source/tables/adempiere.s_resource.md) | `latest."s_resource_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `S_RESOURCE_ID` | unique | primary-key | the source's primary key | — |
| `S_RESOURCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `S_RESOURCETYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `S_RESOURCETYPE_ID` | relationships → ADEMPIERE__S_RESOURCETYPE."S_RESOURCETYPE_ID" | foreign-key | foreign key SRESOURCETYPE_SRESOURCE | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_SRESOURCE | — |
| `ISAVAILABLE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SRESOURCE | — |
| `PERCENTUTILIZATION` | not_null | not-null | the source column is NOT NULL | — |
| `MANUFACTURINGRESOURCETYPE` | accepted_values ['PL', 'PT', 'WC', 'WS'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_RESOURCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_RESOURCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "S_RESOURCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "S_RESOURCE_ID",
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
    "S_RESOURCETYPE_ID",
    "M_WAREHOUSE_ID",
    case "ISAVAILABLE" when 'Y' then true when 'N' then false end as "ISAVAILABLE",
    "AD_USER_ID",
    "CHARGEABLEQTY",
    "PERCENTUTILIZATION",
    "DAILYCAPACITY",
    case "ISMANUFACTURINGRESOURCE" when 'Y' then true when 'N' then false end as "ISMANUFACTURINGRESOURCE",
    "WAITINGTIME",
    "MANUFACTURINGRESOURCETYPE",
    "QUEUINGTIME",
    "PLANNINGHORIZON",
    "S_RESOURCE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
