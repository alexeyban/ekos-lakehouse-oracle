---
title: "ADEMPIERE__PP_ORDER_NODE_PRODUCT"
order: 970
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8f1be2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER_NODE_PRODUCT

The silver table `silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT` holds the source table `ADEMPIERE.PP_ORDER_NODE_PRODUCT` cleaned and typed for use: 17 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_NODE_PRODUCT](../../../source/data-model/pp/pp_order_node_product.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_NODE_PRODUCT` |
| Relation | `silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_NODE_PRODUCT.sql` |
| Materialized | table |
| Key | PP_ORDER_NODE_PRODUCT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.AD_CLIENT_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.AD_ORG_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.CREATED](../../../source/data-model/pp/pp_order_node_product.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.CREATEDBY](../../../source/data-model/pp/pp_order_node_product.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.ISACTIVE](../../../source/data-model/pp/pp_order_node_product.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.M_PRODUCT_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."m_product_id"` |
| `PP_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.PP_ORDER_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."pp_order_id"` |
| `PP_ORDER_NODE_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.PP_ORDER_NODE_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."pp_order_node_id"` |
| `PP_ORDER_NODE_PRODUCT_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.PP_ORDER_NODE_PRODUCT_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."pp_order_node_product_id"` |
| `PP_ORDER_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.PP_ORDER_WORKFLOW_ID](../../../source/data-model/pp/pp_order_node_product.md) | `latest."pp_order_workflow_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.UPDATED](../../../source/data-model/pp/pp_order_node_product.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.UPDATEDBY](../../../source/data-model/pp/pp_order_node_product.md) | `latest."updatedby"` |
| `YIELD` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.YIELD](../../../source/data-model/pp/pp_order_node_product.md) | `latest."yield"` |
| `ISSUBCONTRACTING` | `boolean` |  | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.ISSUBCONTRACTING](../../../source/data-model/pp/pp_order_node_product.md) | `CASE latest."issubcontracting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.SEQNO](../../../source/data-model/pp/pp_order_node_product.md) | `latest."seqno"` |
| `QTY` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.QTY](../../../source/data-model/pp/pp_order_node_product.md) | `latest."qty"` |
| `PP_ORDER_NODE_PRODUCT_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE_PRODUCT.PP_ORDER_NODE_PRODUCT_UU](../../../source/data-model/pp/pp_order_node_product.md) | `latest."pp_order_node_product_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPORDERNODEPRODUCT |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERNODEPRODUCT |
| `PP_ORDER_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_NODE_ID` | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | foreign-key | foreign key PPORDERNODE_PPORDERNODEPRODUCT |
| `PP_ORDER_NODE_PRODUCT_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_NODE_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_WORKFLOW_ID` | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | foreign-key | foreign key PPORDERWORKFLOW_PPORDERNODEPRO |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_NODE_PRODUCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_NODE_PRODUCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_NODE_PRODUCT_ID"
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
    "M_PRODUCT_ID",
    "PP_ORDER_ID",
    "PP_ORDER_NODE_ID",
    "PP_ORDER_NODE_PRODUCT_ID",
    "PP_ORDER_WORKFLOW_ID",
    "UPDATED",
    "UPDATEDBY",
    "YIELD",
    case "ISSUBCONTRACTING" when 'Y' then true when 'N' then false end as "ISSUBCONTRACTING",
    "SEQNO",
    "QTY",
    "PP_ORDER_NODE_PRODUCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
