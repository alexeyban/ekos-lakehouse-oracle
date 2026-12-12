---
title: "ADEMPIERE__GL_JOURNALGENERATORSOURCE"
order: 765
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.79e3e2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__GL_JOURNALGENERATORSOURCE

The silver table `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE` holds the source table `ADEMPIERE.GL_JOURNALGENERATORSOURCE` cleaned and typed for use: 15 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_JOURNALGENERATORSOURCE](../../../source/data-model/gl/gl_journalgeneratorsource.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORSOURCE` |
| Relation | `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_JOURNALGENERATORSOURCE.sql` |
| Materialized | table |
| Key | GL_JOURNALGENERATORSOURCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `GL_JOURNALGENERATORSOURCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.GL_JOURNALGENERATORSOURCE_ID](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."gl_journalgeneratorsource_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.AD_CLIENT_ID](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.AD_ORG_ID](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.CREATED](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.CREATEDBY](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."createdby"` |
| `HELP` | `varchar` |  | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.HELP](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.ISACTIVE](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.UPDATED](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.UPDATEDBY](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."updatedby"` |
| `GL_JOURNALGENERATORLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__GL_JOURNALGENERATORLINE."GL_JOURNALGENERATORLINE_ID" | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.GL_JOURNALGENERATORLINE_ID](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."gl_journalgeneratorline_id"` |
| `C_ELEMENTVALUE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.C_ELEMENTVALUE_ID](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."c_elementvalue_id"` |
| `AMTMULTIPLIER` | `decimal(38,0)` | not_null | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.AMTMULTIPLIER](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."amtmultiplier"` |
| `ROUNDFACTOR` | `bigint` |  | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.ROUNDFACTOR](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."roundfactor"` |
| `GL_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.GL_CATEGORY_ID](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."gl_category_id"` |
| `GL_JOURNALGENERATORSOURCE_UU` | `varchar` |  | [ADEMPIERE.GL_JOURNALGENERATORSOURCE.GL_JOURNALGENERATORSOURCE_UU](../../../source/data-model/gl/gl_journalgeneratorsource.md) | `latest."gl_journalgeneratorsource_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `GL_JOURNALGENERATORSOURCE_ID` | unique | primary-key | the source's primary key |
| `GL_JOURNALGENERATORSOURCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `GL_JOURNALGENERATORLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `GL_JOURNALGENERATORLINE_ID` | relationships → ADEMPIERE__GL_JOURNALGENERATORLINE."GL_JOURNALGENERATORLINE_ID" | foreign-key | foreign key QSSJOURNALGENERATORLINE_QSSJOU |
| `C_ELEMENTVALUE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ELEMENTVALUE_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUE_QSSJOURNALGENERA |
| `AMTMULTIPLIER` | not_null | not-null | the source column is NOT NULL |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_GLJOURNALGENERATORS |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_JOURNALGENERATORSOURCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_JOURNALGENERATORSOURCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "GL_JOURNALGENERATORSOURCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "GL_JOURNALGENERATORSOURCE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "GL_JOURNALGENERATORLINE_ID",
    "C_ELEMENTVALUE_ID",
    "AMTMULTIPLIER",
    "ROUNDFACTOR",
    "GL_CATEGORY_ID",
    "GL_JOURNALGENERATORSOURCE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
