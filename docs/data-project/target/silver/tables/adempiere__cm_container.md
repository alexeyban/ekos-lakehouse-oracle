---
title: "ADEMPIERE__CM_CONTAINER"
order: 523
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f1d923
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__CM_CONTAINER

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CONTAINER](../../../source/tables/adempiere.cm_container.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CONTAINER` |
| Relation | `silver_ADEMPIERE.CM_CONTAINER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CONTAINER.sql` |
| Materialized | table |
| Key | CM_CONTAINER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `CM_CONTAINER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../../source/tables/adempiere.cm_container.md) | `latest."cm_container_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINER.AD_CLIENT_ID](../../../source/tables/adempiere.cm_container.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINER.AD_ORG_ID](../../../source/tables/adempiere.cm_container.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.CM_CONTAINER.ISACTIVE](../../../source/tables/adempiere.cm_container.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_CONTAINER.CREATED](../../../source/tables/adempiere.cm_container.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINER.CREATEDBY](../../../source/tables/adempiere.cm_container.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_CONTAINER.UPDATED](../../../source/tables/adempiere.cm_container.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINER.UPDATEDBY](../../../source/tables/adempiere.cm_container.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.CM_CONTAINER.NAME](../../../source/tables/adempiere.cm_container.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.DESCRIPTION](../../../source/tables/adempiere.cm_container.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.HELP](../../../source/tables/adempiere.cm_container.md) | `latest."help"` |
| `CM_WEBPROJECT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | [ADEMPIERE.CM_CONTAINER.CM_WEBPROJECT_ID](../../../source/tables/adempiere.cm_container.md) | `latest."cm_webproject_id"` |
| `CM_TEMPLATE_ID` | `bigint` |  | relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID" | [ADEMPIERE.CM_CONTAINER.CM_TEMPLATE_ID](../../../source/tables/adempiere.cm_container.md) | `latest."cm_template_id"` |
| `TITLE` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.TITLE](../../../source/tables/adempiere.cm_container.md) | `latest."title"` |
| `NOTICE` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.NOTICE](../../../source/tables/adempiere.cm_container.md) | `latest."notice"` |
| `CONTAINERTYPE` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.CONTAINERTYPE](../../../source/tables/adempiere.cm_container.md) | `latest."containertype"` |
| `CONTAINERLINKURL` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.CONTAINERLINKURL](../../../source/tables/adempiere.cm_container.md) | `latest."containerlinkurl"` |
| `RELATIVEURL` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.RELATIVEURL](../../../source/tables/adempiere.cm_container.md) | `latest."relativeurl"` |
| `PRIORITY` | `bigint` |  |  | [ADEMPIERE.CM_CONTAINER.PRIORITY](../../../source/tables/adempiere.cm_container.md) | `latest."priority"` |
| `ISINDEXED` | `boolean` |  | not_null | [ADEMPIERE.CM_CONTAINER.ISINDEXED](../../../source/tables/adempiere.cm_container.md) | `CASE latest."isindexed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSECURE` | `boolean` |  | not_null | [ADEMPIERE.CM_CONTAINER.ISSECURE](../../../source/tables/adempiere.cm_container.md) | `CASE latest."issecure" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `META_ROBOTSTAG` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_ROBOTSTAG](../../../source/tables/adempiere.cm_container.md) | `latest."meta_robotstag"` |
| `META_AUTHOR` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_AUTHOR](../../../source/tables/adempiere.cm_container.md) | `latest."meta_author"` |
| `META_COPYRIGHT` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_COPYRIGHT](../../../source/tables/adempiere.cm_container.md) | `latest."meta_copyright"` |
| `META_CONTENT` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_CONTENT](../../../source/tables/adempiere.cm_container.md) | `latest."meta_content"` |
| `META_DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_DESCRIPTION](../../../source/tables/adempiere.cm_container.md) | `latest."meta_description"` |
| `META_KEYWORDS` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_KEYWORDS](../../../source/tables/adempiere.cm_container.md) | `latest."meta_keywords"` |
| `META_PUBLISHER` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_PUBLISHER](../../../source/tables/adempiere.cm_container.md) | `latest."meta_publisher"` |
| `STRUCTUREXML` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.STRUCTUREXML](../../../source/tables/adempiere.cm_container.md) | `latest."structurexml"` |
| `CONTAINERXML` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.CONTAINERXML](../../../source/tables/adempiere.cm_container.md) | `latest."containerxml"` |
| `CM_CONTAINERLINK_ID` | `bigint` |  | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | [ADEMPIERE.CM_CONTAINER.CM_CONTAINERLINK_ID](../../../source/tables/adempiere.cm_container.md) | `latest."cm_containerlink_id"` |
| `ISSUMMARY` | `varchar` |  | not_null | [ADEMPIERE.CM_CONTAINER.ISSUMMARY](../../../source/tables/adempiere.cm_container.md) | `latest."issummary"` |
| `META_LANGUAGE` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.META_LANGUAGE](../../../source/tables/adempiere.cm_container.md) | `latest."meta_language"` |
| `ISVALID` | `varchar` |  | not_null | [ADEMPIERE.CM_CONTAINER.ISVALID](../../../source/tables/adempiere.cm_container.md) | `latest."isvalid"` |
| `CM_CONTAINER_UU` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_UU](../../../source/tables/adempiere.cm_container.md) | `latest."cm_container_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `CM_CONTAINER_ID` | unique | primary-key | the source's primary key | — |
| `CM_CONTAINER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `CM_WEBPROJECT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CM_WEBPROJECT_ID` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | foreign-key | foreign key CMWEBPROJECT_CMCONTAINER | — |
| `CM_TEMPLATE_ID` | relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID" | foreign-key | foreign key CMTEMPLATE_CMCONTAINER | — |
| `ISINDEXED` | not_null | not-null | the source column is NOT NULL | — |
| `ISSECURE` | not_null | not-null | the source column is NOT NULL | — |
| `CM_CONTAINERLINK_ID` | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | foreign-key | foreign key CMCONTAINER_CMCONTAINERLINK | — |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CONTAINER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CONTAINER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CONTAINER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CONTAINER_ID",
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
    "CM_CONTAINERLINK_ID",
    "ISSUMMARY",
    "META_LANGUAGE",
    "ISVALID",
    "CM_CONTAINER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
