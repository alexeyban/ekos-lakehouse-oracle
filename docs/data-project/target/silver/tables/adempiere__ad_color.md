---
title: "ADEMPIERE__AD_COLOR"
order: 222
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.03a194
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_COLOR

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_COLOR](../../../source/tables/adempiere.ad_color.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_COLOR` |
| Relation | `silver_ADEMPIERE.AD_COLOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_COLOR.sql` |
| Materialized | table |
| Key | AD_COLOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_COLOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_COLOR.AD_COLOR_ID](../../../source/tables/adempiere.ad_color.md) | `latest."ad_color_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.AD_CLIENT_ID](../../../source/tables/adempiere.ad_color.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.AD_ORG_ID](../../../source/tables/adempiere.ad_color.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_COLOR.ISACTIVE](../../../source/tables/adempiere.ad_color.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_COLOR.CREATED](../../../source/tables/adempiere.ad_color.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.CREATEDBY](../../../source/tables/adempiere.ad_color.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_COLOR.UPDATED](../../../source/tables/adempiere.ad_color.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.UPDATEDBY](../../../source/tables/adempiere.ad_color.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_COLOR.NAME](../../../source/tables/adempiere.ad_color.md) | `latest."name"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_COLOR.ISDEFAULT](../../../source/tables/adempiere.ad_color.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COLORTYPE` | `varchar` | Normal - Gradient - Line - Picture | not_null, accepted_values ['F', 'G', 'L', 'T'] | [ADEMPIERE.AD_COLOR.COLORTYPE](../../../source/tables/adempiere.ad_color.md) | `latest."colortype"` |
| `RED` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.RED](../../../source/tables/adempiere.ad_color.md) | `latest."red"` |
| `GREEN` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.GREEN](../../../source/tables/adempiere.ad_color.md) | `latest."green"` |
| `BLUE` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.BLUE](../../../source/tables/adempiere.ad_color.md) | `latest."blue"` |
| `ALPHA` | `bigint` |  | not_null | [ADEMPIERE.AD_COLOR.ALPHA](../../../source/tables/adempiere.ad_color.md) | `latest."alpha"` |
| `AD_IMAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_COLOR.AD_IMAGE_ID](../../../source/tables/adempiere.ad_color.md) | `latest."ad_image_id"` |
| `IMAGEALPHA` | `decimal(38,10)` |  | not_null | [ADEMPIERE.AD_COLOR.IMAGEALPHA](../../../source/tables/adempiere.ad_color.md) | `latest."imagealpha"` |
| `RED_1` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.RED_1](../../../source/tables/adempiere.ad_color.md) | `latest."red_1"` |
| `GREEN_1` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.GREEN_1](../../../source/tables/adempiere.ad_color.md) | `latest."green_1"` |
| `BLUE_1` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.BLUE_1](../../../source/tables/adempiere.ad_color.md) | `latest."blue_1"` |
| `ALPHA_1` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.ALPHA_1](../../../source/tables/adempiere.ad_color.md) | `latest."alpha_1"` |
| `LINEWIDTH` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.LINEWIDTH](../../../source/tables/adempiere.ad_color.md) | `latest."linewidth"` |
| `LINEDISTANCE` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.LINEDISTANCE](../../../source/tables/adempiere.ad_color.md) | `latest."linedistance"` |
| `STARTPOINT` | `bigint` |  | accepted_values ['1', '2', '3', '4', '5', '6', '7', '8'] | [ADEMPIERE.AD_COLOR.STARTPOINT](../../../source/tables/adempiere.ad_color.md) | `latest."startpoint"` |
| `REPEATDISTANCE` | `bigint` |  |  | [ADEMPIERE.AD_COLOR.REPEATDISTANCE](../../../source/tables/adempiere.ad_color.md) | `latest."repeatdistance"` |
| `AD_COLOR_UU` | `varchar` |  |  | [ADEMPIERE.AD_COLOR.AD_COLOR_UU](../../../source/tables/adempiere.ad_color.md) | `latest."ad_color_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_COLOR_ID` | unique | primary-key | the source's primary key | — |
| `AD_COLOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `COLORTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `COLORTYPE` | accepted_values ['F', 'G', 'L', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `RED` | not_null | not-null | the source column is NOT NULL | — |
| `GREEN` | not_null | not-null | the source column is NOT NULL | — |
| `BLUE` | not_null | not-null | the source column is NOT NULL | — |
| `ALPHA` | not_null | not-null | the source column is NOT NULL | — |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADCOLOR | — |
| `IMAGEALPHA` | not_null | not-null | the source column is NOT NULL | — |
| `STARTPOINT` | accepted_values ['1', '2', '3', '4', '5', '6', '7', '8'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_COLOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_COLOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_COLOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_COLOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "COLORTYPE",
    "RED",
    "GREEN",
    "BLUE",
    "ALPHA",
    "AD_IMAGE_ID",
    "IMAGEALPHA",
    "RED_1",
    "GREEN_1",
    "BLUE_1",
    "ALPHA_1",
    "LINEWIDTH",
    "LINEDISTANCE",
    "STARTPOINT",
    "REPEATDISTANCE",
    "AD_COLOR_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
