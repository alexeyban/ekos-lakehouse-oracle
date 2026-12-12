---
title: "ADEMPIERE__GL_CATEGORY_TRL"
order: 756
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.989ae4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__GL_CATEGORY_TRL

The silver table `silver_ADEMPIERE.GL_CATEGORY_TRL` holds the source table `ADEMPIERE.GL_CATEGORY_TRL` cleaned and typed for use: 13 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_CATEGORY_TRL` |
| Relation | `silver_ADEMPIERE.GL_CATEGORY_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_CATEGORY_TRL.sql` |
| Materialized | table |
| Key | AD_LANGUAGE, GL_CATEGORY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.GL_CATEGORY_TRL.AD_CLIENT_ID](../../../source/data-model/gl/gl_category_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.GL_CATEGORY_TRL.AD_LANGUAGE](../../../source/data-model/gl/gl_category_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_CATEGORY_TRL.AD_ORG_ID](../../../source/data-model/gl/gl_category_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_CATEGORY_TRL.CREATED](../../../source/data-model/gl/gl_category_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.GL_CATEGORY_TRL.CREATEDBY](../../../source/data-model/gl/gl_category_trl.md) | `latest."createdby"` |
| `GL_CATEGORY_ID` | `bigint` | not_null, relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | [ADEMPIERE.GL_CATEGORY_TRL.GL_CATEGORY_ID](../../../source/data-model/gl/gl_category_trl.md) | `latest."gl_category_id"` |
| `GL_CATEGORY_TRL_UU` | `varchar` |  | [ADEMPIERE.GL_CATEGORY_TRL.GL_CATEGORY_TRL_UU](../../../source/data-model/gl/gl_category_trl.md) | `latest."gl_category_trl_uu"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.GL_CATEGORY_TRL.ISACTIVE](../../../source/data-model/gl/gl_category_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.GL_CATEGORY_TRL.ISTRANSLATED](../../../source/data-model/gl/gl_category_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | [ADEMPIERE.GL_CATEGORY_TRL.NAME](../../../source/data-model/gl/gl_category_trl.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.GL_CATEGORY_TRL.UPDATED](../../../source/data-model/gl/gl_category_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.GL_CATEGORY_TRL.UPDATEDBY](../../../source/data-model/gl/gl_category_trl.md) | `latest."updatedby"` |
| `PRINTNAME` | `varchar` |  | [ADEMPIERE.GL_CATEGORY_TRL.PRINTNAME](../../../source/data-model/gl/gl_category_trl.md) | `latest."printname"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_LANGUAGE, GL_CATEGORY_ID) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_GLCATEGORYTRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_GLCATEGORYTRL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_GLCATEGORYTRL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_GLCATEGORYTRL |
| `GL_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL |
| `GL_CATEGORY_ID` | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID" | foreign-key | foreign key GLCATEGORY_GLCATEGORYTRL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_GLCATEGORYTRL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_CATEGORY_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_CATEGORY_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LANGUAGE", "GL_CATEGORY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "GL_CATEGORY_ID",
    "GL_CATEGORY_TRL_UU",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "PRINTNAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
