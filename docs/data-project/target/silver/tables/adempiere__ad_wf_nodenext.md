---
title: "ADEMPIERE__AD_WF_NODENEXT"
order: 424
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.482248
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_WF_NODENEXT

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_NODENEXT](../../../source/tables/adempiere.ad_wf_nodenext.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_NODENEXT` |
| Relation | `silver_ADEMPIERE.AD_WF_NODENEXT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_NODENEXT.sql` |
| Materialized | table |
| Key | AD_WF_NODENEXT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_WF_NODENEXT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_WF_NODENEXT.AD_WF_NODENEXT_ID](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."ad_wf_nodenext_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_WF_NODENEXT.AD_CLIENT_ID](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_WF_NODENEXT.AD_ORG_ID](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.ISACTIVE](../../../source/tables/adempiere.ad_wf_nodenext.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.CREATED](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.CREATEDBY](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.UPDATED](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.UPDATEDBY](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."updatedby"` |
| `AD_WF_NODE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.AD_WF_NODENEXT.AD_WF_NODE_ID](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."ad_wf_node_id"` |
| `AD_WF_NEXT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.AD_WF_NODENEXT.AD_WF_NEXT_ID](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."ad_wf_next_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_WF_NODENEXT.DESCRIPTION](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."description"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.SEQNO](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."seqno"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WF_NODENEXT.ENTITYTYPE](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."entitytype"` |
| `TRANSITIONCODE` | `varchar` |  |  | [ADEMPIERE.AD_WF_NODENEXT.TRANSITIONCODE](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."transitioncode"` |
| `ISSTDUSERWORKFLOW` | `boolean` |  | not_null | [ADEMPIERE.AD_WF_NODENEXT.ISSTDUSERWORKFLOW](../../../source/tables/adempiere.ad_wf_nodenext.md) | `CASE bronze."isstduserworkflow" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_WF_NODENEXT_UU` | `varchar` |  |  | [ADEMPIERE.AD_WF_NODENEXT.AD_WF_NODENEXT_UU](../../../source/tables/adempiere.ad_wf_nodenext.md) | `bronze."ad_wf_nodenext_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_WF_NODENEXT_ID` | unique | primary-key | the source's primary key | — |
| `AD_WF_NODENEXT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key WF_NODENEXTCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key WF_NODENEXTORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_ADWFNODENEXT | — |
| `AD_WF_NEXT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NEXT_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODENEXT_ADWFNODENEXT | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWFNODENEXT | — |
| `ISSTDUSERWORKFLOW` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WF_NODENEXT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WF_NODENEXT') }}
)

select
    "AD_WF_NODENEXT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_WF_NODE_ID",
    "AD_WF_NEXT_ID",
    "DESCRIPTION",
    "SEQNO",
    "ENTITYTYPE",
    "TRANSITIONCODE",
    case "ISSTDUSERWORKFLOW" when 'Y' then true when 'N' then false end as "ISSTDUSERWORKFLOW",
    "AD_WF_NODENEXT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
