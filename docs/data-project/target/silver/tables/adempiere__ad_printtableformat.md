---
title: "ADEMPIERE__AD_PRINTTABLEFORMAT"
order: 315
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6127ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PRINTTABLEFORMAT

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTTABLEFORMAT](../../../source/tables/adempiere.ad_printtableformat.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTTABLEFORMAT` |
| Relation | `silver_ADEMPIERE.AD_PRINTTABLEFORMAT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTTABLEFORMAT.sql` |
| Materialized | table |
| Key | AD_PRINTTABLEFORMAT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PRINTTABLEFORMAT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.AD_PRINTTABLEFORMAT_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."ad_printtableformat_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.AD_CLIENT_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.AD_ORG_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISACTIVE](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.CREATED](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.CREATEDBY](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.UPDATED](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.UPDATEDBY](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."updatedby"` |
| `HDR_PRINTFONT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.HDR_PRINTFONT_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."hdr_printfont_id"` |
| `HDRTEXTFG_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.HDRTEXTFG_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."hdrtextfg_printcolor_id"` |
| `HDRTEXTBG_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.HDRTEXTBG_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."hdrtextbg_printcolor_id"` |
| `HDRLINE_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.HDRLINE_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."hdrline_printcolor_id"` |
| `FUNCT_PRINTFONT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.FUNCT_PRINTFONT_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."funct_printfont_id"` |
| `FUNCTBG_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.FUNCTBG_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."functbg_printcolor_id"` |
| `FUNCTFG_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.FUNCTFG_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."functfg_printcolor_id"` |
| `LINE_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.LINE_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."line_printcolor_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.DESCRIPTION](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."description"` |
| `ISPAINTBOUNDARYLINES` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISPAINTBOUNDARYLINES](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."ispaintboundarylines" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAINTHLINES` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISPAINTHLINES](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."ispainthlines" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAINTVLINES` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISPAINTVLINES](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."ispaintvlines" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTFUNCTIONSYMBOLS` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISPRINTFUNCTIONSYMBOLS](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."isprintfunctionsymbols" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.NAME](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."name"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISDEFAULT](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.IMAGEURL](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."imageurl"` |
| `HEADERLEFT` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.HEADERLEFT](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."headerleft"` |
| `HEADERCENTER` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.HEADERCENTER](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."headercenter"` |
| `HEADERRIGHT` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.HEADERRIGHT](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."headerright"` |
| `FOOTERLEFT` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.FOOTERLEFT](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."footerleft"` |
| `FOOTERCENTER` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.FOOTERCENTER](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."footercenter"` |
| `FOOTERRIGHT` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.FOOTERRIGHT](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."footerright"` |
| `IMAGEISATTACHED` | `boolean` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.IMAGEISATTACHED](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."imageisattached" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HDRSTROKE` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.HDRSTROKE](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."hdrstroke"` |
| `LINESTROKE` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.LINESTROKE](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."linestroke"` |
| `HDRSTROKETYPE` | `varchar` |  | accepted_values ['2', 'D', 'S', 'd'] | [ADEMPIERE.AD_PRINTTABLEFORMAT.HDRSTROKETYPE](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."hdrstroketype"` |
| `LINESTROKETYPE` | `varchar` |  | accepted_values ['2', 'D', 'S', 'd'] | [ADEMPIERE.AD_PRINTTABLEFORMAT.LINESTROKETYPE](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."linestroketype"` |
| `ISPAINTHEADERLINES` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISPAINTHEADERLINES](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."ispaintheaderlines" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_IMAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_PRINTTABLEFORMAT.AD_IMAGE_ID](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."ad_image_id"` |
| `ISMULTILINEHEADER` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTTABLEFORMAT.ISMULTILINEHEADER](../../../source/tables/adempiere.ad_printtableformat.md) | `CASE latest."ismultilineheader" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTTABLEFORMAT_UU` | `varchar` |  |  | [ADEMPIERE.AD_PRINTTABLEFORMAT.AD_PRINTTABLEFORMAT_UU](../../../source/tables/adempiere.ad_printtableformat.md) | `latest."ad_printtableformat_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PRINTTABLEFORMAT_ID` | unique | primary-key | the source's primary key | — |
| `AD_PRINTTABLEFORMAT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `HDR_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key ADPRINTFONT_TABLEHDR | — |
| `HDRTEXTFG_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_TABLEHDRTEXTFG | — |
| `HDRTEXTBG_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_TABLEHDRTEXTBG | — |
| `HDRLINE_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_TABLEHDRLINE | — |
| `FUNCT_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key ADPRINTFONT_TABLEFORMATFUNC | — |
| `FUNCTBG_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_TABLEFUNCTBG | — |
| `FUNCTFG_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_TABLEFUNCTFG | — |
| `LINE_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_TABLELINE | — |
| `ISPAINTBOUNDARYLINES` | not_null | not-null | the source column is NOT NULL | — |
| `ISPAINTHLINES` | not_null | not-null | the source column is NOT NULL | — |
| `ISPAINTVLINES` | not_null | not-null | the source column is NOT NULL | — |
| `ISPRINTFUNCTIONSYMBOLS` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `HDRSTROKETYPE` | accepted_values ['2', 'D', 'S', 'd'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `LINESTROKETYPE` | accepted_values ['2', 'D', 'S', 'd'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISPAINTHEADERLINES` | not_null | not-null | the source column is NOT NULL | — |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADPRINTTABLEFORMAT | — |
| `ISMULTILINEHEADER` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTTABLEFORMAT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTTABLEFORMAT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PRINTTABLEFORMAT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PRINTTABLEFORMAT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "HDR_PRINTFONT_ID",
    "HDRTEXTFG_PRINTCOLOR_ID",
    "HDRTEXTBG_PRINTCOLOR_ID",
    "HDRLINE_PRINTCOLOR_ID",
    "FUNCT_PRINTFONT_ID",
    "FUNCTBG_PRINTCOLOR_ID",
    "FUNCTFG_PRINTCOLOR_ID",
    "LINE_PRINTCOLOR_ID",
    "DESCRIPTION",
    case "ISPAINTBOUNDARYLINES" when 'Y' then true when 'N' then false end as "ISPAINTBOUNDARYLINES",
    case "ISPAINTHLINES" when 'Y' then true when 'N' then false end as "ISPAINTHLINES",
    case "ISPAINTVLINES" when 'Y' then true when 'N' then false end as "ISPAINTVLINES",
    case "ISPRINTFUNCTIONSYMBOLS" when 'Y' then true when 'N' then false end as "ISPRINTFUNCTIONSYMBOLS",
    "NAME",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "IMAGEURL",
    "HEADERLEFT",
    "HEADERCENTER",
    "HEADERRIGHT",
    "FOOTERLEFT",
    "FOOTERCENTER",
    "FOOTERRIGHT",
    case "IMAGEISATTACHED" when 'Y' then true when 'N' then false end as "IMAGEISATTACHED",
    "HDRSTROKE",
    "LINESTROKE",
    "HDRSTROKETYPE",
    "LINESTROKETYPE",
    case "ISPAINTHEADERLINES" when 'Y' then true when 'N' then false end as "ISPAINTHEADERLINES",
    "AD_IMAGE_ID",
    case "ISMULTILINEHEADER" when 'Y' then true when 'N' then false end as "ISMULTILINEHEADER",
    "AD_PRINTTABLEFORMAT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
