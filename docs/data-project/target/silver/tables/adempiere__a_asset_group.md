---
title: "ADEMPIERE__A_ASSET_GROUP"
order: 464
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ebc3c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_GROUP

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_GROUP](../../../source/tables/adempiere.a_asset_group.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_GROUP` |
| Relation | `silver_ADEMPIERE.A_ASSET_GROUP` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_GROUP.sql` |
| Materialized | table |
| Key | A_ASSET_GROUP_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_GROUP_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_GROUP.A_ASSET_GROUP_ID](../../../source/tables/adempiere.a_asset_group.md) | `latest."a_asset_group_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_group.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.AD_ORG_ID](../../../source/tables/adempiere.a_asset_group.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISACTIVE](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.CREATED](../../../source/tables/adempiere.a_asset_group.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.CREATEDBY](../../../source/tables/adempiere.a_asset_group.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.UPDATED](../../../source/tables/adempiere.a_asset_group.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.UPDATEDBY](../../../source/tables/adempiere.a_asset_group.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.NAME](../../../source/tables/adempiere.a_asset_group.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP.DESCRIPTION](../../../source/tables/adempiere.a_asset_group.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP.HELP](../../../source/tables/adempiere.a_asset_group.md) | `latest."help"` |
| `ISOWNED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISOWNED](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."isowned" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEPRECIATED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISDEPRECIATED](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."isdepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISONEASSETPERUOM` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISONEASSETPERUOM](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."isoneassetperuom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCREATEASACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISCREATEASACTIVE](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."iscreateasactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRACKISSUES` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISTRACKISSUES](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."istrackissues" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_ASSET_GROUP_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_GROUP.A_ASSET_GROUP_UU](../../../source/tables/adempiere.a_asset_group.md) | `latest."a_asset_group_uu"` |
| `A_ASSET_CLASS_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID" | [ADEMPIERE.A_ASSET_GROUP.A_ASSET_CLASS_ID](../../../source/tables/adempiere.a_asset_group.md) | `latest."a_asset_class_id"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_GROUP.ISDEFAULT](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_ASSET_TYPE_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID" | [ADEMPIERE.A_ASSET_GROUP.A_ASSET_TYPE_ID](../../../source/tables/adempiere.a_asset_group.md) | `latest."a_asset_type_id"` |
| `ISFIXEDASSET` | `boolean` |  |  | [ADEMPIERE.A_ASSET_GROUP.ISFIXEDASSET](../../../source/tables/adempiere.a_asset_group.md) | `CASE latest."isfixedasset" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_GROUP_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_GROUP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISOWNED` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEPRECIATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISONEASSETPERUOM` | not_null | not-null | the source column is NOT NULL | — |
| `ISCREATEASACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRACKISSUES` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_CLASS_ID` | relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID" | foreign-key | foreign key AASSETCLASS_AASSETGROUP | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_TYPE_ID` | relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID" | foreign-key | foreign key AASSETTYPE_AASSETGROUP | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_GROUP') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_GROUP') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_GROUP_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_GROUP_ID",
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
    case "ISOWNED" when 'Y' then true when 'N' then false end as "ISOWNED",
    case "ISDEPRECIATED" when 'Y' then true when 'N' then false end as "ISDEPRECIATED",
    case "ISONEASSETPERUOM" when 'Y' then true when 'N' then false end as "ISONEASSETPERUOM",
    case "ISCREATEASACTIVE" when 'Y' then true when 'N' then false end as "ISCREATEASACTIVE",
    case "ISTRACKISSUES" when 'Y' then true when 'N' then false end as "ISTRACKISSUES",
    "A_ASSET_GROUP_UU",
    "A_ASSET_CLASS_ID",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "A_ASSET_TYPE_ID",
    case "ISFIXEDASSET" when 'Y' then true when 'N' then false end as "ISFIXEDASSET",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
