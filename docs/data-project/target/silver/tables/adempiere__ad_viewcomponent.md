---
title: "ADEMPIERE__AD_VIEWCOMPONENT"
order: 416
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e87ad1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_VIEWCOMPONENT

The silver table `silver_ADEMPIERE.AD_VIEWCOMPONENT` holds the source table `ADEMPIERE.AD_VIEWCOMPONENT` cleaned and typed for use: 21 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_VIEWCOMPONENT](../../../source/data-model/ad/ad_viewcomponent.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_VIEWCOMPONENT` |
| Relation | `silver_ADEMPIERE.AD_VIEWCOMPONENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_VIEWCOMPONENT.sql` |
| Materialized | table |
| Key | AD_VIEWCOMPONENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.AD_CLIENT_ID](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.AD_ORG_ID](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_VIEWCOMPONENT.AD_TABLE_ID](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."ad_table_id"` |
| `AD_VIEWCOMPONENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_VIEWCOMPONENT.AD_VIEWCOMPONENT_ID](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."ad_viewcomponent_id"` |
| `AD_VIEWCOMPONENT_UU` | `varchar` |  | [ADEMPIERE.AD_VIEWCOMPONENT.AD_VIEWCOMPONENT_UU](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."ad_viewcomponent_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.CREATED](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.CREATEDBY](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_VIEWCOMPONENT.DESCRIPTION](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_VIEWCOMPONENT.ENTITYTYPE](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."entitytype"` |
| `FROMCLAUSE` | `varchar` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.FROMCLAUSE](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."fromclause"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_VIEWCOMPONENT.HELP](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.ISACTIVE](../../../source/data-model/ad/ad_viewcomponent.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.NAME](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."name"` |
| `OTHERCLAUSE` | `varchar` |  | [ADEMPIERE.AD_VIEWCOMPONENT.OTHERCLAUSE](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."otherclause"` |
| `REFERENCED_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_VIEWCOMPONENT.REFERENCED_TABLE_ID](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."referenced_table_id"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_VIEWCOMPONENT.SEQNO](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.UPDATED](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.UPDATEDBY](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."updatedby"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_VIEWCOMPONENT.WHERECLAUSE](../../../source/data-model/ad/ad_viewcomponent.md) | `latest."whereclause"` |
| `ISUNIONALL` | `boolean` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.ISUNIONALL](../../../source/data-model/ad/ad_viewcomponent.md) | `CASE latest."isunionall" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISTINCT` | `boolean` | not_null | [ADEMPIERE.AD_VIEWCOMPONENT.ISDISTINCT](../../../source/data-model/ad/ad_viewcomponent.md) | `CASE latest."isdistinct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADVIEWCOMPONENT |
| `AD_VIEWCOMPONENT_ID` | unique | primary-key | the source's primary key |
| `AD_VIEWCOMPONENT_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADVIEWCOMPONENT |
| `FROMCLAUSE` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `REFERENCED_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key REFERENCEDTABLE_ADVIEWCOMPONEN |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISUNIONALL` | not_null | not-null | the source column is NOT NULL |
| `ISDISTINCT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_VIEWCOMPONENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_VIEWCOMPONENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_VIEWCOMPONENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "AD_VIEWCOMPONENT_ID",
    "AD_VIEWCOMPONENT_UU",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "ENTITYTYPE",
    "FROMCLAUSE",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "OTHERCLAUSE",
    "REFERENCED_TABLE_ID",
    "SEQNO",
    "UPDATED",
    "UPDATEDBY",
    "WHERECLAUSE",
    case "ISUNIONALL" when 'Y' then true when 'N' then false end as "ISUNIONALL",
    case "ISDISTINCT" when 'Y' then true when 'N' then false end as "ISDISTINCT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
