---
title: "ADEMPIERE__AD_WF_NEXTCONDITION"
order: 422
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.38c39f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_WF_NEXTCONDITION

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_NEXTCONDITION](../../../source/tables/adempiere.ad_wf_nextcondition.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_NEXTCONDITION` |
| Relation | `silver_ADEMPIERE.AD_WF_NEXTCONDITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_NEXTCONDITION.sql` |
| Materialized | table |
| Key | AD_WF_NEXTCONDITION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_WF_NEXTCONDITION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_WF_NEXTCONDITION_ID](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."ad_wf_nextcondition_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_CLIENT_ID](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_ORG_ID](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.ISACTIVE](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.CREATED](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.CREATEDBY](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.UPDATED](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.UPDATEDBY](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."updatedby"` |
| `AD_WF_NODENEXT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID" | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_WF_NODENEXT_ID](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."ad_wf_nodenext_id"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.SEQNO](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."seqno"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WF_NEXTCONDITION.ENTITYTYPE](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."entitytype"` |
| `ANDOR` | `varchar` |  | not_null, accepted_values ['A', 'O'] | [ADEMPIERE.AD_WF_NEXTCONDITION.ANDOR](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."andor"` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_COLUMN_ID](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."ad_column_id"` |
| `OPERATION` | `varchar` |  | not_null, accepted_values ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~'] | [ADEMPIERE.AD_WF_NEXTCONDITION.OPERATION](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."operation"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.VALUE](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."value"` |
| `VALUE2` | `varchar` |  |  | [ADEMPIERE.AD_WF_NEXTCONDITION.VALUE2](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."value2"` |
| `AD_WF_NEXTCONDITION_UU` | `varchar` |  |  | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_WF_NEXTCONDITION_UU](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."ad_wf_nextcondition_uu"` |
| `SQLSTATEMENT` | `varchar` |  |  | [ADEMPIERE.AD_WF_NEXTCONDITION.SQLSTATEMENT](../../../source/tables/adempiere.ad_wf_nextcondition.md) | `bronze."sqlstatement"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_WF_NEXTCONDITION_ID` | unique | primary-key | the source's primary key | — |
| `AD_WF_NEXTCONDITION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODENEXT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODENEXT_ID` | relationships → ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID" | foreign-key | foreign key ADWFNODENEXT_ADWFNEXTCOND | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWFNEXTCONDITION | — |
| `ANDOR` | not_null | not-null | the source column is NOT NULL | — |
| `ANDOR` | accepted_values ['A', 'O'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADWFNEXTCONDITION | — |
| `OPERATION` | not_null | not-null | the source column is NOT NULL | — |
| `OPERATION` | accepted_values ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WF_NEXTCONDITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WF_NEXTCONDITION') }}
)

select
    "AD_WF_NEXTCONDITION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_WF_NODENEXT_ID",
    "SEQNO",
    "ENTITYTYPE",
    "ANDOR",
    "AD_COLUMN_ID",
    "OPERATION",
    "VALUE",
    "VALUE2",
    "AD_WF_NEXTCONDITION_UU",
    "SQLSTATEMENT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
