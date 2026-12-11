---
title: "ADEMPIERE__AD_INFOWINDOW"
order: 259
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b15876
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_INFOWINDOW

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_INFOWINDOW](../../../source/tables/adempiere.ad_infowindow.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_INFOWINDOW` |
| Relation | `silver_ADEMPIERE.AD_INFOWINDOW` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_INFOWINDOW.sql` |
| Materialized | table |
| Key | AD_INFOWINDOW_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_INFOWINDOW_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_infowindow_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.AD_CLIENT_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.AD_ORG_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.ISACTIVE](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.CREATED](../../../source/tables/adempiere.ad_infowindow.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.CREATEDBY](../../../source/tables/adempiere.ad_infowindow.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.UPDATED](../../../source/tables/adempiere.ad_infowindow.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.UPDATEDBY](../../../source/tables/adempiere.ad_infowindow.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.NAME](../../../source/tables/adempiere.ad_infowindow.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.DESCRIPTION](../../../source/tables/adempiere.ad_infowindow.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.HELP](../../../source/tables/adempiere.ad_infowindow.md) | `latest."help"` |
| `AD_TABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_INFOWINDOW.AD_TABLE_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_table_id"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_INFOWINDOW.ENTITYTYPE](../../../source/tables/adempiere.ad_infowindow.md) | `latest."entitytype"` |
| `FROMCLAUSE` | `varchar` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.FROMCLAUSE](../../../source/tables/adempiere.ad_infowindow.md) | `latest."fromclause"` |
| `OTHERCLAUSE` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.OTHERCLAUSE](../../../source/tables/adempiere.ad_infowindow.md) | `latest."otherclause"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_INFOWINDOW.PROCESSING](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_INFOWINDOW_UU` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_UU](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_infowindow_uu"` |
| `WHERECLAUSE` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.WHERECLAUSE](../../../source/tables/adempiere.ad_infowindow.md) | `latest."whereclause"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.ISDEFAULT](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISTINCT` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.ISDISTINCT](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."isdistinct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ORDERBYCLAUSE` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.ORDERBYCLAUSE](../../../source/tables/adempiere.ad_infowindow.md) | `latest."orderbyclause"` |
| `ISVALID` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.ISVALID](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_CTXHELP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_INFOWINDOW.AD_CTXHELP_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_ctxhelp_id"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.AD_INFOWINDOW.IMAGEURL](../../../source/tables/adempiere.ad_infowindow.md) | `latest."imageurl"` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.AD_INFOWINDOW.SEQNO](../../../source/tables/adempiere.ad_infowindow.md) | `latest."seqno"` |
| `ISSHOWINDASHBOARD` | `boolean` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.ISSHOWINDASHBOARD](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."isshowindashboard" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_INFOWINDOW.AD_PROCESS_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_process_id"` |
| `MAXQUERYRECORDS` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.MAXQUERYRECORDS](../../../source/tables/adempiere.ad_infowindow.md) | `latest."maxqueryrecords"` |
| `ISLOADPAGENUM` | `boolean` |  |  | [ADEMPIERE.AD_INFOWINDOW.ISLOADPAGENUM](../../../source/tables/adempiere.ad_infowindow.md) | `CASE latest."isloadpagenum" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PAGINGSIZE` | `bigint` |  | not_null | [ADEMPIERE.AD_INFOWINDOW.PAGINGSIZE](../../../source/tables/adempiere.ad_infowindow.md) | `latest."pagingsize"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_INFOWINDOW.AD_WINDOW_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."ad_window_id"` |
| `PO_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_INFOWINDOW.PO_WINDOW_ID](../../../source/tables/adempiere.ad_infowindow.md) | `latest."po_window_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_INFOWINDOW_ID` | unique | primary-key | the source's primary key | — |
| `AD_INFOWINDOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADINFOWINDOW | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADINFOWINDOW | — |
| `FROMCLAUSE` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISTINCT` | not_null | not-null | the source column is NOT NULL | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADINFOWINDOW | — |
| `ISSHOWINDASHBOARD` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADINFOWINDOW | — |
| `MAXQUERYRECORDS` | not_null | not-null | the source column is NOT NULL | — |
| `PAGINGSIZE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADINFOWINDOW | — |
| `PO_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key POWINDOW_ADINFOWINDOW | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_INFOWINDOW') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_INFOWINDOW') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_INFOWINDOW_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_INFOWINDOW_ID",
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
    "AD_TABLE_ID",
    "ENTITYTYPE",
    "FROMCLAUSE",
    "OTHERCLAUSE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_INFOWINDOW_UU",
    "WHERECLAUSE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    case "ISDISTINCT" when 'Y' then true when 'N' then false end as "ISDISTINCT",
    "ORDERBYCLAUSE",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "AD_CTXHELP_ID",
    "IMAGEURL",
    "SEQNO",
    case "ISSHOWINDASHBOARD" when 'Y' then true when 'N' then false end as "ISSHOWINDASHBOARD",
    "AD_PROCESS_ID",
    "MAXQUERYRECORDS",
    case "ISLOADPAGENUM" when 'Y' then true when 'N' then false end as "ISLOADPAGENUM",
    "PAGINGSIZE",
    "AD_WINDOW_ID",
    "PO_WINDOW_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
