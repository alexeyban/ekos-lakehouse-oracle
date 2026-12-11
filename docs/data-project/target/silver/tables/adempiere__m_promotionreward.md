---
title: "ADEMPIERE__M_PROMOTIONREWARD"
order: 896
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1fa1a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PROMOTIONREWARD

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PROMOTIONREWARD](../../../source/tables/adempiere.m_promotionreward.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PROMOTIONREWARD` |
| Relation | `silver_ADEMPIERE.M_PROMOTIONREWARD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PROMOTIONREWARD.sql` |
| Materialized | table |
| Key | M_PROMOTIONREWARD_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.AD_CLIENT_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.AD_ORG_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."ad_org_id"` |
| `AMOUNT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PROMOTIONREWARD.AMOUNT](../../../source/tables/adempiere.m_promotionreward.md) | `latest."amount"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_PROMOTIONREWARD.C_CHARGE_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."c_charge_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.CREATED](../../../source/tables/adempiere.m_promotionreward.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.CREATEDBY](../../../source/tables/adempiere.m_promotionreward.md) | `latest."createdby"` |
| `DISTRIBUTIONSORTING` | `varchar` |  |  | [ADEMPIERE.M_PROMOTIONREWARD.DISTRIBUTIONSORTING](../../../source/tables/adempiere.m_promotionreward.md) | `latest."distributionsorting"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.ISACTIVE](../../../source/tables/adempiere.m_promotionreward.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFORALLDISTRIBUTION` | `boolean` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.ISFORALLDISTRIBUTION](../../../source/tables/adempiere.m_promotionreward.md) | `CASE latest."isforalldistribution" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSAMEDISTRIBUTION` | `boolean` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.ISSAMEDISTRIBUTION](../../../source/tables/adempiere.m_promotionreward.md) | `CASE latest."issamedistribution" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PROMOTIONDISTRIBUTION_ID` | `bigint` |  | relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID" | [ADEMPIERE.M_PROMOTIONREWARD.M_PROMOTIONDISTRIBUTION_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."m_promotiondistribution_id"` |
| `M_PROMOTIONREWARD_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PROMOTIONREWARD.M_PROMOTIONREWARD_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."m_promotionreward_id"` |
| `M_PROMOTION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | [ADEMPIERE.M_PROMOTIONREWARD.M_PROMOTION_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."m_promotion_id"` |
| `M_TARGETDISTRIBUTION_ID` | `bigint` |  | relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID" | [ADEMPIERE.M_PROMOTIONREWARD.M_TARGETDISTRIBUTION_ID](../../../source/tables/adempiere.m_promotionreward.md) | `latest."m_targetdistribution_id"` |
| `QTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PROMOTIONREWARD.QTY](../../../source/tables/adempiere.m_promotionreward.md) | `latest."qty"` |
| `REWARDTYPE` | `varchar` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.REWARDTYPE](../../../source/tables/adempiere.m_promotionreward.md) | `latest."rewardtype"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.SEQNO](../../../source/tables/adempiere.m_promotionreward.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.UPDATED](../../../source/tables/adempiere.m_promotionreward.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PROMOTIONREWARD.UPDATEDBY](../../../source/tables/adempiere.m_promotionreward.md) | `latest."updatedby"` |
| `M_PROMOTIONREWARD_UU` | `varchar` |  |  | [ADEMPIERE.M_PROMOTIONREWARD.M_PROMOTIONREWARD_UU](../../../source/tables/adempiere.m_promotionreward.md) | `latest."m_promotionreward_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MPROMOTIONREWARD | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISFORALLDISTRIBUTION` | not_null | not-null | the source column is NOT NULL | — |
| `ISSAMEDISTRIBUTION` | not_null | not-null | the source column is NOT NULL | — |
| `M_PROMOTIONDISTRIBUTION_ID` | relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID" | foreign-key | foreign key MPROMOTIONDISTRIBUTION_MPROMOT | — |
| `M_PROMOTIONREWARD_ID` | unique | primary-key | the source's primary key | — |
| `M_PROMOTIONREWARD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PROMOTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PROMOTION_ID` | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | foreign-key | foreign key MPROMOTION_MPROMOTIONREWARD | — |
| `M_TARGETDISTRIBUTION_ID` | relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID" | foreign-key | foreign key MTARGETDISTRIBUTION_MPROMOTION | — |
| `REWARDTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PROMOTIONREWARD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PROMOTIONREWARD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PROMOTIONREWARD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AMOUNT",
    "C_CHARGE_ID",
    "CREATED",
    "CREATEDBY",
    "DISTRIBUTIONSORTING",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISFORALLDISTRIBUTION" when 'Y' then true when 'N' then false end as "ISFORALLDISTRIBUTION",
    case "ISSAMEDISTRIBUTION" when 'Y' then true when 'N' then false end as "ISSAMEDISTRIBUTION",
    "M_PROMOTIONDISTRIBUTION_ID",
    "M_PROMOTIONREWARD_ID",
    "M_PROMOTION_ID",
    "M_TARGETDISTRIBUTION_ID",
    "QTY",
    "REWARDTYPE",
    "SEQNO",
    "UPDATED",
    "UPDATEDBY",
    "M_PROMOTIONREWARD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
