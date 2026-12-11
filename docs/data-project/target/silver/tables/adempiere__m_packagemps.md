---
title: "ADEMPIERE__M_PACKAGEMPS"
order: 866
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.0e87a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PACKAGEMPS

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PACKAGEMPS](../../../source/tables/adempiere.m_packagemps.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PACKAGEMPS` |
| Relation | `silver_ADEMPIERE.M_PACKAGEMPS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PACKAGEMPS.sql` |
| Materialized | table |
| Key | M_PACKAGEMPS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.AD_CLIENT_ID](../../../source/tables/adempiere.m_packagemps.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.AD_ORG_ID](../../../source/tables/adempiere.m_packagemps.md) | `latest."ad_org_id"` |
| `C_UOM_LENGTH_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_PACKAGEMPS.C_UOM_LENGTH_ID](../../../source/tables/adempiere.m_packagemps.md) | `latest."c_uom_length_id"` |
| `C_UOM_WEIGHT_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_PACKAGEMPS.C_UOM_WEIGHT_ID](../../../source/tables/adempiere.m_packagemps.md) | `latest."c_uom_weight_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.CREATED](../../../source/tables/adempiere.m_packagemps.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.CREATEDBY](../../../source/tables/adempiere.m_packagemps.md) | `latest."createdby"` |
| `CREATEFROM` | `varchar` |  |  | [ADEMPIERE.M_PACKAGEMPS.CREATEFROM](../../../source/tables/adempiere.m_packagemps.md) | `latest."createfrom"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_PACKAGEMPS.DESCRIPTION](../../../source/tables/adempiere.m_packagemps.md) | `latest."description"` |
| `HEIGHT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PACKAGEMPS.HEIGHT](../../../source/tables/adempiere.m_packagemps.md) | `latest."height"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.ISACTIVE](../../../source/tables/adempiere.m_packagemps.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LENGTH` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PACKAGEMPS.LENGTH](../../../source/tables/adempiere.m_packagemps.md) | `latest."length"` |
| `M_PACKAGE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | [ADEMPIERE.M_PACKAGEMPS.M_PACKAGE_ID](../../../source/tables/adempiere.m_packagemps.md) | `latest."m_package_id"` |
| `M_PACKAGEMPS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PACKAGEMPS.M_PACKAGEMPS_ID](../../../source/tables/adempiere.m_packagemps.md) | `latest."m_packagemps_id"` |
| `M_PACKAGEMPS_UU` | `varchar` |  |  | [ADEMPIERE.M_PACKAGEMPS.M_PACKAGEMPS_UU](../../../source/tables/adempiere.m_packagemps.md) | `latest."m_packagemps_uu"` |
| `MASTERTRACKINGNO` | `varchar` |  |  | [ADEMPIERE.M_PACKAGEMPS.MASTERTRACKINGNO](../../../source/tables/adempiere.m_packagemps.md) | `latest."mastertrackingno"` |
| `PRICE` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PACKAGEMPS.PRICE](../../../source/tables/adempiere.m_packagemps.md) | `latest."price"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.PROCESSED](../../../source/tables/adempiere.m_packagemps.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.M_PACKAGEMPS.SEQNO](../../../source/tables/adempiere.m_packagemps.md) | `latest."seqno"` |
| `TRACKINGNO` | `varchar` |  |  | [ADEMPIERE.M_PACKAGEMPS.TRACKINGNO](../../../source/tables/adempiere.m_packagemps.md) | `latest."trackingno"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.UPDATED](../../../source/tables/adempiere.m_packagemps.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PACKAGEMPS.UPDATEDBY](../../../source/tables/adempiere.m_packagemps.md) | `latest."updatedby"` |
| `WEIGHT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PACKAGEMPS.WEIGHT](../../../source/tables/adempiere.m_packagemps.md) | `latest."weight"` |
| `WIDTH` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PACKAGEMPS.WIDTH](../../../source/tables/adempiere.m_packagemps.md) | `latest."width"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_LENGTH_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMLENGTH_MPACKAGEMPS | — |
| `C_UOM_WEIGHT_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMWEIGHT_MPACKAGEMPS | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PACKAGE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PACKAGE_ID` | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID" | foreign-key | foreign key MPACKAGE_MPACKAGEMPS | — |
| `M_PACKAGEMPS_ID` | unique | primary-key | the source's primary key | — |
| `M_PACKAGEMPS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PACKAGEMPS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PACKAGEMPS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PACKAGEMPS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_UOM_LENGTH_ID",
    "C_UOM_WEIGHT_ID",
    "CREATED",
    "CREATEDBY",
    "CREATEFROM",
    "DESCRIPTION",
    "HEIGHT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LENGTH",
    "M_PACKAGE_ID",
    "M_PACKAGEMPS_ID",
    "M_PACKAGEMPS_UU",
    "MASTERTRACKINGNO",
    "PRICE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "SEQNO",
    "TRACKINGNO",
    "UPDATED",
    "UPDATEDBY",
    "WEIGHT",
    "WIDTH",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
