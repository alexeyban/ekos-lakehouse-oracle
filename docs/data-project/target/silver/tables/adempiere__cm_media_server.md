---
title: "ADEMPIERE__CM_MEDIA_SERVER"
order: 536
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bad688
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_MEDIA_SERVER

The silver table `silver_ADEMPIERE.CM_MEDIA_SERVER` holds the source table `ADEMPIERE.CM_MEDIA_SERVER` cleaned and typed for use: 19 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_MEDIA_SERVER](../../../source/data-model/cm/cm_media_server.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_MEDIA_SERVER` |
| Relation | `silver_ADEMPIERE.CM_MEDIA_SERVER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_MEDIA_SERVER.sql` |
| Materialized | table |
| Key | CM_MEDIA_SERVER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_MEDIA_SERVER_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_MEDIA_SERVER.CM_MEDIA_SERVER_ID](../../../source/data-model/cm/cm_media_server.md) | `latest."cm_media_server_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.AD_CLIENT_ID](../../../source/data-model/cm/cm_media_server.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.AD_ORG_ID](../../../source/data-model/cm/cm_media_server.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.CREATED](../../../source/data-model/cm/cm_media_server.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.CREATEDBY](../../../source/data-model/cm/cm_media_server.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.UPDATED](../../../source/data-model/cm/cm_media_server.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.UPDATEDBY](../../../source/data-model/cm/cm_media_server.md) | `latest."updatedby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.ISACTIVE](../../../source/data-model/cm/cm_media_server.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.NAME](../../../source/data-model/cm/cm_media_server.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.DESCRIPTION](../../../source/data-model/cm/cm_media_server.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.HELP](../../../source/data-model/cm/cm_media_server.md) | `latest."help"` |
| `CM_WEBPROJECT_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | [ADEMPIERE.CM_MEDIA_SERVER.CM_WEBPROJECT_ID](../../../source/data-model/cm/cm_media_server.md) | `latest."cm_webproject_id"` |
| `ISPASSIVE` | `boolean` | not_null | [ADEMPIERE.CM_MEDIA_SERVER.ISPASSIVE](../../../source/data-model/cm/cm_media_server.md) | `CASE latest."ispassive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `URL` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.URL](../../../source/data-model/cm/cm_media_server.md) | `latest."url"` |
| `IP_ADDRESS` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.IP_ADDRESS](../../../source/data-model/cm/cm_media_server.md) | `latest."ip_address"` |
| `USERNAME` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.USERNAME](../../../source/data-model/cm/cm_media_server.md) | `latest."username"` |
| `PASSWORD` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.PASSWORD](../../../source/data-model/cm/cm_media_server.md) | `latest."password"` |
| `FOLDER` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.FOLDER](../../../source/data-model/cm/cm_media_server.md) | `latest."folder"` |
| `CM_MEDIA_SERVER_UU` | `varchar` |  | [ADEMPIERE.CM_MEDIA_SERVER.CM_MEDIA_SERVER_UU](../../../source/data-model/cm/cm_media_server.md) | `latest."cm_media_server_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_MEDIA_SERVER_ID` | unique | primary-key | the source's primary key |
| `CM_MEDIA_SERVER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | foreign-key | foreign key CMWEBPROJECT_CMMEDIASERVER |
| `ISPASSIVE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_MEDIA_SERVER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_MEDIA_SERVER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_MEDIA_SERVER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_MEDIA_SERVER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "CM_WEBPROJECT_ID",
    case "ISPASSIVE" when 'Y' then true when 'N' then false end as "ISPASSIVE",
    "URL",
    "IP_ADDRESS",
    "USERNAME",
    "PASSWORD",
    "FOLDER",
    "CM_MEDIA_SERVER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
