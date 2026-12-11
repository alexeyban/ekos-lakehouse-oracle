---
title: "ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE"
order: 742
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.aad938
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE](../../../source/tables/adempiere.dd_networkdistributionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` |
| Relation | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.sql` |
| Materialized | table |
| Key | DD_NETWORKDISTRIBUTIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.AD_CLIENT_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.AD_ORG_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.CREATED](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.CREATEDBY](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."createdby"` |
| `DD_NETWORKDISTRIBUTIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.DD_NETWORKDISTRIBUTIONLINE_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."dd_networkdistributionline_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.ISACTIVE](../../../source/tables/adempiere.dd_networkdistributionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_SHIPPER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.M_SHIPPER_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."m_shipper_id"` |
| `M_WAREHOUSESOURCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.M_WAREHOUSESOURCE_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."m_warehousesource_id"` |
| `PERCENT` | `decimal(38,0)` |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.PERCENT](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."percent"` |
| `TRANSFERTTIME` | `bigint` |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.TRANSFERTTIME](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."transferttime"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.UPDATED](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.UPDATEDBY](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."updatedby"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.VALIDTO](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."validto"` |
| `PRIORITYNO` | `bigint` |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.PRIORITYNO](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."priorityno"` |
| `DD_NETWORKDISTRIBUTION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID" | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.DD_NETWORKDISTRIBUTION_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."dd_networkdistribution_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.M_WAREHOUSE_ID](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."m_warehouse_id"` |
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.VALIDFROM](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."validfrom"` |
| `DD_NETWORKDISTRIBUTIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE.DD_NETWORKDISTRIBUTIONLINE_UU](../../../source/tables/adempiere.dd_networkdistributionline.md) | `latest."dd_networkdistributionline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DD_NETWORKDISTRIBUTIONLINE_ID` | unique | primary-key | the source's primary key | — |
| `DD_NETWORKDISTRIBUTIONLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_SHIPPER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_DDNETWORKDISTRIBUTION | — |
| `M_WAREHOUSESOURCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSESOURCE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSESOURCE_DDNETWORKDIST | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DD_NETWORKDISTRIBUTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `DD_NETWORKDISTRIBUTION_ID` | relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID" | foreign-key | foreign key DDNETWORKDISTRIBUTION_DDNETWOR | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_DDNETWORKDISTRIBUTI | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='DD_NETWORKDISTRIBUTIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'DD_NETWORKDISTRIBUTIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "DD_NETWORKDISTRIBUTIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DD_NETWORKDISTRIBUTIONLINE_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_SHIPPER_ID",
    "M_WAREHOUSESOURCE_ID",
    "PERCENT",
    "TRANSFERTTIME",
    "UPDATED",
    "UPDATEDBY",
    "VALIDTO",
    "PRIORITYNO",
    "DD_NETWORKDISTRIBUTION_ID",
    "M_WAREHOUSE_ID",
    "VALIDFROM",
    "DD_NETWORKDISTRIBUTIONLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
