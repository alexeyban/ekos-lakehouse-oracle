---
title: "ADEMPIERE__PP_WF_NODE_PRODUCT"
order: 980
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.53b472
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PP_WF_NODE_PRODUCT

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_WF_NODE_PRODUCT](../../../source/tables/adempiere.pp_wf_node_product.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_WF_NODE_PRODUCT` |
| Relation | `silver_ADEMPIERE.PP_WF_NODE_PRODUCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_WF_NODE_PRODUCT.sql` |
| Materialized | table |
| Key | PP_WF_NODE_PRODUCT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PP_WF_NODE_PRODUCT.ENTITYTYPE](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."entitytype"` |
| `CONFIGURATIONLEVEL` | `varchar` |  | accepted_values ['C', 'O', 'S'] | [ADEMPIERE.PP_WF_NODE_PRODUCT.CONFIGURATIONLEVEL](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."configurationlevel"` |
| `AD_WF_NODE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.PP_WF_NODE_PRODUCT.AD_WF_NODE_ID](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."ad_wf_node_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.CREATED](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.CREATEDBY](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.ISACTIVE](../../../source/tables/adempiere.pp_wf_node_product.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_WF_NODE_PRODUCT.M_PRODUCT_ID](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."m_product_id"` |
| `PP_WF_NODE_PRODUCT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.PP_WF_NODE_PRODUCT_ID](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."pp_wf_node_product_id"` |
| `QTY` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_WF_NODE_PRODUCT.QTY](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."qty"` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.PP_WF_NODE_PRODUCT.SEQNO](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.UPDATED](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."updated"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.AD_CLIENT_ID](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."ad_client_id"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.UPDATEDBY](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."updatedby"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_WF_NODE_PRODUCT.AD_ORG_ID](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."ad_org_id"` |
| `ISSUBCONTRACTING` | `boolean` |  |  | [ADEMPIERE.PP_WF_NODE_PRODUCT.ISSUBCONTRACTING](../../../source/tables/adempiere.pp_wf_node_product.md) | `CASE latest."issubcontracting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `YIELD` | `bigint` |  |  | [ADEMPIERE.PP_WF_NODE_PRODUCT.YIELD](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."yield"` |
| `PP_WF_NODE_PRODUCT_UU` | `varchar` |  |  | [ADEMPIERE.PP_WF_NODE_PRODUCT.PP_WF_NODE_PRODUCT_UU](../../../source/tables/adempiere.pp_wf_node_product.md) | `latest."pp_wf_node_product_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PPWFNODEPRODUCT | — |
| `CONFIGURATIONLEVEL` | accepted_values ['C', 'O', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_PPWFNODEPRODUCT | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPWFNODEPRODUCT | — |
| `PP_WF_NODE_PRODUCT_ID` | unique | primary-key | the source's primary key | — |
| `PP_WF_NODE_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_WF_NODE_PRODUCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_WF_NODE_PRODUCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_WF_NODE_PRODUCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ENTITYTYPE",
    "CONFIGURATIONLEVEL",
    "AD_WF_NODE_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_PRODUCT_ID",
    "PP_WF_NODE_PRODUCT_ID",
    "QTY",
    "SEQNO",
    "UPDATED",
    "AD_CLIENT_ID",
    "UPDATEDBY",
    "AD_ORG_ID",
    case "ISSUBCONTRACTING" when 'Y' then true when 'N' then false end as "ISSUBCONTRACTING",
    "YIELD",
    "PP_WF_NODE_PRODUCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
