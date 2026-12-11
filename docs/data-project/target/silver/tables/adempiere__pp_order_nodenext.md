---
title: "ADEMPIERE__PP_ORDER_NODENEXT"
order: 968
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.4960c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PP_ORDER_NODENEXT

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_NODENEXT](../../../source/tables/adempiere.pp_order_nodenext.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_NODENEXT` |
| Relation | `silver_ADEMPIERE.PP_ORDER_NODENEXT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_NODENEXT.sql` |
| Materialized | table |
| Key | PP_ORDER_NODENEXT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.AD_CLIENT_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.AD_ORG_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."ad_org_id"` |
| `AD_WF_NEXT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.PP_ORDER_NODENEXT.AD_WF_NEXT_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."ad_wf_next_id"` |
| `AD_WF_NODE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.PP_ORDER_NODENEXT.AD_WF_NODE_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."ad_wf_node_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.CREATED](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODENEXT.CREATEDBY](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODENEXT.DESCRIPTION](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PP_ORDER_NODENEXT.ENTITYTYPE](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."entitytype"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.ISACTIVE](../../../source/tables/adempiere.pp_order_nodenext.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSTDUSERWORKFLOW` | `boolean` |  |  | [ADEMPIERE.PP_ORDER_NODENEXT.ISSTDUSERWORKFLOW](../../../source/tables/adempiere.pp_order_nodenext.md) | `CASE latest."isstduserworkflow" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PP_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_NODENEXT.PP_ORDER_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."pp_order_id"` |
| `PP_ORDER_NEXT_ID` | `bigint` |  | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | [ADEMPIERE.PP_ORDER_NODENEXT.PP_ORDER_NEXT_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."pp_order_next_id"` |
| `PP_ORDER_NODENEXT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PP_ORDER_NODENEXT.PP_ORDER_NODENEXT_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."pp_order_nodenext_id"` |
| `PP_ORDER_NODE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | [ADEMPIERE.PP_ORDER_NODENEXT.PP_ORDER_NODE_ID](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."pp_order_node_id"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.SEQNO](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."seqno"` |
| `TRANSITIONCODE` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODENEXT.TRANSITIONCODE](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."transitioncode"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.UPDATED](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODENEXT.UPDATEDBY](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."updatedby"` |
| `PP_ORDER_NODENEXT_UU` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODENEXT.PP_ORDER_NODENEXT_UU](../../../source/tables/adempiere.pp_order_nodenext.md) | `latest."pp_order_nodenext_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NEXT_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNEXT_PPORDERNODENEXT | — |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_PPORDERNODENEXT | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PPORDERNODENEXT | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERNODENEXT | — |
| `PP_ORDER_NEXT_ID` | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | foreign-key | foreign key PPORDERNEXT_PPORDERNODENEXT | — |
| `PP_ORDER_NODENEXT_ID` | unique | primary-key | the source's primary key | — |
| `PP_ORDER_NODENEXT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_NODE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_NODE_ID` | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | foreign-key | foreign key PPORDERNODE_PPORDERNODENEXT | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_NODENEXT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_NODENEXT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_NODENEXT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_WF_NEXT_ID",
    "AD_WF_NODE_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "ENTITYTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISSTDUSERWORKFLOW" when 'Y' then true when 'N' then false end as "ISSTDUSERWORKFLOW",
    "PP_ORDER_ID",
    "PP_ORDER_NEXT_ID",
    "PP_ORDER_NODENEXT_ID",
    "PP_ORDER_NODE_ID",
    "SEQNO",
    "TRANSITIONCODE",
    "UPDATED",
    "UPDATEDBY",
    "PP_ORDER_NODENEXT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
