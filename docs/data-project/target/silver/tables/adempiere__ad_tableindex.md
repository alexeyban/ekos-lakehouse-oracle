---
title: "ADEMPIERE__AD_TABLEINDEX"
order: 365
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1195c8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TABLEINDEX

The silver table `silver_ADEMPIERE.AD_TABLEINDEX` holds the source table `ADEMPIERE.AD_TABLEINDEX` cleaned and typed for use: 20 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TABLEINDEX](../../../source/data-model/ad/ad_tableindex.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TABLEINDEX` |
| Relation | `silver_ADEMPIERE.AD_TABLEINDEX` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TABLEINDEX.sql` |
| Materialized | table |
| Key | AD_TABLEINDEX_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_TABLEINDEX.AD_CLIENT_ID](../../../source/data-model/ad/ad_tableindex.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_TABLEINDEX.AD_ORG_ID](../../../source/data-model/ad/ad_tableindex.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_TABLEINDEX.AD_TABLE_ID](../../../source/data-model/ad/ad_tableindex.md) | `latest."ad_table_id"` |
| `AD_TABLEINDEX_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TABLEINDEX.AD_TABLEINDEX_ID](../../../source/data-model/ad/ad_tableindex.md) | `latest."ad_tableindex_id"` |
| `AD_TABLEINDEX_UU` | `varchar` |  | [ADEMPIERE.AD_TABLEINDEX.AD_TABLEINDEX_UU](../../../source/data-model/ad/ad_tableindex.md) | `latest."ad_tableindex_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TABLEINDEX.CREATED](../../../source/data-model/ad/ad_tableindex.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TABLEINDEX.CREATEDBY](../../../source/data-model/ad/ad_tableindex.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_TABLEINDEX.DESCRIPTION](../../../source/data-model/ad/ad_tableindex.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_TABLEINDEX.ENTITYTYPE](../../../source/data-model/ad/ad_tableindex.md) | `latest."entitytype"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_TABLEINDEX.HELP](../../../source/data-model/ad/ad_tableindex.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TABLEINDEX.ISACTIVE](../../../source/data-model/ad/ad_tableindex.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCREATECONSTRAINT` | `boolean` | not_null | [ADEMPIERE.AD_TABLEINDEX.ISCREATECONSTRAINT](../../../source/data-model/ad/ad_tableindex.md) | `CASE latest."iscreateconstraint" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUNIQUE` | `boolean` | not_null | [ADEMPIERE.AD_TABLEINDEX.ISUNIQUE](../../../source/data-model/ad/ad_tableindex.md) | `CASE latest."isunique" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_TABLEINDEX.NAME](../../../source/data-model/ad/ad_tableindex.md) | `latest."name"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_TABLEINDEX.PROCESSING](../../../source/data-model/ad/ad_tableindex.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TABLEINDEX.UPDATED](../../../source/data-model/ad/ad_tableindex.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TABLEINDEX.UPDATEDBY](../../../source/data-model/ad/ad_tableindex.md) | `latest."updatedby"` |
| `AD_MESSAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_TABLEINDEX.AD_MESSAGE_ID](../../../source/data-model/ad/ad_tableindex.md) | `latest."ad_message_id"` |
| `TABLEINDEXDROP` | `varchar` |  | [ADEMPIERE.AD_TABLEINDEX.TABLEINDEXDROP](../../../source/data-model/ad/ad_tableindex.md) | `latest."tableindexdrop"` |
| `ISKEY` | `boolean` | not_null | [ADEMPIERE.AD_TABLEINDEX.ISKEY](../../../source/data-model/ad/ad_tableindex.md) | `CASE latest."iskey" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADTABLEINDEX |
| `AD_TABLEINDEX_ID` | unique | primary-key | the source's primary key |
| `AD_TABLEINDEX_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADTABLEINDEX |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCREATECONSTRAINT` | not_null | not-null | the source column is NOT NULL |
| `ISUNIQUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_MESSAGE_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key ADMESSAGE_ADTABLEINDEX |
| `ISKEY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TABLEINDEX') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TABLEINDEX') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TABLEINDEX_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "AD_TABLEINDEX_ID",
    "AD_TABLEINDEX_UU",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "ENTITYTYPE",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCREATECONSTRAINT" when 'Y' then true when 'N' then false end as "ISCREATECONSTRAINT",
    case "ISUNIQUE" when 'Y' then true when 'N' then false end as "ISUNIQUE",
    "NAME",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "UPDATED",
    "UPDATEDBY",
    "AD_MESSAGE_ID",
    "TABLEINDEXDROP",
    case "ISKEY" when 'Y' then true when 'N' then false end as "ISKEY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
