---
title: "ADEMPIERE__C_COUNTRY_TRL"
order: 609
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.599a7b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_COUNTRY_TRL

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COUNTRY_TRL](../../../source/tables/adempiere.c_country_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COUNTRY_TRL` |
| Relation | `silver_ADEMPIERE.C_COUNTRY_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COUNTRY_TRL.sql` |
| Materialized | table |
| Key | C_COUNTRY_ID, AD_LANGUAGE |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_COUNTRY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.C_COUNTRY_TRL.C_COUNTRY_ID](../../../source/tables/adempiere.c_country_trl.md) | `latest."c_country_id"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.C_COUNTRY_TRL.AD_LANGUAGE](../../../source/tables/adempiere.c_country_trl.md) | `latest."ad_language"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.AD_CLIENT_ID](../../../source/tables/adempiere.c_country_trl.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.AD_ORG_ID](../../../source/tables/adempiere.c_country_trl.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.ISACTIVE](../../../source/tables/adempiere.c_country_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.CREATED](../../../source/tables/adempiere.c_country_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.CREATEDBY](../../../source/tables/adempiere.c_country_trl.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.UPDATED](../../../source/tables/adempiere.c_country_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.UPDATEDBY](../../../source/tables/adempiere.c_country_trl.md) | `latest."updatedby"` |
| `ISTRANSLATED` | `boolean` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.ISTRANSLATED](../../../source/tables/adempiere.c_country_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_COUNTRY_TRL.NAME](../../../source/tables/adempiere.c_country_trl.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.DESCRIPTION](../../../source/tables/adempiere.c_country_trl.md) | `latest."description"` |
| `REGIONNAME` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.REGIONNAME](../../../source/tables/adempiere.c_country_trl.md) | `latest."regionname"` |
| `C_COUNTRY_TRL_UU` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.C_COUNTRY_TRL_UU](../../../source/tables/adempiere.c_country_trl.md) | `latest."c_country_trl_uu"` |
| `PLACEHOLDERADDRESS1` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERADDRESS1](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderaddress1"` |
| `PLACEHOLDERADDRESS2` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERADDRESS2](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderaddress2"` |
| `PLACEHOLDERADDRESS3` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERADDRESS3](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderaddress3"` |
| `PLACEHOLDERADDRESS4` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERADDRESS4](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderaddress4"` |
| `PLACEHOLDERADDRESS5` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERADDRESS5](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderaddress5"` |
| `PLACEHOLDERCITY` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERCITY](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholdercity"` |
| `PLACEHOLDERCOMMENTS` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERCOMMENTS](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholdercomments"` |
| `PLACEHOLDERPOSTAL` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERPOSTAL](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderpostal"` |
| `PLACEHOLDERPOSTAL_ADD` | `varchar` |  |  | [ADEMPIERE.C_COUNTRY_TRL.PLACEHOLDERPOSTAL_ADD](../../../source/tables/adempiere.c_country_trl.md) | `latest."placeholderpostal_add"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (C_COUNTRY_ID, AD_LANGUAGE) | primary-key | the source's primary key | — |
| `C_COUNTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key CCOUNTRY_CCOUNTRYTRL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_CCOUNTRYTRL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COUNTRY_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COUNTRY_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COUNTRY_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COUNTRY_ID",
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "NAME",
    "DESCRIPTION",
    "REGIONNAME",
    "C_COUNTRY_TRL_UU",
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
