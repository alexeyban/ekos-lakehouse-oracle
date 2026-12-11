---
title: "ADEMPIERE__A_REGISTRATION"
order: 494
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.518e71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_REGISTRATION

|  |  |
|---|---|
| Source | [ADEMPIERE.A_REGISTRATION](../../../source/tables/adempiere.a_registration.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_REGISTRATION` |
| Relation | `silver_ADEMPIERE.A_REGISTRATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_REGISTRATION.sql` |
| Materialized | table |
| Key | A_REGISTRATION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_REGISTRATION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_REGISTRATION.A_REGISTRATION_ID](../../../source/tables/adempiere.a_registration.md) | `latest."a_registration_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_REGISTRATION.AD_CLIENT_ID](../../../source/tables/adempiere.a_registration.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_REGISTRATION.AD_ORG_ID](../../../source/tables/adempiere.a_registration.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_REGISTRATION.ISACTIVE](../../../source/tables/adempiere.a_registration.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_REGISTRATION.CREATED](../../../source/tables/adempiere.a_registration.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_REGISTRATION.CREATEDBY](../../../source/tables/adempiere.a_registration.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_REGISTRATION.UPDATED](../../../source/tables/adempiere.a_registration.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_REGISTRATION.UPDATEDBY](../../../source/tables/adempiere.a_registration.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.A_REGISTRATION.NAME](../../../source/tables/adempiere.a_registration.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.A_REGISTRATION.DESCRIPTION](../../../source/tables/adempiere.a_registration.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.A_REGISTRATION.HELP](../../../source/tables/adempiere.a_registration.md) | `latest."help"` |
| `A_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_REGISTRATION.A_ASSET_ID](../../../source/tables/adempiere.a_registration.md) | `latest."a_asset_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.A_REGISTRATION.M_PRODUCT_ID](../../../source/tables/adempiere.a_registration.md) | `latest."m_product_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_REGISTRATION.C_BPARTNER_ID](../../../source/tables/adempiere.a_registration.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_REGISTRATION.AD_USER_ID](../../../source/tables/adempiere.a_registration.md) | `latest."ad_user_id"` |
| `ISREGISTERED` | `boolean` |  | not_null | [ADEMPIERE.A_REGISTRATION.ISREGISTERED](../../../source/tables/adempiere.a_registration.md) | `CASE latest."isregistered" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINPRODUCTION` | `boolean` |  | not_null | [ADEMPIERE.A_REGISTRATION.ISINPRODUCTION](../../../source/tables/adempiere.a_registration.md) | `CASE latest."isinproduction" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWPUBLISH` | `boolean` |  | not_null | [ADEMPIERE.A_REGISTRATION.ISALLOWPUBLISH](../../../source/tables/adempiere.a_registration.md) | `CASE latest."isallowpublish" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REMOTE_HOST` | `varchar` |  |  | [ADEMPIERE.A_REGISTRATION.REMOTE_HOST](../../../source/tables/adempiere.a_registration.md) | `latest."remote_host"` |
| `REMOTE_ADDR` | `varchar` |  |  | [ADEMPIERE.A_REGISTRATION.REMOTE_ADDR](../../../source/tables/adempiere.a_registration.md) | `latest."remote_addr"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.A_REGISTRATION.PROCESSING](../../../source/tables/adempiere.a_registration.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ASSETSERVICEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_REGISTRATION.ASSETSERVICEDATE](../../../source/tables/adempiere.a_registration.md) | `latest."assetservicedate"` |
| `NOTE` | `varchar` |  |  | [ADEMPIERE.A_REGISTRATION.NOTE](../../../source/tables/adempiere.a_registration.md) | `latest."note"` |
| `A_REGISTRATION_UU` | `varchar` |  |  | [ADEMPIERE.A_REGISTRATION.A_REGISTRATION_UU](../../../source/tables/adempiere.a_registration.md) | `latest."a_registration_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_REGISTRATION_ID` | unique | primary-key | the source's primary key | — |
| `A_REGISTRATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AREGISTRATION | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_AREGISTRATION | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_AREGISTRATION | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_AREGISTRATION | — |
| `ISREGISTERED` | not_null | not-null | the source column is NOT NULL | — |
| `ISINPRODUCTION` | not_null | not-null | the source column is NOT NULL | — |
| `ISALLOWPUBLISH` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_REGISTRATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_REGISTRATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_REGISTRATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_REGISTRATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "A_ASSET_ID",
    "M_PRODUCT_ID",
    "C_BPARTNER_ID",
    "AD_USER_ID",
    case "ISREGISTERED" when 'Y' then true when 'N' then false end as "ISREGISTERED",
    case "ISINPRODUCTION" when 'Y' then true when 'N' then false end as "ISINPRODUCTION",
    case "ISALLOWPUBLISH" when 'Y' then true when 'N' then false end as "ISALLOWPUBLISH",
    "REMOTE_HOST",
    "REMOTE_ADDR",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "ASSETSERVICEDATE",
    "NOTE",
    "A_REGISTRATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
