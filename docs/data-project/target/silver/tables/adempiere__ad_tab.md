---
title: "ADEMPIERE__AD_TAB"
order: 363
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1420f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_TAB

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TAB](../../../source/tables/adempiere.ad_tab.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TAB` |
| Relation | `silver_ADEMPIERE.AD_TAB` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TAB.sql` |
| Materialized | table |
| Key | AD_TAB_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_TAB_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_TAB.AD_TAB_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_tab_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_TAB.AD_CLIENT_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_TAB.AD_ORG_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISACTIVE](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TAB.CREATED](../../../source/tables/adempiere.ad_tab.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TAB.CREATEDBY](../../../source/tables/adempiere.ad_tab.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TAB.UPDATED](../../../source/tables/adempiere.ad_tab.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TAB.UPDATEDBY](../../../source/tables/adempiere.ad_tab.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_TAB.NAME](../../../source/tables/adempiere.ad_tab.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_TAB.DESCRIPTION](../../../source/tables/adempiere.ad_tab.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_TAB.HELP](../../../source/tables/adempiere.ad_tab.md) | `latest."help"` |
| `AD_TABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_TAB.AD_TABLE_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_table_id"` |
| `AD_WINDOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_TAB.AD_WINDOW_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_window_id"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_TAB.SEQNO](../../../source/tables/adempiere.ad_tab.md) | `latest."seqno"` |
| `TABLEVEL` | `bigint` |  | not_null | [ADEMPIERE.AD_TAB.TABLEVEL](../../../source/tables/adempiere.ad_tab.md) | `latest."tablevel"` |
| `ISSINGLEROW` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISSINGLEROW](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."issinglerow" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINFOTAB` | `boolean` | Accounting Info |  | [ADEMPIERE.AD_TAB.ISINFOTAB](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."isinfotab" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATIONTAB` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISTRANSLATIONTAB](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."istranslationtab" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREADONLY` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISREADONLY](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."isreadonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_TAB.AD_COLUMN_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_column_id"` |
| `HASTREE` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.HASTREE](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."hastree" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WHERECLAUSE` | `varchar` |  |  | [ADEMPIERE.AD_TAB.WHERECLAUSE](../../../source/tables/adempiere.ad_tab.md) | `latest."whereclause"` |
| `ORDERBYCLAUSE` | `varchar` |  |  | [ADEMPIERE.AD_TAB.ORDERBYCLAUSE](../../../source/tables/adempiere.ad_tab.md) | `latest."orderbyclause"` |
| `COMMITWARNING` | `varchar` |  |  | [ADEMPIERE.AD_TAB.COMMITWARNING](../../../source/tables/adempiere.ad_tab.md) | `latest."commitwarning"` |
| `AD_PROCESS_ID` | `bigint` | Process (Report) to start when hitting the Print Button | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_TAB.AD_PROCESS_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_process_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_TAB.PROCESSING](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_IMAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_TAB.AD_IMAGE_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_image_id"` |
| `IMPORTFIELDS` | `varchar` |  |  | [ADEMPIERE.AD_TAB.IMPORTFIELDS](../../../source/tables/adempiere.ad_tab.md) | `latest."importfields"` |
| `AD_COLUMNSORTORDER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_TAB.AD_COLUMNSORTORDER_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_columnsortorder_id"` |
| `AD_COLUMNSORTYESNO_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_TAB.AD_COLUMNSORTYESNO_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_columnsortyesno_id"` |
| `ISSORTTAB` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISSORTTAB](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."issorttab" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_TAB.ENTITYTYPE](../../../source/tables/adempiere.ad_tab.md) | `latest."entitytype"` |
| `INCLUDED_TAB_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_TAB.INCLUDED_TAB_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."included_tab_id"` |
| `READONLYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_TAB.READONLYLOGIC](../../../source/tables/adempiere.ad_tab.md) | `latest."readonlylogic"` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_TAB.DISPLAYLOGIC](../../../source/tables/adempiere.ad_tab.md) | `latest."displaylogic"` |
| `ISINSERTRECORD` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISINSERTRECORD](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."isinsertrecord" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISADVANCEDTAB` | `boolean` |  | not_null | [ADEMPIERE.AD_TAB.ISADVANCEDTAB](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."isadvancedtab" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PARENT_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_TAB.PARENT_COLUMN_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."parent_column_id"` |
| `AD_TAB_UU` | `varchar` |  |  | [ADEMPIERE.AD_TAB.AD_TAB_UU](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_tab_uu"` |
| `AD_CTXHELP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_TAB.AD_CTXHELP_ID](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_ctxhelp_id"` |
| `TREEDISPLAYEDON` | `varchar` |  | not_null, accepted_values ['B', 'D', 'M'] | [ADEMPIERE.AD_TAB.TREEDISPLAYEDON](../../../source/tables/adempiere.ad_tab.md) | `latest."treedisplayedon"` |
| `MAXQUERYRECORDS` | `bigint` |  |  | [ADEMPIERE.AD_TAB.MAXQUERYRECORDS](../../../source/tables/adempiere.ad_tab.md) | `latest."maxqueryrecords"` |
| `ISLOOKUPONLYSELECTION` | `boolean` |  |  | [ADEMPIERE.AD_TAB.ISLOOKUPONLYSELECTION](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."islookuponlyselection" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWADVANCEDLOOKUP` | `boolean` |  |  | [ADEMPIERE.AD_TAB.ISALLOWADVANCEDLOOKUP](../../../source/tables/adempiere.ad_tab.md) | `CASE latest."isallowadvancedlookup" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABTYPE` | `varchar` |  | accepted_values ['FORM', 'SORT'] | [ADEMPIERE.AD_TAB.AD_TABTYPE](../../../source/tables/adempiere.ad_tab.md) | `latest."ad_tabtype"` |
| `ISHIGHVOLUME` | `varchar` |  | accepted_values ['N', 'Y'] | [ADEMPIERE.AD_TAB.ISHIGHVOLUME](../../../source/tables/adempiere.ad_tab.md) | `latest."ishighvolume"` |
| `DELETECONFIRMATIONLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_TAB.DELETECONFIRMATIONLOGIC](../../../source/tables/adempiere.ad_tab.md) | `latest."deleteconfirmationlogic"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_TAB_ID` | unique | primary-key | the source's primary key | — |
| `AD_TAB_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key TABCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key TABORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key AD_TABLE_TAB | — |
| `AD_WINDOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key AD_WINDOW_TAB | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `TABLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `ISSINGLEROW` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATIONTAB` | not_null | not-null | the source column is NOT NULL | — |
| `ISREADONLY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key AD_COLUMN_AD_TAB | — |
| `HASTREE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADTAB | — |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADTAB | — |
| `AD_COLUMNSORTORDER_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADTABSORTORDER | — |
| `AD_COLUMNSORTYESNO_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADTABSORTYESNO | — |
| `ISSORTTAB` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADTAB | — |
| `INCLUDED_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_INCLUDED | — |
| `ISINSERTRECORD` | not_null | not-null | the source column is NOT NULL | — |
| `ISADVANCEDTAB` | not_null | not-null | the source column is NOT NULL | — |
| `PARENT_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key PARENTCOLUMN_ADTAB | — |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADTAB | — |
| `TREEDISPLAYEDON` | not_null | not-null | the source column is NOT NULL | — |
| `TREEDISPLAYEDON` | accepted_values ['B', 'D', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_TABTYPE` | accepted_values ['FORM', 'SORT'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISHIGHVOLUME` | accepted_values ['N', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TAB') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TAB') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TAB_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_TAB_ID",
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
    "AD_WINDOW_ID",
    "SEQNO",
    "TABLEVEL",
    case "ISSINGLEROW" when 'Y' then true when 'N' then false end as "ISSINGLEROW",
    case "ISINFOTAB" when 'Y' then true when 'N' then false end as "ISINFOTAB",
    case "ISTRANSLATIONTAB" when 'Y' then true when 'N' then false end as "ISTRANSLATIONTAB",
    case "ISREADONLY" when 'Y' then true when 'N' then false end as "ISREADONLY",
    "AD_COLUMN_ID",
    case "HASTREE" when 'Y' then true when 'N' then false end as "HASTREE",
    "WHERECLAUSE",
    "ORDERBYCLAUSE",
    "COMMITWARNING",
    "AD_PROCESS_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_IMAGE_ID",
    "IMPORTFIELDS",
    "AD_COLUMNSORTORDER_ID",
    "AD_COLUMNSORTYESNO_ID",
    case "ISSORTTAB" when 'Y' then true when 'N' then false end as "ISSORTTAB",
    "ENTITYTYPE",
    "INCLUDED_TAB_ID",
    "READONLYLOGIC",
    "DISPLAYLOGIC",
    case "ISINSERTRECORD" when 'Y' then true when 'N' then false end as "ISINSERTRECORD",
    case "ISADVANCEDTAB" when 'Y' then true when 'N' then false end as "ISADVANCEDTAB",
    "PARENT_COLUMN_ID",
    "AD_TAB_UU",
    "AD_CTXHELP_ID",
    "TREEDISPLAYEDON",
    "MAXQUERYRECORDS",
    case "ISLOOKUPONLYSELECTION" when 'Y' then true when 'N' then false end as "ISLOOKUPONLYSELECTION",
    case "ISALLOWADVANCEDLOOKUP" when 'Y' then true when 'N' then false end as "ISALLOWADVANCEDLOOKUP",
    "AD_TABTYPE",
    "ISHIGHVOLUME",
    "DELETECONFIRMATIONLOGIC",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
