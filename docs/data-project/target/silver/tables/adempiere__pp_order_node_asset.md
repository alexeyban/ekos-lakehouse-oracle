---
title: "ADEMPIERE__PP_ORDER_NODE_ASSET"
order: 969
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.2b549a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER_NODE_ASSET

The silver table `silver_ADEMPIERE.PP_ORDER_NODE_ASSET` holds the source table `ADEMPIERE.PP_ORDER_NODE_ASSET` cleaned and typed for use: 13 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_NODE_ASSET](../../../source/data-model/pp/pp_order_node_asset.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_NODE_ASSET` |
| Relation | `silver_ADEMPIERE.PP_ORDER_NODE_ASSET` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_NODE_ASSET.sql` |
| Materialized | table |
| Key | PP_ORDER_NODE_ASSET_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.AD_CLIENT_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.AD_ORG_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."ad_org_id"` |
| `A_ASSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.PP_ORDER_NODE_ASSET.A_ASSET_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."a_asset_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.CREATED](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.CREATEDBY](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.ISACTIVE](../../../source/data-model/pp/pp_order_node_asset.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PP_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_NODE_ASSET.PP_ORDER_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."pp_order_id"` |
| `PP_ORDER_NODE_ASSET_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.PP_ORDER_NODE_ASSET_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."pp_order_node_asset_id"` |
| `PP_ORDER_NODE_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | [ADEMPIERE.PP_ORDER_NODE_ASSET.PP_ORDER_NODE_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."pp_order_node_id"` |
| `PP_ORDER_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE_ASSET.PP_ORDER_WORKFLOW_ID](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."pp_order_workflow_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.UPDATED](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE_ASSET.UPDATEDBY](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."updatedby"` |
| `PP_ORDER_NODE_ASSET_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE_ASSET.PP_ORDER_NODE_ASSET_UU](../../../source/data-model/pp/pp_order_node_asset.md) | `latest."pp_order_node_asset_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_PPORDERNODEASSET |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERNODEASSET |
| `PP_ORDER_NODE_ASSET_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_NODE_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_NODE_ID` | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | foreign-key | foreign key PPORDERNODE_PPORDERNODEASSET |
| `PP_ORDER_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_WORKFLOW_ID` | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | foreign-key | foreign key PPORDERWORKFLOW_PPORDERNODEASS |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_NODE_ASSET') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_NODE_ASSET') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_NODE_ASSET_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_ASSET_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "PP_ORDER_ID",
    "PP_ORDER_NODE_ASSET_ID",
    "PP_ORDER_NODE_ID",
    "PP_ORDER_WORKFLOW_ID",
    "UPDATED",
    "UPDATEDBY",
    "PP_ORDER_NODE_ASSET_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
