---
title: "ADEMPIERE__AD_WORKBENCH"
order: 435
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.544363
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WORKBENCH

The silver table `silver_ADEMPIERE.AD_WORKBENCH` holds the source table `ADEMPIERE.AD_WORKBENCH` cleaned and typed for use: 16 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WORKBENCH` |
| Relation | `silver_ADEMPIERE.AD_WORKBENCH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WORKBENCH.sql` |
| Materialized | table |
| Key | AD_WORKBENCH_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WORKBENCH_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WORKBENCH.AD_WORKBENCH_ID](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_workbench_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCH.AD_CLIENT_ID](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCH.AD_ORG_ID](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WORKBENCH.ISACTIVE](../../../source/data-model/ad/ad_workbench.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WORKBENCH.CREATED](../../../source/data-model/ad/ad_workbench.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCH.CREATEDBY](../../../source/data-model/ad/ad_workbench.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WORKBENCH.UPDATED](../../../source/data-model/ad/ad_workbench.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCH.UPDATEDBY](../../../source/data-model/ad/ad_workbench.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_WORKBENCH.NAME](../../../source/data-model/ad/ad_workbench.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_WORKBENCH.DESCRIPTION](../../../source/data-model/ad/ad_workbench.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_WORKBENCH.HELP](../../../source/data-model/ad/ad_workbench.md) | `latest."help"` |
| `AD_COLUMN_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_WORKBENCH.AD_COLUMN_ID](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_column_id"` |
| `AD_IMAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_WORKBENCH.AD_IMAGE_ID](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_image_id"` |
| `AD_COLOR_ID` | `bigint` | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID" | [ADEMPIERE.AD_WORKBENCH.AD_COLOR_ID](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_color_id"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WORKBENCH.ENTITYTYPE](../../../source/data-model/ad/ad_workbench.md) | `latest."entitytype"` |
| `AD_WORKBENCH_UU` | `varchar` |  | [ADEMPIERE.AD_WORKBENCH.AD_WORKBENCH_UU](../../../source/data-model/ad/ad_workbench.md) | `latest."ad_workbench_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WORKBENCH_ID` | unique | primary-key | the source's primary key |
| `AD_WORKBENCH_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADWORKBENCH |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADWORKBENCH |
| `AD_COLOR_ID` | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID" | foreign-key | foreign key ADCOLOR_ADWORKBENCH |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWORKBENCH |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WORKBENCH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WORKBENCH') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_WORKBENCH_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_WORKBENCH_ID",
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
    "AD_COLUMN_ID",
    "AD_IMAGE_ID",
    "AD_COLOR_ID",
    "ENTITYTYPE",
    "AD_WORKBENCH_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
