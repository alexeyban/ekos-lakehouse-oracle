---
title: "ADEMPIERE__AD_TREE_FAVORITE_NODE"
order: 394
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0dacb0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TREE_FAVORITE_NODE

The silver table `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE` holds the source table `ADEMPIERE.AD_TREE_FAVORITE_NODE` cleaned and typed for use: 18 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TREE_FAVORITE_NODE` |
| Relation | `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TREE_FAVORITE_NODE.sql` |
| Materialized | table |
| Key | AD_TREE_FAVORITE_NODE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_CLIENT_ID](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."ad_client_id"` |
| `AD_MENU_ID` | `bigint` | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID" | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_MENU_ID](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."ad_menu_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_ORG_ID](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."ad_org_id"` |
| `AD_TREE_FAVORITE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TREE_FAVORITE."AD_TREE_FAVORITE_ID" | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_ID](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."ad_tree_favorite_id"` |
| `AD_TREE_FAVORITE_NODE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_NODE_ID](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."ad_tree_favorite_node_id"` |
| `AD_TREE_FAVORITE_NODE_UU` | `varchar` |  | [ADEMPIERE.AD_TREE_FAVORITE_NODE.AD_TREE_FAVORITE_NODE_UU](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."ad_tree_favorite_node_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.CREATED](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.CREATEDBY](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.ISACTIVE](../../../source/data-model/ad/ad_tree_favorite_node.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCOLLAPSIBLE` | `boolean` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.ISCOLLAPSIBLE](../../../source/data-model/ad/ad_tree_favorite_node.md) | `CASE bronze."iscollapsible" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUMMARY` | `boolean` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.ISSUMMARY](../../../source/data-model/ad/ad_tree_favorite_node.md) | `CASE bronze."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_TREE_FAVORITE_NODE.NAME](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."name"` |
| `PARENT_ID` | `bigint` | relationships → ADEMPIERE__AD_TREE_FAVORITE_NODE."AD_TREE_FAVORITE_NODE_ID" | [ADEMPIERE.AD_TREE_FAVORITE_NODE.PARENT_ID](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."parent_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.SEQNO](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."seqno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.UPDATED](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.UPDATEDBY](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."updatedby"` |
| `ISFAVOURITE` | `boolean` | not_null | [ADEMPIERE.AD_TREE_FAVORITE_NODE.ISFAVOURITE](../../../source/data-model/ad/ad_tree_favorite_node.md) | `CASE bronze."isfavourite" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LOGINOPENSEQNO` | `bigint` |  | [ADEMPIERE.AD_TREE_FAVORITE_NODE.LOGINOPENSEQNO](../../../source/data-model/ad/ad_tree_favorite_node.md) | `bronze."loginopenseqno"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_MENU_ID` | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID" | foreign-key | foreign key ADMENU_ADTREEFAVORITENODE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TREE_FAVORITE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TREE_FAVORITE_ID` | relationships → ADEMPIERE__AD_TREE_FAVORITE."AD_TREE_FAVORITE_ID" | foreign-key | foreign key ADTREEFAVORITE_ADTREEFAVORITEN |
| `AD_TREE_FAVORITE_NODE_ID` | unique | primary-key | the source's primary key |
| `AD_TREE_FAVORITE_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCOLLAPSIBLE` | not_null | not-null | the source column is NOT NULL |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `PARENT_ID` | relationships → ADEMPIERE__AD_TREE_FAVORITE_NODE."AD_TREE_FAVORITE_NODE_ID" | foreign-key | foreign key PARENT_ADTREEFAVORITENODE |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISFAVOURITE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TREE_FAVORITE_NODE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TREE_FAVORITE_NODE') }}
)

select
    "AD_CLIENT_ID",
    "AD_MENU_ID",
    "AD_ORG_ID",
    "AD_TREE_FAVORITE_ID",
    "AD_TREE_FAVORITE_NODE_ID",
    "AD_TREE_FAVORITE_NODE_UU",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCOLLAPSIBLE" when 'Y' then true when 'N' then false end as "ISCOLLAPSIBLE",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    "NAME",
    "PARENT_ID",
    "SEQNO",
    "UPDATED",
    "UPDATEDBY",
    case "ISFAVOURITE" when 'Y' then true when 'N' then false end as "ISFAVOURITE",
    "LOGINOPENSEQNO",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
