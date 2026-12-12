---
title: "ADEMPIERE__M_SHIPPERCFG"
order: 910
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8b949e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_SHIPPERCFG

The silver table `silver_ADEMPIERE.M_SHIPPERCFG` holds the source table `ADEMPIERE.M_SHIPPERCFG` cleaned and typed for use: 19 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPERCFG](../../../source/data-model/m/m_shippercfg.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPERCFG` |
| Relation | `silver_ADEMPIERE.M_SHIPPERCFG` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPERCFG.sql` |
| Materialized | table |
| Key | M_SHIPPERCFG_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERCFG.AD_CLIENT_ID](../../../source/data-model/m/m_shippercfg.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERCFG.AD_ORG_ID](../../../source/data-model/m/m_shippercfg.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPERCFG.CREATED](../../../source/data-model/m/m_shippercfg.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERCFG.CREATEDBY](../../../source/data-model/m/m_shippercfg.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_SHIPPERCFG.DESCRIPTION](../../../source/data-model/m/m_shippercfg.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERCFG.ISACTIVE](../../../source/data-model/m/m_shippercfg.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINTERNATIONAL` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERCFG.ISINTERNATIONAL](../../../source/data-model/m/m_shippercfg.md) | `CASE latest."isinternational" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISONLINE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERCFG.ISONLINE](../../../source/data-model/m/m_shippercfg.md) | `CASE latest."isonline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRESIDENTIAL` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERCFG.ISRESIDENTIAL](../../../source/data-model/m/m_shippercfg.md) | `CASE latest."isresidential" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSATURDAYDELIVERY` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERCFG.ISSATURDAYDELIVERY](../../../source/data-model/m/m_shippercfg.md) | `CASE latest."issaturdaydelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_SHIPPERCFG.NAME](../../../source/data-model/m/m_shippercfg.md) | `latest."name"` |
| `SHIPPINGSERVICECODE` | `varchar` |  | [ADEMPIERE.M_SHIPPERCFG.SHIPPINGSERVICECODE](../../../source/data-model/m/m_shippercfg.md) | `latest."shippingservicecode"` |
| `TRACKINGURL` | `varchar` |  | [ADEMPIERE.M_SHIPPERCFG.TRACKINGURL](../../../source/data-model/m/m_shippercfg.md) | `latest."trackingurl"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPERCFG.UPDATED](../../../source/data-model/m/m_shippercfg.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERCFG.UPDATEDBY](../../../source/data-model/m/m_shippercfg.md) | `latest."updatedby"` |
| `M_SHIPPERCFG_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_SHIPPERCFG.M_SHIPPERCFG_ID](../../../source/data-model/m/m_shippercfg.md) | `latest."m_shippercfg_id"` |
| `M_SHIPPERCFG_UU` | `varchar` |  | [ADEMPIERE.M_SHIPPERCFG.M_SHIPPERCFG_UU](../../../source/data-model/m/m_shippercfg.md) | `latest."m_shippercfg_uu"` |
| `M_SHIPPINGPROCESSORCFG_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID" | [ADEMPIERE.M_SHIPPERCFG.M_SHIPPINGPROCESSORCFG_ID](../../../source/data-model/m/m_shippercfg.md) | `latest."m_shippingprocessorcfg_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.M_SHIPPERCFG.COPYFROM](../../../source/data-model/m/m_shippercfg.md) | `latest."copyfrom"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISINTERNATIONAL` | not_null | not-null | the source column is NOT NULL |
| `ISONLINE` | not_null | not-null | the source column is NOT NULL |
| `ISRESIDENTIAL` | not_null | not-null | the source column is NOT NULL |
| `ISSATURDAYDELIVERY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPERCFG_ID` | unique | primary-key | the source's primary key |
| `M_SHIPPERCFG_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPINGPROCESSORCFG_ID` | relationships → ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID" | foreign-key | foreign key MSHIPPINGPROCESSORCFG_MSHIPPER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_SHIPPERCFG') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_SHIPPERCFG') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_SHIPPERCFG_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISINTERNATIONAL" when 'Y' then true when 'N' then false end as "ISINTERNATIONAL",
    case "ISONLINE" when 'Y' then true when 'N' then false end as "ISONLINE",
    case "ISRESIDENTIAL" when 'Y' then true when 'N' then false end as "ISRESIDENTIAL",
    case "ISSATURDAYDELIVERY" when 'Y' then true when 'N' then false end as "ISSATURDAYDELIVERY",
    "NAME",
    "SHIPPINGSERVICECODE",
    "TRACKINGURL",
    "UPDATED",
    "UPDATEDBY",
    "M_SHIPPERCFG_ID",
    "M_SHIPPERCFG_UU",
    "M_SHIPPINGPROCESSORCFG_ID",
    "COPYFROM",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
