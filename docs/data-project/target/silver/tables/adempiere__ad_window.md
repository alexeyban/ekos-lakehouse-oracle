---
title: "ADEMPIERE__AD_WINDOW"
order: 430
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e79ee4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WINDOW

The silver table `silver_ADEMPIERE.AD_WINDOW` holds the source table `ADEMPIERE.AD_WINDOW` cleaned and typed for use: 24 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WINDOW](../../../source/data-model/ad/ad_window.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WINDOW` |
| Relation | `silver_ADEMPIERE.AD_WINDOW` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WINDOW.sql` |
| Materialized | table |
| Key | AD_WINDOW_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WINDOW_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WINDOW.AD_WINDOW_ID](../../../source/data-model/ad/ad_window.md) | `latest."ad_window_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_WINDOW.AD_CLIENT_ID](../../../source/data-model/ad/ad_window.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_WINDOW.AD_ORG_ID](../../../source/data-model/ad/ad_window.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WINDOW.ISACTIVE](../../../source/data-model/ad/ad_window.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WINDOW.CREATED](../../../source/data-model/ad/ad_window.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WINDOW.CREATEDBY](../../../source/data-model/ad/ad_window.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WINDOW.UPDATED](../../../source/data-model/ad/ad_window.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WINDOW.UPDATEDBY](../../../source/data-model/ad/ad_window.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_WINDOW.NAME](../../../source/data-model/ad/ad_window.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_WINDOW.DESCRIPTION](../../../source/data-model/ad/ad_window.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_WINDOW.HELP](../../../source/data-model/ad/ad_window.md) | `latest."help"` |
| `WINDOWTYPE` | `varchar` | accepted values `M` Maintain, `Q` Query Only, `S` Single Record, `T` Transaction | [ADEMPIERE.AD_WINDOW.WINDOWTYPE](../../../source/data-model/ad/ad_window.md) | `latest."windowtype"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.AD_WINDOW.ISSOTRX](../../../source/data-model/ad/ad_window.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WINDOW.ENTITYTYPE](../../../source/data-model/ad/ad_window.md) | `latest."entitytype"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_WINDOW.PROCESSING](../../../source/data-model/ad/ad_window.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_IMAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_WINDOW.AD_IMAGE_ID](../../../source/data-model/ad/ad_window.md) | `latest."ad_image_id"` |
| `AD_COLOR_ID` | `bigint` | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID" | [ADEMPIERE.AD_WINDOW.AD_COLOR_ID](../../../source/data-model/ad/ad_window.md) | `latest."ad_color_id"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.AD_WINDOW.ISDEFAULT](../../../source/data-model/ad/ad_window.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WINHEIGHT` | `bigint` |  | [ADEMPIERE.AD_WINDOW.WINHEIGHT](../../../source/data-model/ad/ad_window.md) | `latest."winheight"` |
| `WINWIDTH` | `bigint` |  | [ADEMPIERE.AD_WINDOW.WINWIDTH](../../../source/data-model/ad/ad_window.md) | `latest."winwidth"` |
| `ISBETAFUNCTIONALITY` | `boolean` | not_null | [ADEMPIERE.AD_WINDOW.ISBETAFUNCTIONALITY](../../../source/data-model/ad/ad_window.md) | `CASE latest."isbetafunctionality" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_WINDOW_UU` | `varchar` |  | [ADEMPIERE.AD_WINDOW.AD_WINDOW_UU](../../../source/data-model/ad/ad_window.md) | `latest."ad_window_uu"` |
| `TITLELOGIC` | `varchar` |  | [ADEMPIERE.AD_WINDOW.TITLELOGIC](../../../source/data-model/ad/ad_window.md) | `latest."titlelogic"` |
| `PREDEFINEDCONTEXTVARIABLES` | `varchar` |  | [ADEMPIERE.AD_WINDOW.PREDEFINEDCONTEXTVARIABLES](../../../source/data-model/ad/ad_window.md) | `latest."predefinedcontextvariables"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WINDOW_ID` | unique | primary-key | the source's primary key |
| `AD_WINDOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key WINDOWCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key WINDOWORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `WINDOWTYPE` | accepted values `M` Maintain, `Q` Query Only, `S` Single Record, `T` Transaction | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWINDOW |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADWINDOW |
| `AD_COLOR_ID` | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID" | foreign-key | foreign key ADCOLOR_ADWINDOW |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `ISBETAFUNCTIONALITY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WINDOW') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WINDOW') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_WINDOW_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_WINDOW_ID",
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
    "WINDOWTYPE",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "ENTITYTYPE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_IMAGE_ID",
    "AD_COLOR_ID",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "WINHEIGHT",
    "WINWIDTH",
    case "ISBETAFUNCTIONALITY" when 'Y' then true when 'N' then false end as "ISBETAFUNCTIONALITY",
    "AD_WINDOW_UU",
    "TITLELOGIC",
    "PREDEFINEDCONTEXTVARIABLES",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
