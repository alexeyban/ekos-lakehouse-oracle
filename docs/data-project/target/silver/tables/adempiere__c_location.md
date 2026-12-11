---
title: "ADEMPIERE__C_LOCATION"
order: 648
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.004c22
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_LOCATION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_LOCATION](../../../source/tables/adempiere.c_location.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_LOCATION` |
| Relation | `silver_ADEMPIERE.C_LOCATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_LOCATION.sql` |
| Materialized | table |
| Key | C_LOCATION_ID |
| Read by | [gold__category_region_sales](../../../target/gold/marts/category_region_sales.md) |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_LOCATION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../../source/tables/adempiere.c_location.md) | `latest."c_location_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_LOCATION.AD_CLIENT_ID](../../../source/tables/adempiere.c_location.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_LOCATION.AD_ORG_ID](../../../source/tables/adempiere.c_location.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_LOCATION.ISACTIVE](../../../source/tables/adempiere.c_location.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_LOCATION.CREATED](../../../source/tables/adempiere.c_location.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_LOCATION.CREATEDBY](../../../source/tables/adempiere.c_location.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_LOCATION.UPDATED](../../../source/tables/adempiere.c_location.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_LOCATION.UPDATEDBY](../../../source/tables/adempiere.c_location.md) | `latest."updatedby"` |
| `ADDRESS1` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.ADDRESS1](../../../source/tables/adempiere.c_location.md) | `latest."address1"` |
| `ADDRESS2` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.ADDRESS2](../../../source/tables/adempiere.c_location.md) | `latest."address2"` |
| `CITY` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.CITY](../../../source/tables/adempiere.c_location.md) | `latest."city"` |
| `POSTAL` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.POSTAL](../../../source/tables/adempiere.c_location.md) | `latest."postal"` |
| `POSTAL_ADD` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.POSTAL_ADD](../../../source/tables/adempiere.c_location.md) | `latest."postal_add"` |
| `C_COUNTRY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.C_LOCATION.C_COUNTRY_ID](../../../source/tables/adempiere.c_location.md) | `latest."c_country_id"` |
| `C_REGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | [ADEMPIERE.C_LOCATION.C_REGION_ID](../../../source/tables/adempiere.c_location.md) | `latest."c_region_id"` |
| `C_CITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CITY."C_CITY_ID" | [ADEMPIERE.C_LOCATION.C_CITY_ID](../../../source/tables/adempiere.c_location.md) | `latest."c_city_id"` |
| `REGIONNAME` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.REGIONNAME](../../../source/tables/adempiere.c_location.md) | `latest."regionname"` |
| `ADDRESS3` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.ADDRESS3](../../../source/tables/adempiere.c_location.md) | `latest."address3"` |
| `ADDRESS4` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.ADDRESS4](../../../source/tables/adempiere.c_location.md) | `latest."address4"` |
| `C_LOCATION_UU` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.C_LOCATION_UU](../../../source/tables/adempiere.c_location.md) | `latest."c_location_uu"` |
| `VALIDATEADDRESS` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.VALIDATEADDRESS](../../../source/tables/adempiere.c_location.md) | `latest."validateaddress"` |
| `RESULT` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.RESULT](../../../source/tables/adempiere.c_location.md) | `latest."result"` |
| `ISVALID` | `boolean` |  |  | [ADEMPIERE.C_LOCATION.ISVALID](../../../source/tables/adempiere.c_location.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ADDRESSVALIDATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID" | [ADEMPIERE.C_LOCATION.C_ADDRESSVALIDATION_ID](../../../source/tables/adempiere.c_location.md) | `latest."c_addressvalidation_id"` |
| `ADDRESS5` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.ADDRESS5](../../../source/tables/adempiere.c_location.md) | `latest."address5"` |
| `COMMENTS` | `varchar` |  |  | [ADEMPIERE.C_LOCATION.COMMENTS](../../../source/tables/adempiere.c_location.md) | `latest."comments"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_LOCATION_ID` | unique | primary-key | the source's primary key | — |
| `C_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CLOCATION | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CLOCATION | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_COUNTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key C_COUNTRY_LOCATION | — |
| `C_REGION_ID` | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | foreign-key | foreign key C_REGION_LOCATION | — |
| `C_CITY_ID` | relationships → ADEMPIERE__C_CITY."C_CITY_ID" | foreign-key | foreign key CCITY_CLOCATION | — |
| `C_ADDRESSVALIDATION_ID` | relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID" | foreign-key | foreign key CADDRESSVALIDATION_CLOCATION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_LOCATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_LOCATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_LOCATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_LOCATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "ADDRESS1",
    "ADDRESS2",
    "CITY",
    "POSTAL",
    "POSTAL_ADD",
    "C_COUNTRY_ID",
    "C_REGION_ID",
    "C_CITY_ID",
    "REGIONNAME",
    "ADDRESS3",
    "ADDRESS4",
    "C_LOCATION_UU",
    "VALIDATEADDRESS",
    "RESULT",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "C_ADDRESSVALIDATION_ID",
    "ADDRESS5",
    "COMMENTS",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
