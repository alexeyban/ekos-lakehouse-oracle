---
title: "ADEMPIERE__CM_CSTAGE"
order: 529
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8a0170
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_CSTAGE

The silver table `silver_ADEMPIERE.CM_CSTAGE` holds the source table `ADEMPIERE.CM_CSTAGE` cleaned and typed for use: 37 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CSTAGE](../../../source/data-model/cm/cm_cstage.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CSTAGE` |
| Relation | `silver_ADEMPIERE.CM_CSTAGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CSTAGE.sql` |
| Materialized | table |
| Key | CM_CSTAGE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_CSTAGE_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_CSTAGE.CM_CSTAGE_ID](../../../source/data-model/cm/cm_cstage.md) | `latest."cm_cstage_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE.AD_CLIENT_ID](../../../source/data-model/cm/cm_cstage.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE.AD_ORG_ID](../../../source/data-model/cm/cm_cstage.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_CSTAGE.ISACTIVE](../../../source/data-model/cm/cm_cstage.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CSTAGE.CREATED](../../../source/data-model/cm/cm_cstage.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE.CREATEDBY](../../../source/data-model/cm/cm_cstage.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CSTAGE.UPDATED](../../../source/data-model/cm/cm_cstage.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CSTAGE.UPDATEDBY](../../../source/data-model/cm/cm_cstage.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_CSTAGE.NAME](../../../source/data-model/cm/cm_cstage.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.DESCRIPTION](../../../source/data-model/cm/cm_cstage.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.HELP](../../../source/data-model/cm/cm_cstage.md) | `latest."help"` |
| `CM_WEBPROJECT_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | [ADEMPIERE.CM_CSTAGE.CM_WEBPROJECT_ID](../../../source/data-model/cm/cm_cstage.md) | `latest."cm_webproject_id"` |
| `CM_TEMPLATE_ID` | `bigint` | relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID" | [ADEMPIERE.CM_CSTAGE.CM_TEMPLATE_ID](../../../source/data-model/cm/cm_cstage.md) | `latest."cm_template_id"` |
| `TITLE` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.TITLE](../../../source/data-model/cm/cm_cstage.md) | `latest."title"` |
| `NOTICE` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.NOTICE](../../../source/data-model/cm/cm_cstage.md) | `latest."notice"` |
| `CONTAINERTYPE` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.CONTAINERTYPE](../../../source/data-model/cm/cm_cstage.md) | `latest."containertype"` |
| `CONTAINERLINKURL` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.CONTAINERLINKURL](../../../source/data-model/cm/cm_cstage.md) | `latest."containerlinkurl"` |
| `RELATIVEURL` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.RELATIVEURL](../../../source/data-model/cm/cm_cstage.md) | `latest."relativeurl"` |
| `PRIORITY` | `bigint` |  | [ADEMPIERE.CM_CSTAGE.PRIORITY](../../../source/data-model/cm/cm_cstage.md) | `latest."priority"` |
| `ISINDEXED` | `boolean` | not_null | [ADEMPIERE.CM_CSTAGE.ISINDEXED](../../../source/data-model/cm/cm_cstage.md) | `CASE latest."isindexed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSECURE` | `boolean` | not_null | [ADEMPIERE.CM_CSTAGE.ISSECURE](../../../source/data-model/cm/cm_cstage.md) | `CASE latest."issecure" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `META_ROBOTSTAG` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_ROBOTSTAG](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_robotstag"` |
| `META_AUTHOR` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_AUTHOR](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_author"` |
| `META_COPYRIGHT` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_COPYRIGHT](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_copyright"` |
| `META_CONTENT` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_CONTENT](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_content"` |
| `META_DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_DESCRIPTION](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_description"` |
| `META_KEYWORDS` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_KEYWORDS](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_keywords"` |
| `META_PUBLISHER` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_PUBLISHER](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_publisher"` |
| `STRUCTUREXML` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.STRUCTUREXML](../../../source/data-model/cm/cm_cstage.md) | `latest."structurexml"` |
| `CONTAINERXML` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.CONTAINERXML](../../../source/data-model/cm/cm_cstage.md) | `latest."containerxml"` |
| `CM_CSTAGELINK_ID` | `bigint` | relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID" | [ADEMPIERE.CM_CSTAGE.CM_CSTAGELINK_ID](../../../source/data-model/cm/cm_cstage.md) | `latest."cm_cstagelink_id"` |
| `ISMODIFIED` | `varchar` | not_null | [ADEMPIERE.CM_CSTAGE.ISMODIFIED](../../../source/data-model/cm/cm_cstage.md) | `latest."ismodified"` |
| `PROCESSING` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.PROCESSING](../../../source/data-model/cm/cm_cstage.md) | `latest."processing"` |
| `ISSUMMARY` | `varchar` | not_null | [ADEMPIERE.CM_CSTAGE.ISSUMMARY](../../../source/data-model/cm/cm_cstage.md) | `latest."issummary"` |
| `META_LANGUAGE` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.META_LANGUAGE](../../../source/data-model/cm/cm_cstage.md) | `latest."meta_language"` |
| `ISVALID` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.ISVALID](../../../source/data-model/cm/cm_cstage.md) | `latest."isvalid"` |
| `CM_CSTAGE_UU` | `varchar` |  | [ADEMPIERE.CM_CSTAGE.CM_CSTAGE_UU](../../../source/data-model/cm/cm_cstage.md) | `latest."cm_cstage_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_CSTAGE_ID` | unique | primary-key | the source's primary key |
| `CM_CSTAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | foreign-key | foreign key CMWEBPROJECT_CMCSTAGE |
| `CM_TEMPLATE_ID` | relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID" | foreign-key | foreign key CMTEMPLATE_CMCSTAGE |
| `ISINDEXED` | not_null | not-null | the source column is NOT NULL |
| `ISSECURE` | not_null | not-null | the source column is NOT NULL |
| `CM_CSTAGELINK_ID` | relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID" | foreign-key | foreign key CMCSTAGE_CMCSTAGELINK |
| `ISMODIFIED` | not_null | not-null | the source column is NOT NULL |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CSTAGE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CSTAGE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CSTAGE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CSTAGE_ID",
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
    "CM_WEBPROJECT_ID",
    "CM_TEMPLATE_ID",
    "TITLE",
    "NOTICE",
    "CONTAINERTYPE",
    "CONTAINERLINKURL",
    "RELATIVEURL",
    "PRIORITY",
    case "ISINDEXED" when 'Y' then true when 'N' then false end as "ISINDEXED",
    case "ISSECURE" when 'Y' then true when 'N' then false end as "ISSECURE",
    "META_ROBOTSTAG",
    "META_AUTHOR",
    "META_COPYRIGHT",
    "META_CONTENT",
    "META_DESCRIPTION",
    "META_KEYWORDS",
    "META_PUBLISHER",
    "STRUCTUREXML",
    "CONTAINERXML",
    "CM_CSTAGELINK_ID",
    "ISMODIFIED",
    "PROCESSING",
    "ISSUMMARY",
    "META_LANGUAGE",
    "ISVALID",
    "CM_CSTAGE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
