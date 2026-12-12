---
title: "ADEMPIERE__CM_AD"
order: 515
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1df63f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_AD

The silver table `silver_ADEMPIERE.CM_AD` holds the source table `ADEMPIERE.CM_AD` cleaned and typed for use: 26 column(s) checked by 23 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_AD](../../../source/data-model/cm/cm_ad.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_AD` |
| Relation | `silver_ADEMPIERE.CM_AD` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_AD.sql` |
| Materialized | table |
| Key | CM_AD_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_AD_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_AD.CM_AD_ID](../../../source/data-model/cm/cm_ad.md) | `latest."cm_ad_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_AD.AD_CLIENT_ID](../../../source/data-model/cm/cm_ad.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_AD.AD_ORG_ID](../../../source/data-model/cm/cm_ad.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_AD.ISACTIVE](../../../source/data-model/cm/cm_ad.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_AD.CREATED](../../../source/data-model/cm/cm_ad.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_AD.CREATEDBY](../../../source/data-model/cm/cm_ad.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_AD.UPDATED](../../../source/data-model/cm/cm_ad.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_AD.UPDATEDBY](../../../source/data-model/cm/cm_ad.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_AD.NAME](../../../source/data-model/cm/cm_ad.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_AD.DESCRIPTION](../../../source/data-model/cm/cm_ad.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.CM_AD.HELP](../../../source/data-model/cm/cm_ad.md) | `latest."help"` |
| `CM_AD_CAT_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_AD_CAT."CM_AD_CAT_ID" | [ADEMPIERE.CM_AD.CM_AD_CAT_ID](../../../source/data-model/cm/cm_ad.md) | `latest."cm_ad_cat_id"` |
| `CM_MEDIA_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_MEDIA."CM_MEDIA_ID" | [ADEMPIERE.CM_AD.CM_MEDIA_ID](../../../source/data-model/cm/cm_ad.md) | `latest."cm_media_id"` |
| `TARGETURL` | `varchar` |  | [ADEMPIERE.CM_AD.TARGETURL](../../../source/data-model/cm/cm_ad.md) | `latest."targeturl"` |
| `TARGET_FRAME` | `varchar` | not_null | [ADEMPIERE.CM_AD.TARGET_FRAME](../../../source/data-model/cm/cm_ad.md) | `latest."target_frame"` |
| `ACTUALCLICK` | `bigint` | not_null | [ADEMPIERE.CM_AD.ACTUALCLICK](../../../source/data-model/cm/cm_ad.md) | `latest."actualclick"` |
| `MAXCLICK` | `bigint` | not_null | [ADEMPIERE.CM_AD.MAXCLICK](../../../source/data-model/cm/cm_ad.md) | `latest."maxclick"` |
| `ACTUALIMPRESSION` | `bigint` | not_null | [ADEMPIERE.CM_AD.ACTUALIMPRESSION](../../../source/data-model/cm/cm_ad.md) | `latest."actualimpression"` |
| `MAXIMPRESSION` | `bigint` | not_null | [ADEMPIERE.CM_AD.MAXIMPRESSION](../../../source/data-model/cm/cm_ad.md) | `latest."maximpression"` |
| `STARTIMPRESSION` | `bigint` | not_null | [ADEMPIERE.CM_AD.STARTIMPRESSION](../../../source/data-model/cm/cm_ad.md) | `latest."startimpression"` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.CM_AD.STARTDATE](../../../source/data-model/cm/cm_ad.md) | `latest."startdate"` |
| `ENDDATE` | `timestamp(6)` |  | [ADEMPIERE.CM_AD.ENDDATE](../../../source/data-model/cm/cm_ad.md) | `latest."enddate"` |
| `CONTENTHTML` | `varchar` |  | [ADEMPIERE.CM_AD.CONTENTHTML](../../../source/data-model/cm/cm_ad.md) | `latest."contenthtml"` |
| `ISADFLAG` | `boolean` | not_null | [ADEMPIERE.CM_AD.ISADFLAG](../../../source/data-model/cm/cm_ad.md) | `CASE latest."isadflag" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISLOGGED` | `boolean` | not_null | [ADEMPIERE.CM_AD.ISLOGGED](../../../source/data-model/cm/cm_ad.md) | `CASE latest."islogged" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CM_AD_UU` | `varchar` |  | [ADEMPIERE.CM_AD.CM_AD_UU](../../../source/data-model/cm/cm_ad.md) | `latest."cm_ad_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_AD_ID` | unique | primary-key | the source's primary key |
| `CM_AD_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CM_AD_CAT_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_AD_CAT_ID` | relationships → ADEMPIERE__CM_AD_CAT."CM_AD_CAT_ID" | foreign-key | foreign key CMADCAT_CMAD |
| `CM_MEDIA_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_MEDIA_ID` | relationships → ADEMPIERE__CM_MEDIA."CM_MEDIA_ID" | foreign-key | foreign key CMMEDIA_CMAD |
| `TARGET_FRAME` | not_null | not-null | the source column is NOT NULL |
| `ACTUALCLICK` | not_null | not-null | the source column is NOT NULL |
| `MAXCLICK` | not_null | not-null | the source column is NOT NULL |
| `ACTUALIMPRESSION` | not_null | not-null | the source column is NOT NULL |
| `MAXIMPRESSION` | not_null | not-null | the source column is NOT NULL |
| `STARTIMPRESSION` | not_null | not-null | the source column is NOT NULL |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `ISADFLAG` | not_null | not-null | the source column is NOT NULL |
| `ISLOGGED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_AD') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_AD') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_AD_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_AD_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "CM_AD_CAT_ID",
    "CM_MEDIA_ID",
    "TARGETURL",
    "TARGET_FRAME",
    "ACTUALCLICK",
    "MAXCLICK",
    "ACTUALIMPRESSION",
    "MAXIMPRESSION",
    "STARTIMPRESSION",
    "STARTDATE",
    "ENDDATE",
    "CONTENTHTML",
    case "ISADFLAG" when 'Y' then true when 'N' then false end as "ISADFLAG",
    case "ISLOGGED" when 'Y' then true when 'N' then false end as "ISLOGGED",
    "CM_AD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
