---
title: "ADEMPIERE__AD_PASSWORDRULE"
order: 295
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1ca8cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PASSWORDRULE

The silver table `silver_ADEMPIERE.AD_PASSWORDRULE` holds the source table `ADEMPIERE.AD_PASSWORDRULE` cleaned and typed for use: 27 column(s) checked by 9 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PASSWORDRULE](../../../source/data-model/ad/ad_passwordrule.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PASSWORDRULE` |
| Relation | `silver_ADEMPIERE.AD_PASSWORDRULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PASSWORDRULE.sql` |
| Materialized | table |
| Key | AD_PASSWORDRULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PASSWORDRULE.AD_CLIENT_ID](../../../source/data-model/ad/ad_passwordrule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PASSWORDRULE.AD_ORG_ID](../../../source/data-model/ad/ad_passwordrule.md) | `latest."ad_org_id"` |
| `AD_PASSWORDRULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PASSWORDRULE.AD_PASSWORDRULE_ID](../../../source/data-model/ad/ad_passwordrule.md) | `latest."ad_passwordrule_id"` |
| `ALPHABETICALCHARACTER` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.ALPHABETICALCHARACTER](../../../source/data-model/ad/ad_passwordrule.md) | `latest."alphabeticalcharacter"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PASSWORDRULE.CREATED](../../../source/data-model/ad/ad_passwordrule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PASSWORDRULE.CREATEDBY](../../../source/data-model/ad/ad_passwordrule.md) | `latest."createdby"` |
| `ISDICTMATCHBACKWARDS` | `boolean` |  | [ADEMPIERE.AD_PASSWORDRULE.ISDICTMATCHBACKWARDS](../../../source/data-model/ad/ad_passwordrule.md) | `CASE latest."isdictmatchbackwards" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DIGITCHARACTER` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.DIGITCHARACTER](../../../source/data-model/ad/ad_passwordrule.md) | `latest."digitcharacter"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PASSWORDRULE.ISACTIVE](../../../source/data-model/ad/ad_passwordrule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LOWERCASECHARACTER` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.LOWERCASECHARACTER](../../../source/data-model/ad/ad_passwordrule.md) | `latest."lowercasecharacter"` |
| `MAXLENGTH` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.MAXLENGTH](../../../source/data-model/ad/ad_passwordrule.md) | `latest."maxlength"` |
| `MINLENGTH` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.MINLENGTH](../../../source/data-model/ad/ad_passwordrule.md) | `latest."minlength"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PASSWORDRULE.NAME](../../../source/data-model/ad/ad_passwordrule.md) | `latest."name"` |
| `NONALPHANUMERICCHARACTER` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.NONALPHANUMERICCHARACTER](../../../source/data-model/ad/ad_passwordrule.md) | `latest."nonalphanumericcharacter"` |
| `NUMERICALSEQUENCE` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.NUMERICALSEQUENCE](../../../source/data-model/ad/ad_passwordrule.md) | `latest."numericalsequence"` |
| `PATHDICTIONARY` | `varchar` |  | [ADEMPIERE.AD_PASSWORDRULE.PATHDICTIONARY](../../../source/data-model/ad/ad_passwordrule.md) | `latest."pathdictionary"` |
| `REPEATCHARACTERREGEX` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.REPEATCHARACTERREGEX](../../../source/data-model/ad/ad_passwordrule.md) | `latest."repeatcharacterregex"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PASSWORDRULE.UPDATED](../../../source/data-model/ad/ad_passwordrule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.UPDATEDBY](../../../source/data-model/ad/ad_passwordrule.md) | `latest."updatedby"` |
| `UPPERCASECHARACTER` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.UPPERCASECHARACTER](../../../source/data-model/ad/ad_passwordrule.md) | `latest."uppercasecharacter"` |
| `ISUSERNAMERULE` | `boolean` |  | [ADEMPIERE.AD_PASSWORDRULE.ISUSERNAMERULE](../../../source/data-model/ad/ad_passwordrule.md) | `CASE latest."isusernamerule" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSINGDICTIONARY` | `boolean` |  | [ADEMPIERE.AD_PASSWORDRULE.ISUSINGDICTIONARY](../../../source/data-model/ad/ad_passwordrule.md) | `CASE latest."isusingdictionary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISWHITESPACE` | `boolean` |  | [ADEMPIERE.AD_PASSWORDRULE.ISWHITESPACE](../../../source/data-model/ad/ad_passwordrule.md) | `CASE latest."iswhitespace" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PASSWORDRULE_UU` | `varchar` |  | [ADEMPIERE.AD_PASSWORDRULE.AD_PASSWORDRULE_UU](../../../source/data-model/ad/ad_passwordrule.md) | `latest."ad_passwordrule_uu"` |
| `ALPHABETICALSEQUENCE` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.ALPHABETICALSEQUENCE](../../../source/data-model/ad/ad_passwordrule.md) | `latest."alphabeticalsequence"` |
| `QWERTYSEQUENCE` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.QWERTYSEQUENCE](../../../source/data-model/ad/ad_passwordrule.md) | `latest."qwertysequence"` |
| `DAYS_REUSE_PASSWORD` | `bigint` |  | [ADEMPIERE.AD_PASSWORDRULE.DAYS_REUSE_PASSWORD](../../../source/data-model/ad/ad_passwordrule.md) | `latest."days_reuse_password"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PASSWORDRULE_ID` | unique | primary-key | the source's primary key |
| `AD_PASSWORDRULE_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PASSWORDRULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PASSWORDRULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PASSWORDRULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_PASSWORDRULE_ID",
    "ALPHABETICALCHARACTER",
    "CREATED",
    "CREATEDBY",
    case "ISDICTMATCHBACKWARDS" when 'Y' then true when 'N' then false end as "ISDICTMATCHBACKWARDS",
    "DIGITCHARACTER",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LOWERCASECHARACTER",
    "MAXLENGTH",
    "MINLENGTH",
    "NAME",
    "NONALPHANUMERICCHARACTER",
    "NUMERICALSEQUENCE",
    "PATHDICTIONARY",
    "REPEATCHARACTERREGEX",
    "UPDATED",
    "UPDATEDBY",
    "UPPERCASECHARACTER",
    case "ISUSERNAMERULE" when 'Y' then true when 'N' then false end as "ISUSERNAMERULE",
    case "ISUSINGDICTIONARY" when 'Y' then true when 'N' then false end as "ISUSINGDICTIONARY",
    case "ISWHITESPACE" when 'Y' then true when 'N' then false end as "ISWHITESPACE",
    "AD_PASSWORDRULE_UU",
    "ALPHABETICALSEQUENCE",
    "QWERTYSEQUENCE",
    "DAYS_REUSE_PASSWORD",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
