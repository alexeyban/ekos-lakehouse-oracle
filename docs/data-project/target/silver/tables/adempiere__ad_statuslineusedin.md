---
title: "ADEMPIERE__AD_STATUSLINEUSEDIN"
order: 357
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.eebfea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_STATUSLINEUSEDIN

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_STATUSLINEUSEDIN](../../../source/tables/adempiere.ad_statuslineusedin.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_STATUSLINEUSEDIN` |
| Relation | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_STATUSLINEUSEDIN.sql` |
| Materialized | table |
| Key | AD_STATUSLINEUSEDIN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_STATUSLINEUSEDIN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_STATUSLINEUSEDIN_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_statuslineusedin_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_CLIENT_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_ORG_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_org_id"` |
| `AD_STATUSLINEUSEDIN_UU` | `varchar` |  |  | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_STATUSLINEUSEDIN_UU](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_statuslineusedin_uu"` |
| `AD_STATUSLINE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_STATUSLINE_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_statusline_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_STATUSLINEUSEDIN.CREATED](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.CREATEDBY](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_STATUSLINEUSEDIN.ISACTIVE](../../../source/tables/adempiere.ad_statuslineusedin.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_STATUSLINEUSEDIN.UPDATED](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.UPDATEDBY](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."updatedby"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_WINDOW_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_window_id"` |
| `AD_TAB_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_TAB_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_tab_id"` |
| `ISSTATUSLINE` | `boolean` |  | not_null | [ADEMPIERE.AD_STATUSLINEUSEDIN.ISSTATUSLINE](../../../source/tables/adempiere.ad_statuslineusedin.md) | `CASE latest."isstatusline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.AD_STATUSLINEUSEDIN.SEQNO](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."seqno"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_TABLE_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_table_id"` |
| `ENTITYTYPE` | `varchar` |  | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_STATUSLINEUSEDIN.ENTITYTYPE](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."entitytype"` |
| `AD_INFOWINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_STATUSLINEUSEDIN.AD_INFOWINDOW_ID](../../../source/tables/adempiere.ad_statuslineusedin.md) | `latest."ad_infowindow_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_STATUSLINEUSEDIN_ID` | unique | primary-key | the source's primary key | — |
| `AD_STATUSLINEUSEDIN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADSTATUSLINEUSEDIN | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADSTATUSLINEUSEDIN | — |
| `AD_STATUSLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_STATUSLINE_ID` | relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID" | foreign-key | foreign key ADSTATUSLINE_ADSTATUSLINEUSEDI | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADSTATUSLINEUSEDIN | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADSTATUSLINEUSEDIN | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADSTATUSLINEUSEDIN | — |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADSTATUSLINEUSEDIN | — |
| `ISSTATUSLINE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADSTATUSLINEUSEDIN | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADSTATUSLINEUSEDIN | — |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADSTATUSLINEUSEDI | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_STATUSLINEUSEDIN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_STATUSLINEUSEDIN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_STATUSLINEUSEDIN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_STATUSLINEUSEDIN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_STATUSLINEUSEDIN_UU",
    "AD_STATUSLINE_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "AD_WINDOW_ID",
    "AD_TAB_ID",
    case "ISSTATUSLINE" when 'Y' then true when 'N' then false end as "ISSTATUSLINE",
    "SEQNO",
    "AD_TABLE_ID",
    "ENTITYTYPE",
    "AD_INFOWINDOW_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
