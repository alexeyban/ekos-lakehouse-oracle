---
title: "ADEMPIERE__C_COUNTRYGROUPCOUNTRY"
order: 607
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a5145a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_COUNTRYGROUPCOUNTRY

The silver table `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` holds the source table `ADEMPIERE.C_COUNTRYGROUPCOUNTRY` cleaned and typed for use: 13 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../../../source/data-model/c/c_countrygroupcountry.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` |
| Relation | `silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COUNTRYGROUPCOUNTRY.sql` |
| Materialized | table |
| Key | C_COUNTRYGROUPCOUNTRY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.AD_CLIENT_ID](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.AD_ORG_ID](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."ad_org_id"` |
| `C_COUNTRYGROUPCOUNTRY_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.C_COUNTRYGROUPCOUNTRY_ID](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."c_countrygroupcountry_id"` |
| `C_COUNTRYGROUPCOUNTRY_UU` | `varchar` |  | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.C_COUNTRYGROUPCOUNTRY_UU](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."c_countrygroupcountry_uu"` |
| `C_COUNTRYGROUP_ID` | `bigint` | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID" | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.C_COUNTRYGROUP_ID](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."c_countrygroup_id"` |
| `C_COUNTRY_ID` | `bigint` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.C_COUNTRY_ID](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."c_country_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.CREATED](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.CREATEDBY](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."createdby"` |
| `DATEFROM` | `timestamp(6)` |  | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.DATEFROM](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."datefrom"` |
| `DATETO` | `timestamp(6)` |  | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.DATETO](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."dateto"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.ISACTIVE](../../../source/data-model/c/c_countrygroupcountry.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.UPDATED](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY.UPDATEDBY](../../../source/data-model/c/c_countrygroupcountry.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CCOUNTRYGROUPCOUNTRY |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CCOUNTRYGROUPCOUNTRY |
| `C_COUNTRYGROUPCOUNTRY_ID` | unique | primary-key | the source's primary key |
| `C_COUNTRYGROUPCOUNTRY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_COUNTRYGROUP_ID` | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID" | foreign-key | foreign key CCOUNTRYGROUP_CCOUNTRYGROUPCOU |
| `C_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key CCOUNTRY_CCOUNTRYGROUPCOUNTRY |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CCOUNTRYGROUPCOUNTRY |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CCOUNTRYGROUPCOUNTRY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COUNTRYGROUPCOUNTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COUNTRYGROUPCOUNTRY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COUNTRYGROUPCOUNTRY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_COUNTRYGROUPCOUNTRY_ID",
    "C_COUNTRYGROUPCOUNTRY_UU",
    "C_COUNTRYGROUP_ID",
    "C_COUNTRY_ID",
    "CREATED",
    "CREATEDBY",
    "DATEFROM",
    "DATETO",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
