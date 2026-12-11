---
title: "ADEMPIERE__C_COUNTRY"
order: 605
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5c17df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_COUNTRY

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COUNTRY](../../../source/tables/adempiere.c_country.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COUNTRY` |
| Relation | `silver_ADEMPIERE.C_COUNTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COUNTRY.sql` |
| Materialized | table |
| Key | C_COUNTRY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_COUNTRY_ID` | `bigint` |  | unique, not_null, relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../../source/tables/adempiere.c_country.md) | `latest."c_country_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_COUNTRY.AD_CLIENT_ID](../../../source/tables/adempiere.c_country.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_COUNTRY.AD_ORG_ID](../../../source/tables/adempiere.c_country.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY.ISACTIVE](../../../source/tables/adempiere.c_country.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COUNTRY.CREATED](../../../source/tables/adempiere.c_country.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COUNTRY.CREATEDBY](../../../source/tables/adempiere.c_country.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COUNTRY.UPDATED](../../../source/tables/adempiere.c_country.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COUNTRY.UPDATEDBY](../../../source/tables/adempiere.c_country.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_COUNTRY.NAME](../../../source/tables/adempiere.c_country.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.DESCRIPTION](../../../source/tables/adempiere.c_country.md) | `latest."description"` |
| `COUNTRYCODE` | `varchar` | ISO 3166 2Character code | not_null | [ADEMPIERE.C_COUNTRY.COUNTRYCODE](../../../source/tables/adempiere.c_country.md) | `latest."countrycode"` |
| `HASREGION` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY.HASREGION](../../../source/tables/adempiere.c_country.md) | `CASE latest."hasregion" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REGIONNAME` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.REGIONNAME](../../../source/tables/adempiere.c_country.md) | `latest."regionname"` |
| `EXPRESSIONPHONE` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.EXPRESSIONPHONE](../../../source/tables/adempiere.c_country.md) | `latest."expressionphone"` |
| `DISPLAYSEQUENCE` | `varchar` |  | not_null | [ADEMPIERE.C_COUNTRY.DISPLAYSEQUENCE](../../../source/tables/adempiere.c_country.md) | `latest."displaysequence"` |
| `EXPRESSIONPOSTAL` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.EXPRESSIONPOSTAL](../../../source/tables/adempiere.c_country.md) | `latest."expressionpostal"` |
| `HASPOSTAL_ADD` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY.HASPOSTAL_ADD](../../../source/tables/adempiere.c_country.md) | `CASE latest."haspostal_add" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EXPRESSIONPOSTAL_ADD` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.EXPRESSIONPOSTAL_ADD](../../../source/tables/adempiere.c_country.md) | `latest."expressionpostal_add"` |
| `AD_LANGUAGE` | `varchar` |  | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.C_COUNTRY.AD_LANGUAGE](../../../source/tables/adempiere.c_country.md) | `latest."ad_language"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_COUNTRY.C_CURRENCY_ID](../../../source/tables/adempiere.c_country.md) | `latest."c_currency_id"` |
| `DISPLAYSEQUENCELOCAL` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.DISPLAYSEQUENCELOCAL](../../../source/tables/adempiere.c_country.md) | `latest."displaysequencelocal"` |
| `ISADDRESSLINESREVERSE` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY.ISADDRESSLINESREVERSE](../../../source/tables/adempiere.c_country.md) | `CASE latest."isaddresslinesreverse" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISADDRESSLINESLOCALREVERSE` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY.ISADDRESSLINESLOCALREVERSE](../../../source/tables/adempiere.c_country.md) | `CASE latest."isaddresslineslocalreverse" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EXPRESSIONBANKROUTINGNO` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.EXPRESSIONBANKROUTINGNO](../../../source/tables/adempiere.c_country.md) | `latest."expressionbankroutingno"` |
| `EXPRESSIONBANKACCOUNTNO` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.EXPRESSIONBANKACCOUNTNO](../../../source/tables/adempiere.c_country.md) | `latest."expressionbankaccountno"` |
| `MEDIASIZE` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.MEDIASIZE](../../../source/tables/adempiere.c_country.md) | `latest."mediasize"` |
| `ISPOSTCODELOOKUP` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY.ISPOSTCODELOOKUP](../../../source/tables/adempiere.c_country.md) | `CASE latest."ispostcodelookup" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LOOKUPCLASSNAME` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.LOOKUPCLASSNAME](../../../source/tables/adempiere.c_country.md) | `latest."lookupclassname"` |
| `LOOKUPCLIENTID` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.LOOKUPCLIENTID](../../../source/tables/adempiere.c_country.md) | `latest."lookupclientid"` |
| `LOOKUPPASSWORD` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.LOOKUPPASSWORD](../../../source/tables/adempiere.c_country.md) | `latest."lookuppassword"` |
| `LOOKUPURL` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.LOOKUPURL](../../../source/tables/adempiere.c_country.md) | `latest."lookupurl"` |
| `ALLOWCITIESOUTOFLIST` | `boolean` |  |  | [ADEMPIERE.C_COUNTRY.ALLOWCITIESOUTOFLIST](../../../source/tables/adempiere.c_country.md) | `CASE latest."allowcitiesoutoflist" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CAPTURESEQUENCE` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.CAPTURESEQUENCE](../../../source/tables/adempiere.c_country.md) | `latest."capturesequence"` |
| `C_COUNTRY_UU` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.C_COUNTRY_UU](../../../source/tables/adempiere.c_country.md) | `latest."c_country_uu"` |
| `PLACEHOLDERADDRESS1` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERADDRESS1](../../../source/tables/adempiere.c_country.md) | `latest."placeholderaddress1"` |
| `PLACEHOLDERADDRESS2` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERADDRESS2](../../../source/tables/adempiere.c_country.md) | `latest."placeholderaddress2"` |
| `PLACEHOLDERADDRESS3` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERADDRESS3](../../../source/tables/adempiere.c_country.md) | `latest."placeholderaddress3"` |
| `PLACEHOLDERADDRESS4` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERADDRESS4](../../../source/tables/adempiere.c_country.md) | `latest."placeholderaddress4"` |
| `PLACEHOLDERADDRESS5` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERADDRESS5](../../../source/tables/adempiere.c_country.md) | `latest."placeholderaddress5"` |
| `PLACEHOLDERCITY` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERCITY](../../../source/tables/adempiere.c_country.md) | `latest."placeholdercity"` |
| `PLACEHOLDERCOMMENTS` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERCOMMENTS](../../../source/tables/adempiere.c_country.md) | `latest."placeholdercomments"` |
| `PLACEHOLDERPOSTAL` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERPOSTAL](../../../source/tables/adempiere.c_country.md) | `latest."placeholderpostal"` |
| `PLACEHOLDERPOSTAL_ADD` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY.PLACEHOLDERPOSTAL_ADD](../../../source/tables/adempiere.c_country.md) | `latest."placeholderpostal_add"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_COUNTRY_ID` | unique | primary-key | the source's primary key | — |
| `C_COUNTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key CCOUNTRY_CCOUNTRY | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_COUNTRYCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_COUNTRYORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `COUNTRYCODE` | not_null | not-null | the source column is NOT NULL | — |
| `HASREGION` | not_null | not-null | the source column is NOT NULL | — |
| `DISPLAYSEQUENCE` | not_null | not-null | the source column is NOT NULL | — |
| `HASPOSTAL_ADD` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_CCOUNTRY | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CCOUNTRY | — |
| `ISADDRESSLINESREVERSE` | not_null | not-null | the source column is NOT NULL | — |
| `ISADDRESSLINESLOCALREVERSE` | not_null | not-null | the source column is NOT NULL | — |
| `ISPOSTCODELOOKUP` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COUNTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COUNTRY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COUNTRY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COUNTRY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "COUNTRYCODE",
    case "HASREGION" when 'Y' then true when 'N' then false end as "HASREGION",
    "REGIONNAME",
    "EXPRESSIONPHONE",
    "DISPLAYSEQUENCE",
    "EXPRESSIONPOSTAL",
    case "HASPOSTAL_ADD" when 'Y' then true when 'N' then false end as "HASPOSTAL_ADD",
    "EXPRESSIONPOSTAL_ADD",
    "AD_LANGUAGE",
    "C_CURRENCY_ID",
    "DISPLAYSEQUENCELOCAL",
    case "ISADDRESSLINESREVERSE" when 'Y' then true when 'N' then false end as "ISADDRESSLINESREVERSE",
    case "ISADDRESSLINESLOCALREVERSE" when 'Y' then true when 'N' then false end as "ISADDRESSLINESLOCALREVERSE",
    "EXPRESSIONBANKROUTINGNO",
    "EXPRESSIONBANKACCOUNTNO",
    "MEDIASIZE",
    case "ISPOSTCODELOOKUP" when 'Y' then true when 'N' then false end as "ISPOSTCODELOOKUP",
    "LOOKUPCLASSNAME",
    "LOOKUPCLIENTID",
    "LOOKUPPASSWORD",
    "LOOKUPURL",
    case "ALLOWCITIESOUTOFLIST" when 'Y' then true when 'N' then false end as "ALLOWCITIESOUTOFLIST",
    "CAPTURESEQUENCE",
    "C_COUNTRY_UU",
    "PLACEHOLDERADDRESS1",
    "PLACEHOLDERADDRESS2",
    "PLACEHOLDERADDRESS3",
    "PLACEHOLDERADDRESS4",
    "PLACEHOLDERADDRESS5",
    "PLACEHOLDERCITY",
    "PLACEHOLDERCOMMENTS",
    "PLACEHOLDERPOSTAL",
    "PLACEHOLDERPOSTAL_ADD",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
