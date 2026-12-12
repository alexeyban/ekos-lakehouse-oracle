---
title: "ADEMPIERE__M_PROMOTIONDISTRIBUTION"
order: 891
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.516d66
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PROMOTIONDISTRIBUTION

The silver table `silver_ADEMPIERE.M_PROMOTIONDISTRIBUTION` holds the source table `ADEMPIERE.M_PROMOTIONDISTRIBUTION` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PROMOTIONDISTRIBUTION](../../../source/data-model/m/m_promotiondistribution.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PROMOTIONDISTRIBUTION` |
| Relation | `silver_ADEMPIERE.M_PROMOTIONDISTRIBUTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PROMOTIONDISTRIBUTION.sql` |
| Materialized | table |
| Key | M_PROMOTIONDISTRIBUTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.AD_CLIENT_ID](../../../source/data-model/m/m_promotiondistribution.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.AD_ORG_ID](../../../source/data-model/m/m_promotiondistribution.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.CREATED](../../../source/data-model/m/m_promotiondistribution.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.CREATEDBY](../../../source/data-model/m/m_promotiondistribution.md) | `latest."createdby"` |
| `DISTRIBUTIONSORTING` | `varchar` |  | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.DISTRIBUTIONSORTING](../../../source/data-model/m/m_promotiondistribution.md) | `latest."distributionsorting"` |
| `DISTRIBUTIONTYPE` | `varchar` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.DISTRIBUTIONTYPE](../../../source/data-model/m/m_promotiondistribution.md) | `latest."distributiontype"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.ISACTIVE](../../../source/data-model/m/m_promotiondistribution.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PROMOTIONDISTRIBUTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.M_PROMOTIONDISTRIBUTION_ID](../../../source/data-model/m/m_promotiondistribution.md) | `latest."m_promotiondistribution_id"` |
| `M_PROMOTIONLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PROMOTIONLINE."M_PROMOTIONLINE_ID" | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.M_PROMOTIONLINE_ID](../../../source/data-model/m/m_promotiondistribution.md) | `latest."m_promotionline_id"` |
| `M_PROMOTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.M_PROMOTION_ID](../../../source/data-model/m/m_promotiondistribution.md) | `latest."m_promotion_id"` |
| `OPERATION` | `varchar` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.OPERATION](../../../source/data-model/m/m_promotiondistribution.md) | `latest."operation"` |
| `QTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.QTY](../../../source/data-model/m/m_promotiondistribution.md) | `latest."qty"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.SEQNO](../../../source/data-model/m/m_promotiondistribution.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.UPDATED](../../../source/data-model/m/m_promotiondistribution.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.UPDATEDBY](../../../source/data-model/m/m_promotiondistribution.md) | `latest."updatedby"` |
| `M_PROMOTIONDISTRIBUTION_UU` | `varchar` |  | [ADEMPIERE.M_PROMOTIONDISTRIBUTION.M_PROMOTIONDISTRIBUTION_UU](../../../source/data-model/m/m_promotiondistribution.md) | `latest."m_promotiondistribution_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DISTRIBUTIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_PROMOTIONDISTRIBUTION_ID` | unique | primary-key | the source's primary key |
| `M_PROMOTIONDISTRIBUTION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PROMOTIONLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PROMOTIONLINE_ID` | relationships → ADEMPIERE__M_PROMOTIONLINE."M_PROMOTIONLINE_ID" | foreign-key | foreign key MPROMOTIONLINE_MPROMOTIONDISTR |
| `M_PROMOTION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PROMOTION_ID` | relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID" | foreign-key | foreign key MPROMOTION_MPROMOTIONDISTRIBUT |
| `OPERATION` | not_null | not-null | the source column is NOT NULL |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PROMOTIONDISTRIBUTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PROMOTIONDISTRIBUTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PROMOTIONDISTRIBUTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DISTRIBUTIONSORTING",
    "DISTRIBUTIONTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_PROMOTIONDISTRIBUTION_ID",
    "M_PROMOTIONLINE_ID",
    "M_PROMOTION_ID",
    "OPERATION",
    "QTY",
    "SEQNO",
    "UPDATED",
    "UPDATEDBY",
    "M_PROMOTIONDISTRIBUTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
