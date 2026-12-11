---
title: "ADEMPIERE__A_ASSET_INFO_OTH"
order: 470
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.16c826
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_INFO_OTH

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_INFO_OTH](../../../source/tables/adempiere.a_asset_info_oth.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_INFO_OTH` |
| Relation | `silver_ADEMPIERE.A_ASSET_INFO_OTH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_INFO_OTH.sql` |
| Materialized | table |
| Key | AD_CLIENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_INFO_OTH.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.AD_ORG_ID](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."ad_org_id"` |
| `A_ASSET_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.A_ASSET_ID](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_asset_id"` |
| `A_ASSET_INFO_OTH_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.A_ASSET_INFO_OTH_ID](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_asset_info_oth_id"` |
| `A_USER1` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER1](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user1"` |
| `A_USER10` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER10](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user10"` |
| `A_USER11` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER11](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user11"` |
| `A_USER12` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER12](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user12"` |
| `A_USER13` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER13](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user13"` |
| `A_USER14` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER14](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user14"` |
| `A_USER15` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER15](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user15"` |
| `A_USER2` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER2](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user2"` |
| `A_USER3` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER3](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user3"` |
| `A_USER4` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER4](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user4"` |
| `A_USER5` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER5](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user5"` |
| `A_USER6` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER6](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user6"` |
| `A_USER7` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER7](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user7"` |
| `A_USER8` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER8](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user8"` |
| `A_USER9` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_USER9](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_user9"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.CREATED](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.CREATEDBY](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.ISACTIVE](../../../source/tables/adempiere.a_asset_info_oth.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TEXT` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.TEXT](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."text"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.UPDATED](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_INFO_OTH.UPDATEDBY](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."updatedby"` |
| `A_ASSET_INFO_OTH_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_INFO_OTH.A_ASSET_INFO_OTH_UU](../../../source/tables/adempiere.a_asset_info_oth.md) | `latest."a_asset_info_oth_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | unique | primary-key | the source's primary key | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_INFO_OTH_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_INFO_OTH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_INFO_OTH') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_CLIENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "A_ASSET_ID",
    "A_ASSET_INFO_OTH_ID",
    "A_USER1",
    "A_USER10",
    "A_USER11",
    "A_USER12",
    "A_USER13",
    "A_USER14",
    "A_USER15",
    "A_USER2",
    "A_USER3",
    "A_USER4",
    "A_USER5",
    "A_USER6",
    "A_USER7",
    "A_USER8",
    "A_USER9",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "TEXT",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_INFO_OTH_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
