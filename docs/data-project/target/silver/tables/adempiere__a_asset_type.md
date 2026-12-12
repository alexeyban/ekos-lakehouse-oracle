---
title: "ADEMPIERE__A_ASSET_TYPE"
order: 480
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cccb2c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_TYPE

The silver table `silver_ADEMPIERE.A_ASSET_TYPE` holds the source table `ADEMPIERE.A_ASSET_TYPE` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_TYPE](../../../source/data-model/a/a_asset_type.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_TYPE` |
| Relation | `silver_ADEMPIERE.A_ASSET_TYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_TYPE.sql` |
| Materialized | table |
| Key | A_ASSET_TYPE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_TYPE_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_TYPE.A_ASSET_TYPE_ID](../../../source/data-model/a/a_asset_type.md) | `latest."a_asset_type_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.A_ASSET_TYPE.NAME](../../../source/data-model/a/a_asset_type.md) | `latest."name"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.A_ASSET_TYPE.VALUE](../../../source/data-model/a/a_asset_type.md) | `latest."value"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_TYPE.AD_CLIENT_ID](../../../source/data-model/a/a_asset_type.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_TYPE.AD_ORG_ID](../../../source/data-model/a/a_asset_type.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_TYPE.ISACTIVE](../../../source/data-model/a/a_asset_type.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_TYPE.CREATED](../../../source/data-model/a/a_asset_type.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_TYPE.CREATEDBY](../../../source/data-model/a/a_asset_type.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_TYPE.UPDATED](../../../source/data-model/a/a_asset_type.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_TYPE.UPDATEDBY](../../../source/data-model/a/a_asset_type.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_ASSET_TYPE.DESCRIPTION](../../../source/data-model/a/a_asset_type.md) | `latest."description"` |
| `ISOWNED` | `varchar` | not_null, accepted values `NX` No, `XN` - / Default No, `XX` -, `XY` - / Default Yes, `YX` Yes | [ADEMPIERE.A_ASSET_TYPE.ISOWNED](../../../source/data-model/a/a_asset_type.md) | `latest."isowned"` |
| `ISINPOSESSION` | `varchar` | not_null, accepted values `NX` No, `XN` - / Default No, `XX` -, `XY` - / Default Yes, `YX` Yes | [ADEMPIERE.A_ASSET_TYPE.ISINPOSESSION](../../../source/data-model/a/a_asset_type.md) | `latest."isinposession"` |
| `ISDEPRECIABLE` | `varchar` | not_null, accepted values `NX` No, `XN` - / Default No, `XX` -, `XY` - / Default Yes, `YX` Yes | [ADEMPIERE.A_ASSET_TYPE.ISDEPRECIABLE](../../../source/data-model/a/a_asset_type.md) | `latest."isdepreciable"` |
| `A_ASSET_TYPE_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_TYPE.A_ASSET_TYPE_UU](../../../source/data-model/a/a_asset_type.md) | `latest."a_asset_type_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_TYPE_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_TYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISOWNED` | not_null | not-null | the source column is NOT NULL |
| `ISOWNED` | accepted values `NX` No, `XN` - / Default No, `XX` -, `XY` - / Default Yes, `YX` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISINPOSESSION` | not_null | not-null | the source column is NOT NULL |
| `ISINPOSESSION` | accepted values `NX` No, `XN` - / Default No, `XX` -, `XY` - / Default Yes, `YX` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISDEPRECIABLE` | not_null | not-null | the source column is NOT NULL |
| `ISDEPRECIABLE` | accepted values `NX` No, `XN` - / Default No, `XX` -, `XY` - / Default Yes, `YX` Yes | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_TYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_TYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_TYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_TYPE_ID",
    "NAME",
    "VALUE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "ISOWNED",
    "ISINPOSESSION",
    "ISDEPRECIABLE",
    "A_ASSET_TYPE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
