---
title: "ADEMPIERE__M_SHIPPERLABELSCFG"
order: 912
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.043a3b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_SHIPPERLABELSCFG

The silver table `silver_ADEMPIERE.M_SHIPPERLABELSCFG` holds the source table `ADEMPIERE.M_SHIPPERLABELSCFG` cleaned and typed for use: 17 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPERLABELSCFG](../../../source/data-model/m/m_shipperlabelscfg.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPERLABELSCFG` |
| Relation | `silver_ADEMPIERE.M_SHIPPERLABELSCFG` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPERLABELSCFG.sql` |
| Materialized | table |
| Key | M_SHIPPERLABELSCFG_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.AD_CLIENT_ID](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.AD_ORG_ID](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.CREATED](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.CREATEDBY](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_SHIPPERLABELSCFG.DESCRIPTION](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."description"` |
| `HEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPERLABELSCFG.HEIGHT](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."height"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.ISACTIVE](../../../source/data-model/m/m_shipperlabelscfg.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.ISDEFAULT](../../../source/data-model/m/m_shipperlabelscfg.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LABELPRINTMETHOD` | `varchar` | accepted values `E` Eltron, `I` Image, `Z` Zebra | [ADEMPIERE.M_SHIPPERLABELSCFG.LABELPRINTMETHOD](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."labelprintmethod"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.NAME](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.UPDATED](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.UPDATEDBY](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.VALUE](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."value"` |
| `WIDTH` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPERLABELSCFG.WIDTH](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."width"` |
| `M_SHIPPERCFG_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID" | [ADEMPIERE.M_SHIPPERLABELSCFG.M_SHIPPERCFG_ID](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."m_shippercfg_id"` |
| `M_SHIPPERLABELSCFG_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_SHIPPERLABELSCFG.M_SHIPPERLABELSCFG_ID](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."m_shipperlabelscfg_id"` |
| `M_SHIPPERLABELSCFG_UU` | `varchar` |  | [ADEMPIERE.M_SHIPPERLABELSCFG.M_SHIPPERLABELSCFG_UU](../../../source/data-model/m/m_shipperlabelscfg.md) | `latest."m_shipperlabelscfg_uu"` |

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
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPERCFG_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPERCFG_ID` | relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID" | foreign-key | foreign key MSHIPPERCFG_MSHIPPERLABELSCFG |
| `M_SHIPPERLABELSCFG_ID` | unique | primary-key | the source's primary key |
| `M_SHIPPERLABELSCFG_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_SHIPPERLABELSCFG') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_SHIPPERLABELSCFG') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_SHIPPERLABELSCFG_ID"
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
    "HEIGHT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "LABELPRINTMETHOD",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "WIDTH",
    "M_SHIPPERCFG_ID",
    "M_SHIPPERLABELSCFG_ID",
    "M_SHIPPERLABELSCFG_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
