---
title: "ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY"
order: 705
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.991cfa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY

The silver table `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` holds the source table `ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` cleaned and typed for use: 13 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` |
| Relation | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY.sql` |
| Materialized | table |
| Key | C_RFQ_TOPICSUBSCRIBERONLY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_RFQ_TOPICSUBSCRIBERONLY_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.C_RFQ_TOPICSUBSCRIBERONLY_ID](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."c_rfq_topicsubscriberonly_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.AD_CLIENT_ID](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.AD_ORG_ID](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.ISACTIVE](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.CREATED](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.CREATEDBY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.UPDATED](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.UPDATEDBY](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."updatedby"` |
| `C_RFQ_TOPICSUBSCRIBER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_RFQ_TOPICSUBSCRIBER."C_RFQ_TOPICSUBSCRIBER_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.C_RFQ_TOPICSUBSCRIBER_ID](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."c_rfq_topicsubscriber_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.DESCRIPTION](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."description"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.M_PRODUCT_ID](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."m_product_id"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.M_PRODUCT_CATEGORY_ID](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."m_product_category_id"` |
| `C_RFQ_TOPICSUBSCRIBERONLY_UU` | `varchar` |  | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY.C_RFQ_TOPICSUBSCRIBERONLY_UU](../../../source/data-model/c/c_rfq_topicsubscriberonly.md) | `latest."c_rfq_topicsubscriberonly_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_RFQ_TOPICSUBSCRIBERONLY_ID` | unique | primary-key | the source's primary key |
| `C_RFQ_TOPICSUBSCRIBERONLY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_RFQ_TOPICSUBSCRIBER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_RFQ_TOPICSUBSCRIBER_ID` | relationships → ADEMPIERE__C_RFQ_TOPICSUBSCRIBER."C_RFQ_TOPICSUBSCRIBER_ID" | foreign-key | foreign key CRFQTOPICSUBSCRIBER_ONLY |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CRFQTSUBONLY |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODCATEGORY_CRFQTSUBONLY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQ_TOPICSUBSCRIBERONLY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQ_TOPICSUBSCRIBERONLY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQ_TOPICSUBSCRIBERONLY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQ_TOPICSUBSCRIBERONLY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RFQ_TOPICSUBSCRIBER_ID",
    "DESCRIPTION",
    "M_PRODUCT_ID",
    "M_PRODUCT_CATEGORY_ID",
    "C_RFQ_TOPICSUBSCRIBERONLY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
