---
title: "ADEMPIERE__CM_WEBPROJECT"
order: 542
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6449f0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__CM_WEBPROJECT

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_WEBPROJECT](../../../source/tables/adempiere.cm_webproject.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_WEBPROJECT` |
| Relation | `silver_ADEMPIERE.CM_WEBPROJECT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_WEBPROJECT.sql` |
| Materialized | table |
| Key | CM_WEBPROJECT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `CM_WEBPROJECT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."cm_webproject_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.AD_CLIENT_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.AD_ORG_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.ISACTIVE](../../../source/tables/adempiere.cm_webproject.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.CREATED](../../../source/tables/adempiere.cm_webproject.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.CREATEDBY](../../../source/tables/adempiere.cm_webproject.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.UPDATED](../../../source/tables/adempiere.cm_webproject.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.UPDATEDBY](../../../source/tables/adempiere.cm_webproject.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.NAME](../../../source/tables/adempiere.cm_webproject.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.CM_WEBPROJECT.DESCRIPTION](../../../source/tables/adempiere.cm_webproject.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.CM_WEBPROJECT.HELP](../../../source/tables/adempiere.cm_webproject.md) | `latest."help"` |
| `META_COPYRIGHT` | `varchar` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.META_COPYRIGHT](../../../source/tables/adempiere.cm_webproject.md) | `latest."meta_copyright"` |
| `META_PUBLISHER` | `varchar` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.META_PUBLISHER](../../../source/tables/adempiere.cm_webproject.md) | `latest."meta_publisher"` |
| `META_ROBOTSTAG` | `varchar` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.META_ROBOTSTAG](../../../source/tables/adempiere.cm_webproject.md) | `latest."meta_robotstag"` |
| `META_AUTHOR` | `varchar` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.META_AUTHOR](../../../source/tables/adempiere.cm_webproject.md) | `latest."meta_author"` |
| `META_CONTENT` | `varchar` |  | not_null | [ADEMPIERE.CM_WEBPROJECT.META_CONTENT](../../../source/tables/adempiere.cm_webproject.md) | `latest."meta_content"` |
| `AD_TREECMC_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.CM_WEBPROJECT.AD_TREECMC_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."ad_treecmc_id"` |
| `AD_TREECMS_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.CM_WEBPROJECT.AD_TREECMS_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."ad_treecms_id"` |
| `AD_TREECMM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.CM_WEBPROJECT.AD_TREECMM_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."ad_treecmm_id"` |
| `AD_TREECMT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.CM_WEBPROJECT.AD_TREECMT_ID](../../../source/tables/adempiere.cm_webproject.md) | `latest."ad_treecmt_id"` |
| `CM_WEBPROJECT_UU` | `varchar` |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_UU](../../../source/tables/adempiere.cm_webproject.md) | `latest."cm_webproject_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `CM_WEBPROJECT_ID` | unique | primary-key | the source's primary key | — |
| `CM_WEBPROJECT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `META_COPYRIGHT` | not_null | not-null | the source column is NOT NULL | — |
| `META_PUBLISHER` | not_null | not-null | the source column is NOT NULL | — |
| `META_ROBOTSTAG` | not_null | not-null | the source column is NOT NULL | — |
| `META_AUTHOR` | not_null | not-null | the source column is NOT NULL | — |
| `META_CONTENT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREECMC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREECMC_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREECMC_CMWEBPROJECT | — |
| `AD_TREECMS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREECMS_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREECMS_CMWEBPROJECT | — |
| `AD_TREECMM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREECMM_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREECMM_CMWEBPROJECT | — |
| `AD_TREECMT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREECMT_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREECMT_CMWEBPROJECT | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_WEBPROJECT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_WEBPROJECT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_WEBPROJECT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_WEBPROJECT_ID",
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
    "META_COPYRIGHT",
    "META_PUBLISHER",
    "META_ROBOTSTAG",
    "META_AUTHOR",
    "META_CONTENT",
    "AD_TREECMC_ID",
    "AD_TREECMS_ID",
    "AD_TREECMM_ID",
    "AD_TREECMT_ID",
    "CM_WEBPROJECT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
