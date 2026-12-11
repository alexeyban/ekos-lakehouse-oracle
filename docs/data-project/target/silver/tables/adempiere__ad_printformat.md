---
title: "ADEMPIERE__AD_PRINTFORMAT"
order: 305
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.8430f3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PRINTFORMAT

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTFORMAT](../../../source/tables/adempiere.ad_printformat.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTFORMAT` |
| Relation | `silver_ADEMPIERE.AD_PRINTFORMAT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTFORMAT.sql` |
| Materialized | table |
| Key | AD_PRINTFORMAT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PRINTFORMAT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printformat_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.AD_CLIENT_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.AD_ORG_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.ISACTIVE](../../../source/tables/adempiere.ad_printformat.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.CREATED](../../../source/tables/adempiere.ad_printformat.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.CREATEDBY](../../../source/tables/adempiere.ad_printformat.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.UPDATED](../../../source/tables/adempiere.ad_printformat.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.UPDATEDBY](../../../source/tables/adempiere.ad_printformat.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.NAME](../../../source/tables/adempiere.ad_printformat.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.DESCRIPTION](../../../source/tables/adempiere.ad_printformat.md) | `bronze."description"` |
| `ISTABLEBASED` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.ISTABLEBASED](../../../source/tables/adempiere.ad_printformat.md) | `CASE bronze."istablebased" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFORM` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.ISFORM](../../../source/tables/adempiere.ad_printformat.md) | `CASE bronze."isform" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABLE_ID` | `bigint` | AD_Table_ID Definition | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_TABLE_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_table_id"` |
| `AD_PRINTPAPER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTPAPER_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printpaper_id"` |
| `AD_PRINTCOLOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTCOLOR_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printcolor_id"` |
| `AD_PRINTFONT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFONT_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printfont_id"` |
| `ISSTANDARDHEADERFOOTER` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.ISSTANDARDHEADERFOOTER](../../../source/tables/adempiere.ad_printformat.md) | `CASE bronze."isstandardheaderfooter" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HEADERMARGIN` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.HEADERMARGIN](../../../source/tables/adempiere.ad_printformat.md) | `bronze."headermargin"` |
| `FOOTERMARGIN` | `bigint` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.FOOTERMARGIN](../../../source/tables/adempiere.ad_printformat.md) | `bronze."footermargin"` |
| `CREATECOPY` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.CREATECOPY](../../../source/tables/adempiere.ad_printformat.md) | `bronze."createcopy"` |
| `AD_REPORTVIEW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_REPORTVIEW_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_reportview_id"` |
| `AD_PRINTTABLEFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTTABLEFORMAT."AD_PRINTTABLEFORMAT_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTTABLEFORMAT_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printtableformat_id"` |
| `PRINTERNAME` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.PRINTERNAME](../../../source/tables/adempiere.ad_printformat.md) | `bronze."printername"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.ISDEFAULT](../../../source/tables/adempiere.ad_printformat.md) | `CASE bronze."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `JASPERPROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PRINTFORMAT.JASPERPROCESS_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."jasperprocess_id"` |
| `CLASSNAME` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.CLASSNAME](../../../source/tables/adempiere.ad_printformat.md) | `bronze."classname"` |
| `ARGS` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.ARGS](../../../source/tables/adempiere.ad_printformat.md) | `bronze."args"` |
| `AD_PRINTFORMAT_UU` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_UU](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printformat_uu"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_WINDOW_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_window_id"` |
| `ISBREAKPAGEPERRECORD` | `boolean` |  | not_null | [ADEMPIERE.AD_PRINTFORMAT.ISBREAKPAGEPERRECORD](../../../source/tables/adempiere.ad_printformat.md) | `CASE bronze."isbreakpageperrecord" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTHEADERFOOTER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTHEADERFOOTER."AD_PRINTHEADERFOOTER_ID" | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTHEADERFOOTER_ID](../../../source/tables/adempiere.ad_printformat.md) | `bronze."ad_printheaderfooter_id"` |
| `FILENAMEPATTERN` | `varchar` |  |  | [ADEMPIERE.AD_PRINTFORMAT.FILENAMEPATTERN](../../../source/tables/adempiere.ad_printformat.md) | `bronze."filenamepattern"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PRINTFORMAT_ID` | unique | primary-key | the source's primary key | — |
| `AD_PRINTFORMAT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISTABLEBASED` | not_null | not-null | the source column is NOT NULL | — |
| `ISFORM` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADPRINTFORMAT | — |
| `AD_PRINTPAPER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTPAPER_ID` | relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID" | foreign-key | foreign key ADPRINTPAPER_ADPRINTFORMAT | — |
| `AD_PRINTCOLOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR_ADPRINTFORMAT | — |
| `AD_PRINTFONT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key AD_PRINTFONT_ADPRINTFORMAT | — |
| `ISSTANDARDHEADERFOOTER` | not_null | not-null | the source column is NOT NULL | — |
| `HEADERMARGIN` | not_null | not-null | the source column is NOT NULL | — |
| `FOOTERMARGIN` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REPORTVIEW_ID` | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | foreign-key | foreign key ADPRINTVIEW_ADPRINTFORMAT | — |
| `AD_PRINTTABLEFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTTABLEFORMAT."AD_PRINTTABLEFORMAT_ID" | foreign-key | foreign key ADPRINTFORMATTABLE_FORMAT | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `JASPERPROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key JASPERPROCESS_ADPRINTFORMAT | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADPRINTFORMAT | — |
| `ISBREAKPAGEPERRECORD` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PRINTHEADERFOOTER_ID` | relationships → ADEMPIERE__AD_PRINTHEADERFOOTER."AD_PRINTHEADERFOOTER_ID" | foreign-key | foreign key ADPRINTHEADERFOOTER_ADPRINTFOR | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTFORMAT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTFORMAT') }}
)

select
    "AD_PRINTFORMAT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISTABLEBASED" when 'Y' then true when 'N' then false end as "ISTABLEBASED",
    case "ISFORM" when 'Y' then true when 'N' then false end as "ISFORM",
    "AD_TABLE_ID",
    "AD_PRINTPAPER_ID",
    "AD_PRINTCOLOR_ID",
    "AD_PRINTFONT_ID",
    case "ISSTANDARDHEADERFOOTER" when 'Y' then true when 'N' then false end as "ISSTANDARDHEADERFOOTER",
    "HEADERMARGIN",
    "FOOTERMARGIN",
    "CREATECOPY",
    "AD_REPORTVIEW_ID",
    "AD_PRINTTABLEFORMAT_ID",
    "PRINTERNAME",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "JASPERPROCESS_ID",
    "CLASSNAME",
    "ARGS",
    "AD_PRINTFORMAT_UU",
    "AD_WINDOW_ID",
    case "ISBREAKPAGEPERRECORD" when 'Y' then true when 'N' then false end as "ISBREAKPAGEPERRECORD",
    "AD_PRINTHEADERFOOTER_ID",
    "FILENAMEPATTERN",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
