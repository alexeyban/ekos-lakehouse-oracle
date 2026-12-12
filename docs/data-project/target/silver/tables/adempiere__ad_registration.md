---
title: "ADEMPIERE__AD_REGISTRATION"
order: 332
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fa7648
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REGISTRATION

The silver table `silver_ADEMPIERE.AD_REGISTRATION` holds the source table `ADEMPIERE.AD_REGISTRATION` cleaned and typed for use: 26 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

System Registration (Singeton)

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REGISTRATION](../../../source/data-model/ad/ad_registration.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REGISTRATION` |
| Relation | `silver_ADEMPIERE.AD_REGISTRATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REGISTRATION.sql` |
| Materialized | table |
| Key | AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REGISTRATION_ID` | `bigint` | not_null | [ADEMPIERE.AD_REGISTRATION.AD_REGISTRATION_ID](../../../source/data-model/ad/ad_registration.md) | `latest."ad_registration_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_REGISTRATION.AD_CLIENT_ID](../../../source/data-model/ad/ad_registration.md) | `latest."ad_client_id"` |
| `AD_SYSTEM_ID` | `bigint` | not_null | [ADEMPIERE.AD_REGISTRATION.AD_SYSTEM_ID](../../../source/data-model/ad/ad_registration.md) | `latest."ad_system_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_REGISTRATION.AD_ORG_ID](../../../source/data-model/ad/ad_registration.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REGISTRATION.ISACTIVE](../../../source/data-model/ad/ad_registration.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REGISTRATION.CREATED](../../../source/data-model/ad/ad_registration.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REGISTRATION.CREATEDBY](../../../source/data-model/ad/ad_registration.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REGISTRATION.UPDATED](../../../source/data-model/ad/ad_registration.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REGISTRATION.UPDATEDBY](../../../source/data-model/ad/ad_registration.md) | `latest."updatedby"` |
| `ISREGISTERED` | `boolean` | not_null | [ADEMPIERE.AD_REGISTRATION.ISREGISTERED](../../../source/data-model/ad/ad_registration.md) | `CASE latest."isregistered" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_REGISTRATION.RECORD_ID](../../../source/data-model/ad/ad_registration.md) | `latest."record_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_REGISTRATION.DESCRIPTION](../../../source/data-model/ad/ad_registration.md) | `latest."description"` |
| `C_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.AD_REGISTRATION.C_LOCATION_ID](../../../source/data-model/ad/ad_registration.md) | `latest."c_location_id"` |
| `ISINPRODUCTION` | `boolean` | not_null | [ADEMPIERE.AD_REGISTRATION.ISINPRODUCTION](../../../source/data-model/ad/ad_registration.md) | `CASE latest."isinproduction" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `STARTPRODUCTIONDATE` | `timestamp(6)` |  | [ADEMPIERE.AD_REGISTRATION.STARTPRODUCTIONDATE](../../../source/data-model/ad/ad_registration.md) | `latest."startproductiondate"` |
| `ISALLOWPUBLISH` | `boolean` | not_null | [ADEMPIERE.AD_REGISTRATION.ISALLOWPUBLISH](../../../source/data-model/ad/ad_registration.md) | `CASE latest."isallowpublish" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWSTATISTICS` | `boolean` | not_null | [ADEMPIERE.AD_REGISTRATION.ISALLOWSTATISTICS](../../../source/data-model/ad/ad_registration.md) | `CASE latest."isallowstatistics" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PLATFORMINFO` | `varchar` |  | [ADEMPIERE.AD_REGISTRATION.PLATFORMINFO](../../../source/data-model/ad/ad_registration.md) | `latest."platforminfo"` |
| `INDUSTRYINFO` | `varchar` |  | [ADEMPIERE.AD_REGISTRATION.INDUSTRYINFO](../../../source/data-model/ad/ad_registration.md) | `latest."industryinfo"` |
| `SALESVOLUME` | `bigint` |  | [ADEMPIERE.AD_REGISTRATION.SALESVOLUME](../../../source/data-model/ad/ad_registration.md) | `latest."salesvolume"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.AD_REGISTRATION.C_CURRENCY_ID](../../../source/data-model/ad/ad_registration.md) | `latest."c_currency_id"` |
| `NUMBEREMPLOYEES` | `bigint` |  | [ADEMPIERE.AD_REGISTRATION.NUMBEREMPLOYEES](../../../source/data-model/ad/ad_registration.md) | `latest."numberemployees"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_REGISTRATION.PROCESSING](../../../source/data-model/ad/ad_registration.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REMOTE_HOST` | `varchar` |  | [ADEMPIERE.AD_REGISTRATION.REMOTE_HOST](../../../source/data-model/ad/ad_registration.md) | `latest."remote_host"` |
| `REMOTE_ADDR` | `varchar` |  | [ADEMPIERE.AD_REGISTRATION.REMOTE_ADDR](../../../source/data-model/ad/ad_registration.md) | `latest."remote_addr"` |
| `AD_REGISTRATION_UU` | `varchar` |  | [ADEMPIERE.AD_REGISTRATION.AD_REGISTRATION_UU](../../../source/data-model/ad/ad_registration.md) | `latest."ad_registration_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID) | primary-key | the source's primary key |
| `AD_REGISTRATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_SYSTEM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISREGISTERED` | not_null | not-null | the source column is NOT NULL |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_ADREGISTRATION |
| `ISINPRODUCTION` | not_null | not-null | the source column is NOT NULL |
| `ISALLOWPUBLISH` | not_null | not-null | the source column is NOT NULL |
| `ISALLOWSTATISTICS` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_ADREGISTRATION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REGISTRATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REGISTRATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REGISTRATION_ID", "AD_CLIENT_ID", "AD_SYSTEM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REGISTRATION_ID",
    "AD_CLIENT_ID",
    "AD_SYSTEM_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISREGISTERED" when 'Y' then true when 'N' then false end as "ISREGISTERED",
    "RECORD_ID",
    "DESCRIPTION",
    "C_LOCATION_ID",
    case "ISINPRODUCTION" when 'Y' then true when 'N' then false end as "ISINPRODUCTION",
    "STARTPRODUCTIONDATE",
    case "ISALLOWPUBLISH" when 'Y' then true when 'N' then false end as "ISALLOWPUBLISH",
    case "ISALLOWSTATISTICS" when 'Y' then true when 'N' then false end as "ISALLOWSTATISTICS",
    "PLATFORMINFO",
    "INDUSTRYINFO",
    "SALESVOLUME",
    "C_CURRENCY_ID",
    "NUMBEREMPLOYEES",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "REMOTE_HOST",
    "REMOTE_ADDR",
    "AD_REGISTRATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
