---
title: "ADEMPIERE__M_PROMOTIONPRECONDITION"
order: 895
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b5c79e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PROMOTIONPRECONDITION

The silver table `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` holds the source table `ADEMPIERE.M_PROMOTIONPRECONDITION` cleaned and typed for use: 21 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PROMOTIONPRECONDITION` |
| Relation | `silver_ADEMPIERE.M_PROMOTIONPRECONDITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PROMOTIONPRECONDITION.sql` |
| Materialized | table |
| Key | M_PROMOTIONPRECONDITION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.AD_CLIENT_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.AD_ORG_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."ad_org_id"` |
| `C_BP_GROUP_ID` | `bigint` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.M_PROMOTIONPRECONDITION.C_BP_GROUP_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."c_bp_group_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_PROMOTIONPRECONDITION.C_BPARTNER_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."c_bpartner_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.CREATED](../../../source/data-model/m/m_promotionprecondition.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.CREATEDBY](../../../source/data-model/m/m_promotionprecondition.md) | `latest."createdby"` |
| `ENDDATE` | `timestamp(6)` |  | [ADEMPIERE.M_PROMOTIONPRECONDITION.ENDDATE](../../../source/data-model/m/m_promotionprecondition.md) | `latest."enddate"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.ISACTIVE](../../../source/data-model/m/m_promotionprecondition.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRICELIST_ID` | `bigint` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.M_PROMOTIONPRECONDITION.M_PRICELIST_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."m_pricelist_id"` |
| `M_PROMOTIONPRECONDITION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.M_PROMOTIONPRECONDITION_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."m_promotionprecondition_id"` |
| `M_PROMOTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | [ADEMPIERE.M_PROMOTIONPRECONDITION.M_PROMOTION_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."m_promotion_id"` |
| `M_WAREHOUSE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_PROMOTIONPRECONDITION.M_WAREHOUSE_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."m_warehouse_id"` |
| `PROMOTIONCODE` | `varchar` |  | [ADEMPIERE.M_PROMOTIONPRECONDITION.PROMOTIONCODE](../../../source/data-model/m/m_promotionprecondition.md) | `latest."promotioncode"` |
| `PROMOTIONCOUNTER` | `bigint` |  | [ADEMPIERE.M_PROMOTIONPRECONDITION.PROMOTIONCOUNTER](../../../source/data-model/m/m_promotionprecondition.md) | `latest."promotioncounter"` |
| `PROMOTIONUSAGELIMIT` | `bigint` |  | [ADEMPIERE.M_PROMOTIONPRECONDITION.PROMOTIONUSAGELIMIT](../../../source/data-model/m/m_promotionprecondition.md) | `latest."promotionusagelimit"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.SEQNO](../../../source/data-model/m/m_promotionprecondition.md) | `latest."seqno"` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.STARTDATE](../../../source/data-model/m/m_promotionprecondition.md) | `latest."startdate"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.UPDATED](../../../source/data-model/m/m_promotionprecondition.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONPRECONDITION.UPDATEDBY](../../../source/data-model/m/m_promotionprecondition.md) | `latest."updatedby"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_PROMOTIONPRECONDITION.C_ACTIVITY_ID](../../../source/data-model/m/m_promotionprecondition.md) | `latest."c_activity_id"` |
| `M_PROMOTIONPRECONDITION_UU` | `varchar` |  | [ADEMPIERE.M_PROMOTIONPRECONDITION.M_PROMOTIONPRECONDITION_UU](../../../source/data-model/m/m_promotionprecondition.md) | `latest."m_promotionprecondition_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_MPROMOTIONPRECONDITIO |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MPROMOTIONPRECONDITI |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_MPROMOTIONPRECONDIT |
| `M_PROMOTIONPRECONDITION_ID` | unique | primary-key | the source's primary key |
| `M_PROMOTIONPRECONDITION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PROMOTION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PROMOTION_ID` | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | foreign-key | foreign key MPROMOTION_MPROMOTIONPRECONDIT |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MPROMOTIONPRECONDIT |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MPROMOTIONPRECONDITI |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PROMOTIONPRECONDITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PROMOTIONPRECONDITION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PROMOTIONPRECONDITION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_BP_GROUP_ID",
    "C_BPARTNER_ID",
    "CREATED",
    "CREATEDBY",
    "ENDDATE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_PRICELIST_ID",
    "M_PROMOTIONPRECONDITION_ID",
    "M_PROMOTION_ID",
    "M_WAREHOUSE_ID",
    "PROMOTIONCODE",
    "PROMOTIONCOUNTER",
    "PROMOTIONUSAGELIMIT",
    "SEQNO",
    "STARTDATE",
    "UPDATED",
    "UPDATEDBY",
    "C_ACTIVITY_ID",
    "M_PROMOTIONPRECONDITION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
