---
title: "ADEMPIERE__EXP_FORMATLINE"
order: 746
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c82e89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__EXP_FORMATLINE

The silver table `silver_ADEMPIERE.EXP_FORMATLINE` holds the source table `ADEMPIERE.EXP_FORMATLINE` cleaned and typed for use: 21 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.EXP_FORMATLINE](../../../source/data-model/exp/exp_formatline.md) |
| Bronze | `bronze_idem_ADEMPIERE.EXP_FORMATLINE` |
| Relation | `silver_ADEMPIERE.EXP_FORMATLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__EXP_FORMATLINE.sql` |
| Materialized | table |
| Key | EXP_FORMATLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `EXP_FORMATLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.EXP_FORMATLINE.EXP_FORMATLINE_ID](../../../source/data-model/exp/exp_formatline.md) | `latest."exp_formatline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.EXP_FORMATLINE.AD_CLIENT_ID](../../../source/data-model/exp/exp_formatline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.EXP_FORMATLINE.AD_ORG_ID](../../../source/data-model/exp/exp_formatline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.EXP_FORMATLINE.ISACTIVE](../../../source/data-model/exp/exp_formatline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.EXP_FORMATLINE.CREATED](../../../source/data-model/exp/exp_formatline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.EXP_FORMATLINE.CREATEDBY](../../../source/data-model/exp/exp_formatline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.EXP_FORMATLINE.UPDATED](../../../source/data-model/exp/exp_formatline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.EXP_FORMATLINE.UPDATEDBY](../../../source/data-model/exp/exp_formatline.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.EXP_FORMATLINE.VALUE](../../../source/data-model/exp/exp_formatline.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.EXP_FORMATLINE.NAME](../../../source/data-model/exp/exp_formatline.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.EXP_FORMATLINE.DESCRIPTION](../../../source/data-model/exp/exp_formatline.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.EXP_FORMATLINE.HELP](../../../source/data-model/exp/exp_formatline.md) | `latest."help"` |
| `EXP_FORMAT_ID` | `bigint` | relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID" | [ADEMPIERE.EXP_FORMATLINE.EXP_FORMAT_ID](../../../source/data-model/exp/exp_formatline.md) | `latest."exp_format_id"` |
| `POSITION` | `bigint` |  | [ADEMPIERE.EXP_FORMATLINE.POSITION](../../../source/data-model/exp/exp_formatline.md) | `latest."position"` |
| `ISMANDATORY` | `boolean` |  | [ADEMPIERE.EXP_FORMATLINE.ISMANDATORY](../../../source/data-model/exp/exp_formatline.md) | `CASE latest."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TYPE` | `varchar` | not_null, accepted values `A` XML Attribute, `E` XML Element, `M` Embedded EXP Format, `R` Referenced EXP Format | [ADEMPIERE.EXP_FORMATLINE.TYPE](../../../source/data-model/exp/exp_formatline.md) | `latest."type"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.EXP_FORMATLINE.AD_COLUMN_ID](../../../source/data-model/exp/exp_formatline.md) | `latest."ad_column_id"` |
| `EXP_EMBEDDEDFORMAT_ID` | `bigint` | relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID" | [ADEMPIERE.EXP_FORMATLINE.EXP_EMBEDDEDFORMAT_ID](../../../source/data-model/exp/exp_formatline.md) | `latest."exp_embeddedformat_id"` |
| `ISPARTUNIQUEINDEX` | `boolean` |  | [ADEMPIERE.EXP_FORMATLINE.ISPARTUNIQUEINDEX](../../../source/data-model/exp/exp_formatline.md) | `CASE latest."ispartuniqueindex" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEFORMAT` | `varchar` |  | [ADEMPIERE.EXP_FORMATLINE.DATEFORMAT](../../../source/data-model/exp/exp_formatline.md) | `latest."dateformat"` |
| `EXP_FORMATLINE_UU` | `varchar` |  | [ADEMPIERE.EXP_FORMATLINE.EXP_FORMATLINE_UU](../../../source/data-model/exp/exp_formatline.md) | `latest."exp_formatline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `EXP_FORMATLINE_ID` | unique | primary-key | the source's primary key |
| `EXP_FORMATLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `EXP_FORMAT_ID` | relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID" | foreign-key | foreign key EXPFORMAT_EXPFORMATLINE |
| `TYPE` | not_null | not-null | the source column is NOT NULL |
| `TYPE` | accepted values `A` XML Attribute, `E` XML Element, `M` Embedded EXP Format, `R` Referenced EXP Format | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_EXPFORMATLINE |
| `EXP_EMBEDDEDFORMAT_ID` | relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID" | foreign-key | foreign key EXPEMBEDDEDFORMAT_EXPFORMATLIN |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='EXP_FORMATLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'EXP_FORMATLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "EXP_FORMATLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "EXP_FORMATLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "EXP_FORMAT_ID",
    "POSITION",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    "TYPE",
    "AD_COLUMN_ID",
    "EXP_EMBEDDEDFORMAT_ID",
    case "ISPARTUNIQUEINDEX" when 'Y' then true when 'N' then false end as "ISPARTUNIQUEINDEX",
    "DATEFORMAT",
    "EXP_FORMATLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
