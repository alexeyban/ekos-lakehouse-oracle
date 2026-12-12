---
title: "ADEMPIERE__AD_WF_NEXTCONDITION"
order: 422
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d463b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WF_NEXTCONDITION

The silver table `silver_ADEMPIERE.AD_WF_NEXTCONDITION` holds the source table `ADEMPIERE.AD_WF_NEXTCONDITION` cleaned and typed for use: 18 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_NEXTCONDITION](../../../source/data-model/ad/ad_wf_nextcondition.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_NEXTCONDITION` |
| Relation | `silver_ADEMPIERE.AD_WF_NEXTCONDITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_NEXTCONDITION.sql` |
| Materialized | table |
| Key | AD_WF_NEXTCONDITION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WF_NEXTCONDITION_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_WF_NEXTCONDITION_ID](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."ad_wf_nextcondition_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_CLIENT_ID](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_ORG_ID](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.ISACTIVE](../../../source/data-model/ad/ad_wf_nextcondition.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.CREATED](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.CREATEDBY](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.UPDATED](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.UPDATEDBY](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."updatedby"` |
| `AD_WF_NODENEXT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID" | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_WF_NODENEXT_ID](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."ad_wf_nodenext_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.SEQNO](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."seqno"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WF_NEXTCONDITION.ENTITYTYPE](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."entitytype"` |
| `ANDOR` | `varchar` | not_null, accepted values `A` And, `O` Or | [ADEMPIERE.AD_WF_NEXTCONDITION.ANDOR](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."andor"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_COLUMN_ID](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."ad_column_id"` |
| `OPERATION` | `varchar` | not_null, accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` \|&lt;x&gt;\|, `SQ` sql, `~~` ~ | [ADEMPIERE.AD_WF_NEXTCONDITION.OPERATION](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."operation"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.AD_WF_NEXTCONDITION.VALUE](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."value"` |
| `VALUE2` | `varchar` |  | [ADEMPIERE.AD_WF_NEXTCONDITION.VALUE2](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."value2"` |
| `AD_WF_NEXTCONDITION_UU` | `varchar` |  | [ADEMPIERE.AD_WF_NEXTCONDITION.AD_WF_NEXTCONDITION_UU](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."ad_wf_nextcondition_uu"` |
| `SQLSTATEMENT` | `varchar` |  | [ADEMPIERE.AD_WF_NEXTCONDITION.SQLSTATEMENT](../../../source/data-model/ad/ad_wf_nextcondition.md) | `bronze."sqlstatement"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WF_NEXTCONDITION_ID` | unique | primary-key | the source's primary key |
| `AD_WF_NEXTCONDITION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_NODENEXT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_NODENEXT_ID` | relationships → ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID" | foreign-key | foreign key ADWFNODENEXT_ADWFNEXTCOND |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWFNEXTCONDITION |
| `ANDOR` | not_null | not-null | the source column is NOT NULL |
| `ANDOR` | accepted values `A` And, `O` Or | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADWFNEXTCONDITION |
| `OPERATION` | not_null | not-null | the source column is NOT NULL |
| `OPERATION` | accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` \|&lt;x&gt;\|, `SQ` sql, `~~` ~ | code-list | the application model's list (code-declared; the dictionary can add values) |
| `VALUE` | not_null | not-null | the source column is NOT NULL |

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
