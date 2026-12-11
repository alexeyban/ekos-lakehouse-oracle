---
title: "ADEMPIERE__C_BPARTNER_LOCATION"
order: 570
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.76f1b8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BPARTNER_LOCATION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BPARTNER_LOCATION](../../../source/tables/adempiere.c_bpartner_location.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BPARTNER_LOCATION` |
| Relation | `silver_ADEMPIERE.C_BPARTNER_LOCATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BPARTNER_LOCATION.sql` |
| Materialized | table |
| Key | C_BPARTNER_LOCATION_ID |
| Read by | [gold__category_region_sales](../../../target/gold/marts/category_region_sales.md) |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."c_bpartner_location_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_BPARTNER_LOCATION.AD_CLIENT_ID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_BPARTNER_LOCATION.AD_ORG_ID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.ISACTIVE](../../../source/tables/adempiere.c_bpartner_location.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.CREATED](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.CREATEDBY](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.UPDATED](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.UPDATEDBY](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.NAME](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."name"` |
| `ISBILLTO` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.ISBILLTO](../../../source/tables/adempiere.c_bpartner_location.md) | `CASE latest."isbillto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHIPTO` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.ISSHIPTO](../../../source/tables/adempiere.c_bpartner_location.md) | `CASE latest."isshipto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAYFROM` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.ISPAYFROM](../../../source/tables/adempiere.c_bpartner_location.md) | `CASE latest."ispayfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISREMITTO` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.ISREMITTO](../../../source/tables/adempiere.c_bpartner_location.md) | `CASE latest."isremitto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PHONE` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.PHONE](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."phone"` |
| `PHONE2` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.PHONE2](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."phone2"` |
| `FAX` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.FAX](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."fax"` |
| `ISDN` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.ISDN](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."isdn"` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.C_BPARTNER_LOCATION.C_SALESREGION_ID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."c_salesregion_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_ID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."c_bpartner_id"` |
| `C_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.C_BPARTNER_LOCATION.C_LOCATION_ID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."c_location_id"` |
| `C_BPARTNER_LOCATION_UU` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_UU](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."c_bpartner_location_uu"` |
| `CUSTOMERADDRESSID` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.CUSTOMERADDRESSID](../../../source/tables/adempiere.c_bpartner_location.md) | `latest."customeraddressid"` |
| `ISPRESERVECUSTOMNAME` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER_LOCATION.ISPRESERVECUSTOMNAME](../../../source/tables/adempiere.c_bpartner_location.md) | `CASE latest."ispreservecustomname" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BPARTNER_LOCATION_ID` | unique | primary-key | the source's primary key | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_BUSPARTNER_LOCATIONCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_BUSPARTNER_LOCATIONORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISBILLTO` | not_null | not-null | the source column is NOT NULL | — |
| `ISSHIPTO` | not_null | not-null | the source column is NOT NULL | — |
| `ISPAYFROM` | not_null | not-null | the source column is NOT NULL | — |
| `ISREMITTO` | not_null | not-null | the source column is NOT NULL | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_BPARTNERLOCATION | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBPLOCATION | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_CBPLOCATION | — |
| `ISPRESERVECUSTOMNAME` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BPARTNER_LOCATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BPARTNER_LOCATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BPARTNER_LOCATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BPARTNER_LOCATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    case "ISBILLTO" when 'Y' then true when 'N' then false end as "ISBILLTO",
    case "ISSHIPTO" when 'Y' then true when 'N' then false end as "ISSHIPTO",
    case "ISPAYFROM" when 'Y' then true when 'N' then false end as "ISPAYFROM",
    case "ISREMITTO" when 'Y' then true when 'N' then false end as "ISREMITTO",
    "PHONE",
    "PHONE2",
    "FAX",
    "ISDN",
    "C_SALESREGION_ID",
    "C_BPARTNER_ID",
    "C_LOCATION_ID",
    "C_BPARTNER_LOCATION_UU",
    "CUSTOMERADDRESSID",
    case "ISPRESERVECUSTOMNAME" when 'Y' then true when 'N' then false end as "ISPRESERVECUSTOMNAME",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
