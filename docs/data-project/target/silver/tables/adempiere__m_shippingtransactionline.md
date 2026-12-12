---
title: "ADEMPIERE__M_SHIPPINGTRANSACTIONLINE"
order: 920
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.809ee9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_SHIPPINGTRANSACTIONLINE

The silver table `silver_ADEMPIERE.M_SHIPPINGTRANSACTIONLINE` holds the source table `ADEMPIERE.M_SHIPPINGTRANSACTIONLINE` cleaned and typed for use: 23 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE](../../../source/data-model/m/m_shippingtransactionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTIONLINE` |
| Relation | `silver_ADEMPIERE.M_SHIPPINGTRANSACTIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPINGTRANSACTIONLINE.sql` |
| Materialized | table |
| Key | M_SHIPPINGTRANSACTIONLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.AD_CLIENT_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.AD_ORG_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."ad_org_id"` |
| `C_UOM_LENGTH_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.C_UOM_LENGTH_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."c_uom_length_id"` |
| `C_UOM_WEIGHT_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.C_UOM_WEIGHT_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."c_uom_weight_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.CREATED](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.CREATEDBY](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.DESCRIPTION](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."description"` |
| `HEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.HEIGHT](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."height"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.ISACTIVE](../../../source/data-model/m/m_shippingtransactionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LENGTH` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.LENGTH](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."length"` |
| `M_SHIPPINGTRANSACTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_SHIPPINGTRANSACTION."M_SHIPPINGTRANSACTION_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.M_SHIPPINGTRANSACTION_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."m_shippingtransaction_id"` |
| `M_SHIPPINGTRANSACTIONLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.M_SHIPPINGTRANSACTIONLINE_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."m_shippingtransactionline_id"` |
| `M_SHIPPINGTRANSACTIONLINE_UU` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.M_SHIPPINGTRANSACTIONLINE_UU](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."m_shippingtransactionline_uu"` |
| `MASTERTRACKINGNO` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.MASTERTRACKINGNO](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."mastertrackingno"` |
| `PRICE` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.PRICE](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."price"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.PROCESSED](../../../source/data-model/m/m_shippingtransactionline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.SEQNO](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."seqno"` |
| `TRACKINGNO` | `varchar` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.TRACKINGNO](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."trackingno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.UPDATED](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.UPDATEDBY](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."updatedby"` |
| `WEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.WEIGHT](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."weight"` |
| `WIDTH` | `decimal(38,10)` |  | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.WIDTH](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."width"` |
| `M_PACKAGEMPS_ID` | `bigint` | relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID" | [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE.M_PACKAGEMPS_ID](../../../source/data-model/m/m_shippingtransactionline.md) | `latest."m_packagemps_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_LENGTH_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMLENGTH_MSHIPPINGTRANSACTLN |
| `C_UOM_WEIGHT_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMWEIGHT_MSHIPPINGTRANSACTLN |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPINGTRANSACTION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPINGTRANSACTION_ID` | relationships → ADEMPIERE__M_SHIPPINGTRANSACTION."M_SHIPPINGTRANSACTION_ID" | foreign-key | foreign key MSHIPPINGTRANSACTION_MSHIPPING |
| `M_SHIPPINGTRANSACTIONLINE_ID` | unique | primary-key | the source's primary key |
| `M_SHIPPINGTRANSACTIONLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PACKAGEMPS_ID` | relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID" | foreign-key | foreign key MPACKAGEMPS_MSHIPPINGTRANSACTI |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_SHIPPINGTRANSACTIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_SHIPPINGTRANSACTIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_SHIPPINGTRANSACTIONLINE_ID"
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
    "DESCRIPTION",
    "HEIGHT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LENGTH",
    "M_SHIPPINGTRANSACTION_ID",
    "M_SHIPPINGTRANSACTIONLINE_ID",
    "M_SHIPPINGTRANSACTIONLINE_UU",
    "MASTERTRACKINGNO",
    "PRICE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "SEQNO",
    "TRACKINGNO",
    "UPDATED",
    "UPDATEDBY",
    "WEIGHT",
    "WIDTH",
    "M_PACKAGEMPS_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
