---
title: "ADEMPIERE__AD_LANGUAGE"
order: 271
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.43734f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_LANGUAGE

The silver table `silver_ADEMPIERE.AD_LANGUAGE` holds the source table `ADEMPIERE.AD_LANGUAGE` cleaned and typed for use: 22 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_LANGUAGE` |
| Relation | `silver_ADEMPIERE.AD_LANGUAGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_LANGUAGE.sql` |
| Materialized | table |
| Key | AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_LANGUAGE` | `varchar` | unique, not_null | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | `latest."ad_language"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_LANGUAGE.AD_CLIENT_ID](../../../source/data-model/ad/ad_language.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_LANGUAGE.AD_ORG_ID](../../../source/data-model/ad/ad_language.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_LANGUAGE.ISACTIVE](../../../source/data-model/ad/ad_language.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_LANGUAGE.CREATED](../../../source/data-model/ad/ad_language.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_LANGUAGE.CREATEDBY](../../../source/data-model/ad/ad_language.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_LANGUAGE.UPDATED](../../../source/data-model/ad/ad_language.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_LANGUAGE.UPDATEDBY](../../../source/data-model/ad/ad_language.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_LANGUAGE.NAME](../../../source/data-model/ad/ad_language.md) | `latest."name"` |
| `LANGUAGEISO` | `varchar` |  | [ADEMPIERE.AD_LANGUAGE.LANGUAGEISO](../../../source/data-model/ad/ad_language.md) | `latest."languageiso"` |
| `COUNTRYCODE` | `varchar` |  | [ADEMPIERE.AD_LANGUAGE.COUNTRYCODE](../../../source/data-model/ad/ad_language.md) | `latest."countrycode"` |
| `ISBASELANGUAGE` | `boolean` | not_null | [ADEMPIERE.AD_LANGUAGE.ISBASELANGUAGE](../../../source/data-model/ad/ad_language.md) | `CASE latest."isbaselanguage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSYSTEMLANGUAGE` | `boolean` | not_null | [ADEMPIERE.AD_LANGUAGE.ISSYSTEMLANGUAGE](../../../source/data-model/ad/ad_language.md) | `CASE latest."issystemlanguage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_LANGUAGE.PROCESSING](../../../source/data-model/ad/ad_language.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_LANGUAGE_ID` | `bigint` | not_null | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE_ID](../../../source/data-model/ad/ad_language.md) | `latest."ad_language_id"` |
| `ISDECIMALPOINT` | `boolean` |  | [ADEMPIERE.AD_LANGUAGE.ISDECIMALPOINT](../../../source/data-model/ad/ad_language.md) | `CASE latest."isdecimalpoint" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEPATTERN` | `varchar` |  | [ADEMPIERE.AD_LANGUAGE.DATEPATTERN](../../../source/data-model/ad/ad_language.md) | `latest."datepattern"` |
| `TIMEPATTERN` | `varchar` |  | [ADEMPIERE.AD_LANGUAGE.TIMEPATTERN](../../../source/data-model/ad/ad_language.md) | `latest."timepattern"` |
| `AD_LANGUAGE_UU` | `varchar` |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE_UU](../../../source/data-model/ad/ad_language.md) | `latest."ad_language_uu"` |
| `ISLOGINLOCALE` | `boolean` |  | [ADEMPIERE.AD_LANGUAGE.ISLOGINLOCALE](../../../source/data-model/ad/ad_language.md) | `CASE latest."isloginlocale" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PRINTPAPER_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID" | [ADEMPIERE.AD_LANGUAGE.AD_PRINTPAPER_ID](../../../source/data-model/ad/ad_language.md) | `latest."ad_printpaper_id"` |
| `PRINTNAME` | `varchar` | not_null | [ADEMPIERE.AD_LANGUAGE.PRINTNAME](../../../source/data-model/ad/ad_language.md) | `latest."printname"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_LANGUAGE` | unique | primary-key | the source's primary key |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key LANGUAGECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key LANGUAGEORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISBASELANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `ISSYSTEMLANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTPAPER_ID` | relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID" | foreign-key | foreign key ADPRINTPAPER_ADLANGUAGE |
| `PRINTNAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_LANGUAGE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_LANGUAGE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "LANGUAGEISO",
    "COUNTRYCODE",
    case "ISBASELANGUAGE" when 'Y' then true when 'N' then false end as "ISBASELANGUAGE",
    case "ISSYSTEMLANGUAGE" when 'Y' then true when 'N' then false end as "ISSYSTEMLANGUAGE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_LANGUAGE_ID",
    case "ISDECIMALPOINT" when 'Y' then true when 'N' then false end as "ISDECIMALPOINT",
    "DATEPATTERN",
    "TIMEPATTERN",
    "AD_LANGUAGE_UU",
    case "ISLOGINLOCALE" when 'Y' then true when 'N' then false end as "ISLOGINLOCALE",
    "AD_PRINTPAPER_ID",
    "PRINTNAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
