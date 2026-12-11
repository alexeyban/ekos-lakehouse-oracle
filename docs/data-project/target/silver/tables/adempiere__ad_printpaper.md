---
title: "ADEMPIERE__AD_PRINTPAPER"
order: 314
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.873ce1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PRINTPAPER

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTPAPER](../../../source/tables/adempiere.ad_printpaper.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTPAPER` |
| Relation | `silver_ADEMPIERE.AD_PRINTPAPER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTPAPER.sql` |
| Materialized | table |
| Key | AD_PRINTPAPER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PRINTPAPER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PRINTPAPER.AD_PRINTPAPER_ID](../../../source/tables/adempiere.ad_printpaper.md) | `latest."ad_printpaper_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.AD_CLIENT_ID](../../../source/tables/adempiere.ad_printpaper.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.AD_ORG_ID](../../../source/tables/adempiere.ad_printpaper.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.ISACTIVE](../../../source/tables/adempiere.ad_printpaper.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.CREATED](../../../source/tables/adempiere.ad_printpaper.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.CREATEDBY](../../../source/tables/adempiere.ad_printpaper.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.UPDATED](../../../source/tables/adempiere.ad_printpaper.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.UPDATEDBY](../../../source/tables/adempiere.ad_printpaper.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.NAME](../../../source/tables/adempiere.ad_printpaper.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PRINTPAPER.DESCRIPTION](../../../source/tables/adempiere.ad_printpaper.md) | `latest."description"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.ISDEFAULT](../../../source/tables/adempiere.ad_printpaper.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISLANDSCAPE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.ISLANDSCAPE](../../../source/tables/adempiere.ad_printpaper.md) | `CASE latest."islandscape" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CODE` | `varchar` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.CODE](../../../source/tables/adempiere.ad_printpaper.md) | `latest."code"` |
| `MARGINTOP` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.MARGINTOP](../../../source/tables/adempiere.ad_printpaper.md) | `latest."margintop"` |
| `MARGINLEFT` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.MARGINLEFT](../../../source/tables/adempiere.ad_printpaper.md) | `latest."marginleft"` |
| `MARGINRIGHT` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.MARGINRIGHT](../../../source/tables/adempiere.ad_printpaper.md) | `latest."marginright"` |
| `MARGINBOTTOM` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTPAPER.MARGINBOTTOM](../../../source/tables/adempiere.ad_printpaper.md) | `latest."marginbottom"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_PRINTPAPER.PROCESSING](../../../source/tables/adempiere.ad_printpaper.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SIZEX` | `decimal(38,10)` |  |  | [ADEMPIERE.AD_PRINTPAPER.SIZEX](../../../source/tables/adempiere.ad_printpaper.md) | `latest."sizex"` |
| `SIZEY` | `decimal(38,10)` |  |  | [ADEMPIERE.AD_PRINTPAPER.SIZEY](../../../source/tables/adempiere.ad_printpaper.md) | `latest."sizey"` |
| `DIMENSIONUNITS` | `varchar` |  | accepted_values ['I', 'M'] | [ADEMPIERE.AD_PRINTPAPER.DIMENSIONUNITS](../../../source/tables/adempiere.ad_printpaper.md) | `latest."dimensionunits"` |
| `AD_PRINTPAPER_UU` | `varchar` |  |  | [ADEMPIERE.AD_PRINTPAPER.AD_PRINTPAPER_UU](../../../source/tables/adempiere.ad_printpaper.md) | `latest."ad_printpaper_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PRINTPAPER_ID` | unique | primary-key | the source's primary key | — |
| `AD_PRINTPAPER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `ISLANDSCAPE` | not_null | not-null | the source column is NOT NULL | — |
| `CODE` | not_null | not-null | the source column is NOT NULL | — |
| `MARGINTOP` | not_null | not-null | the source column is NOT NULL | — |
| `MARGINLEFT` | not_null | not-null | the source column is NOT NULL | — |
| `MARGINRIGHT` | not_null | not-null | the source column is NOT NULL | — |
| `MARGINBOTTOM` | not_null | not-null | the source column is NOT NULL | — |
| `DIMENSIONUNITS` | accepted_values ['I', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTPAPER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTPAPER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PRINTPAPER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PRINTPAPER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    case "ISLANDSCAPE" when 'Y' then true when 'N' then false end as "ISLANDSCAPE",
    "CODE",
    "MARGINTOP",
    "MARGINLEFT",
    "MARGINRIGHT",
    "MARGINBOTTOM",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "SIZEX",
    "SIZEY",
    "DIMENSIONUNITS",
    "AD_PRINTPAPER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
