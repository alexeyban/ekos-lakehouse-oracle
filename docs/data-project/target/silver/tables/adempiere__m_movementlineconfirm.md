---
title: "ADEMPIERE__M_MOVEMENTLINECONFIRM"
order: 861
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.2e7cbd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_MOVEMENTLINECONFIRM

The silver table `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM` holds the source table `ADEMPIERE.M_MOVEMENTLINECONFIRM` cleaned and typed for use: 18 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_MOVEMENTLINECONFIRM](../../../source/data-model/m/m_movementlineconfirm.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_MOVEMENTLINECONFIRM` |
| Relation | `silver_ADEMPIERE.M_MOVEMENTLINECONFIRM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_MOVEMENTLINECONFIRM.sql` |
| Materialized | table |
| Key | M_MOVEMENTLINECONFIRM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_MOVEMENTLINECONFIRM_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.M_MOVEMENTLINECONFIRM_ID](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."m_movementlineconfirm_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.AD_CLIENT_ID](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.AD_ORG_ID](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.ISACTIVE](../../../source/data-model/m/m_movementlineconfirm.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.CREATED](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.CREATEDBY](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.UPDATED](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.UPDATEDBY](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."updatedby"` |
| `M_MOVEMENTCONFIRM_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_MOVEMENTCONFIRM."M_MOVEMENTCONFIRM_ID" | [ADEMPIERE.M_MOVEMENTLINECONFIRM.M_MOVEMENTCONFIRM_ID](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."m_movementconfirm_id"` |
| `M_MOVEMENTLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | [ADEMPIERE.M_MOVEMENTLINECONFIRM.M_MOVEMENTLINE_ID](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."m_movementline_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_MOVEMENTLINECONFIRM.DESCRIPTION](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."description"` |
| `TARGETQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.TARGETQTY](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."targetqty"` |
| `CONFIRMEDQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.CONFIRMEDQTY](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."confirmedqty"` |
| `DIFFERENCEQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.DIFFERENCEQTY](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."differenceqty"` |
| `SCRAPPEDQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.SCRAPPEDQTY](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."scrappedqty"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENTLINECONFIRM.PROCESSED](../../../source/data-model/m/m_movementlineconfirm.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_INVENTORYLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | [ADEMPIERE.M_MOVEMENTLINECONFIRM.M_INVENTORYLINE_ID](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."m_inventoryline_id"` |
| `M_MOVEMENTLINECONFIRM_UU` | `varchar` |  | [ADEMPIERE.M_MOVEMENTLINECONFIRM.M_MOVEMENTLINECONFIRM_UU](../../../source/data-model/m/m_movementlineconfirm.md) | `latest."m_movementlineconfirm_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_MOVEMENTLINECONFIRM_ID` | unique | primary-key | the source's primary key |
| `M_MOVEMENTLINECONFIRM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_MOVEMENTCONFIRM_ID` | not_null | not-null | the source column is NOT NULL |
| `M_MOVEMENTCONFIRM_ID` | relationships → ADEMPIERE__M_MOVEMENTCONFIRM."M_MOVEMENTCONFIRM_ID" | foreign-key | foreign key MMOVEMENTCONFIRM_MMOVLINECONF |
| `M_MOVEMENTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_MOVEMENTLINE_ID` | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID" | foreign-key | foreign key MMOVEMENTLINE_MMOVLINECONFIRM |
| `TARGETQTY` | not_null | not-null | the source column is NOT NULL |
| `CONFIRMEDQTY` | not_null | not-null | the source column is NOT NULL |
| `DIFFERENCEQTY` | not_null | not-null | the source column is NOT NULL |
| `SCRAPPEDQTY` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `M_INVENTORYLINE_ID` | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID" | foreign-key | foreign key MINVENTORYLINE_MMOVLINECONFIRM |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_MOVEMENTLINECONFIRM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_MOVEMENTLINECONFIRM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_MOVEMENTLINECONFIRM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_MOVEMENTLINECONFIRM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_MOVEMENTCONFIRM_ID",
    "M_MOVEMENTLINE_ID",
    "DESCRIPTION",
    "TARGETQTY",
    "CONFIRMEDQTY",
    "DIFFERENCEQTY",
    "SCRAPPEDQTY",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_INVENTORYLINE_ID",
    "M_MOVEMENTLINECONFIRM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
