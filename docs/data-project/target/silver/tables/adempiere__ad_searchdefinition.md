---
title: "ADEMPIERE__AD_SEARCHDEFINITION"
order: 350
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d99bd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_SEARCHDEFINITION

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SEARCHDEFINITION](../../../source/tables/adempiere.ad_searchdefinition.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SEARCHDEFINITION` |
| Relation | `silver_ADEMPIERE.AD_SEARCHDEFINITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SEARCHDEFINITION.sql` |
| Materialized | table |
| Key | AD_SEARCHDEFINITION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.AD_CLIENT_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_client_id"` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_SEARCHDEFINITION.AD_COLUMN_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_column_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.AD_ORG_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_org_id"` |
| `AD_SEARCHDEFINITION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_SEARCHDEFINITION.AD_SEARCHDEFINITION_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_searchdefinition_id"` |
| `AD_TABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_SEARCHDEFINITION.AD_TABLE_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_table_id"` |
| `AD_WINDOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_SEARCHDEFINITION.AD_WINDOW_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_window_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.CREATED](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.AD_SEARCHDEFINITION.CREATEDBY](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."createdby"` |
| `DATATYPE` | `varchar` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.DATATYPE](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."datatype"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_SEARCHDEFINITION.DESCRIPTION](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.ISACTIVE](../../../source/tables/adempiere.ad_searchdefinition.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_SEARCHDEFINITION.NAME](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."name"` |
| `QUERY` | `varchar` |  |  | [ADEMPIERE.AD_SEARCHDEFINITION.QUERY](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."query"` |
| `SEARCHTYPE` | `varchar` |  | not_null, accepted_values ['Q', 'T'] | [ADEMPIERE.AD_SEARCHDEFINITION.SEARCHTYPE](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."searchtype"` |
| `TRANSACTIONCODE` | `varchar` |  |  | [ADEMPIERE.AD_SEARCHDEFINITION.TRANSACTIONCODE](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."transactioncode"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.UPDATED](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.UPDATEDBY](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."updatedby"` |
| `PO_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_SEARCHDEFINITION.PO_WINDOW_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."po_window_id"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_SEARCHDEFINITION.ISDEFAULT](../../../source/tables/adempiere.ad_searchdefinition.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_SEARCHDEFINITION_UU` | `varchar` |  |  | [ADEMPIERE.AD_SEARCHDEFINITION.AD_SEARCHDEFINITION_UU](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_searchdefinition_uu"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_SEARCHDEFINITION.ENTITYTYPE](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."entitytype"` |
| `AD_MESSAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_SEARCHDEFINITION.AD_MESSAGE_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_message_id"` |
| `AD_STYLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | [ADEMPIERE.AD_SEARCHDEFINITION.AD_STYLE_ID](../../../source/tables/adempiere.ad_searchdefinition.md) | `latest."ad_style_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADSEARCHDEFINITION | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SEARCHDEFINITION_ID` | unique | primary-key | the source's primary key | — |
| `AD_SEARCHDEFINITION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADSEARCHDEFINITION | — |
| `AD_WINDOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADSEARCHDEFINITION | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `DATATYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `SEARCHTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `SEARCHTYPE` | accepted_values ['Q', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `PO_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key POWINDOW_ADSEARCHDEFINITION | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADSEARCHDEFINITION | — |
| `AD_MESSAGE_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key ADMESSAGE_ADSEARCHDEFINITION | — |
| `AD_STYLE_ID` | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID" | foreign-key | foreign key ADSTYLE_ADSEARCHDEFINITION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_SEARCHDEFINITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_SEARCHDEFINITION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_SEARCHDEFINITION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_COLUMN_ID",
    "AD_ORG_ID",
    "AD_SEARCHDEFINITION_ID",
    "AD_TABLE_ID",
    "AD_WINDOW_ID",
    "CREATED",
    "CREATEDBY",
    "DATATYPE",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "QUERY",
    "SEARCHTYPE",
    "TRANSACTIONCODE",
    "UPDATED",
    "UPDATEDBY",
    "PO_WINDOW_ID",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "AD_SEARCHDEFINITION_UU",
    "ENTITYTYPE",
    "AD_MESSAGE_ID",
    "AD_STYLE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
