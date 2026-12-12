---
title: "ADEMPIERE__M_SHIPPERLABELS"
order: 911
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a6b963
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_SHIPPERLABELS

The silver table `silver_ADEMPIERE.M_SHIPPERLABELS` holds the source table `ADEMPIERE.M_SHIPPERLABELS` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPERLABELS](../../../source/data-model/m/m_shipperlabels.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPERLABELS` |
| Relation | `silver_ADEMPIERE.M_SHIPPERLABELS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPERLABELS.sql` |
| Materialized | table |
| Key | M_SHIPPERLABELS_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELS.AD_CLIENT_ID](../../../source/data-model/m/m_shipperlabels.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELS.AD_ORG_ID](../../../source/data-model/m/m_shipperlabels.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPERLABELS.CREATED](../../../source/data-model/m/m_shipperlabels.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELS.CREATEDBY](../../../source/data-model/m/m_shipperlabels.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERLABELS.ISACTIVE](../../../source/data-model/m/m_shipperlabels.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERLABELS.ISDEFAULT](../../../source/data-model/m/m_shipperlabels.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LABELPRINTMETHOD` | `varchar` | accepted values `E` Eltron, `I` Image, `Z` Zebra | [ADEMPIERE.M_SHIPPERLABELS.LABELPRINTMETHOD](../../../source/data-model/m/m_shipperlabels.md) | `latest."labelprintmethod"` |
| `M_SHIPPER_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_SHIPPERLABELS.M_SHIPPER_ID](../../../source/data-model/m/m_shipperlabels.md) | `latest."m_shipper_id"` |
| `M_SHIPPERLABELS_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_SHIPPERLABELS.M_SHIPPERLABELS_ID](../../../source/data-model/m/m_shipperlabels.md) | `latest."m_shipperlabels_id"` |
| `M_SHIPPERLABELS_UU` | `varchar` |  | [ADEMPIERE.M_SHIPPERLABELS.M_SHIPPERLABELS_UU](../../../source/data-model/m/m_shipperlabels.md) | `latest."m_shipperlabels_uu"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPERLABELS.UPDATED](../../../source/data-model/m/m_shipperlabels.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELS.UPDATEDBY](../../../source/data-model/m/m_shipperlabels.md) | `latest."updatedby"` |
| `M_SHIPPERLABELSCFG_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_SHIPPERLABELSCFG."M_SHIPPERLABELSCFG_ID" | [ADEMPIERE.M_SHIPPERLABELS.M_SHIPPERLABELSCFG_ID](../../../source/data-model/m/m_shipperlabels.md) | `latest."m_shipperlabelscfg_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_SHIPPERLABELS.NAME](../../../source/data-model/m/m_shipperlabels.md) | `latest."name"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `LABELPRINTMETHOD` | accepted values `E` Eltron, `I` Image, `Z` Zebra | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_SHIPPER_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MSHIPPERLABELS |
| `M_SHIPPERLABELS_ID` | unique | primary-key | the source's primary key |
| `M_SHIPPERLABELS_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPERLABELSCFG_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPERLABELSCFG_ID` | relationships → ADEMPIERE__M_SHIPPERLABELSCFG."M_SHIPPERLABELSCFG_ID" | foreign-key | foreign key MSHIPPERLABELSCFG_MSHIPPERLABE |
| `NAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_SHIPPERLABELS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_SHIPPERLABELS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_SHIPPERLABELS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "LABELPRINTMETHOD",
    "M_SHIPPER_ID",
    "M_SHIPPERLABELS_ID",
    "M_SHIPPERLABELS_UU",
    "UPDATED",
    "UPDATEDBY",
    "M_SHIPPERLABELSCFG_ID",
    "NAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
