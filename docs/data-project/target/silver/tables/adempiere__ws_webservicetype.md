---
title: "ADEMPIERE__WS_WEBSERVICETYPE"
order: 1035
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ed3f1c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__WS_WEBSERVICETYPE

The silver table `silver_ADEMPIERE.WS_WEBSERVICETYPE` holds the source table `ADEMPIERE.WS_WEBSERVICETYPE` cleaned and typed for use: 17 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.WS_WEBSERVICETYPE](../../../source/data-model/ws/ws_webservicetype.md) |
| Bronze | `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPE` |
| Relation | `silver_ADEMPIERE.WS_WEBSERVICETYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__WS_WEBSERVICETYPE.sql` |
| Materialized | table |
| Key | WS_WEBSERVICETYPE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.AD_CLIENT_ID](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.AD_ORG_ID](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.WS_WEBSERVICETYPE.AD_TABLE_ID](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ad_table_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.CREATED](../../../source/data-model/ws/ws_webservicetype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.CREATEDBY](../../../source/data-model/ws/ws_webservicetype.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.WS_WEBSERVICETYPE.DESCRIPTION](../../../source/data-model/ws/ws_webservicetype.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.WS_WEBSERVICETYPE.HELP](../../../source/data-model/ws/ws_webservicetype.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.ISACTIVE](../../../source/data-model/ws/ws_webservicetype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.NAME](../../../source/data-model/ws/ws_webservicetype.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.UPDATED](../../../source/data-model/ws/ws_webservicetype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.UPDATEDBY](../../../source/data-model/ws/ws_webservicetype.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.WS_WEBSERVICETYPE.VALUE](../../../source/data-model/ws/ws_webservicetype.md) | `latest."value"` |
| `WS_WEBSERVICE_ID` | `bigint` | not_null, relationships → ADEMPIERE__WS_WEBSERVICE."WS_WEBSERVICE_ID" | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICE_ID](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ws_webservice_id"` |
| `WS_WEBSERVICEMETHOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__WS_WEBSERVICEMETHOD."WS_WEBSERVICEMETHOD_ID" | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICEMETHOD_ID](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ws_webservicemethod_id"` |
| `WS_WEBSERVICETYPE_ID` | `bigint` | unique, not_null | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_ID](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ws_webservicetype_id"` |
| `WS_WEBSERVICETYPE_UU` | `varchar` |  | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_UU](../../../source/data-model/ws/ws_webservicetype.md) | `latest."ws_webservicetype_uu"` |
| `INSERTPARAMETERS` | `varchar` |  | [ADEMPIERE.WS_WEBSERVICETYPE.INSERTPARAMETERS](../../../source/data-model/ws/ws_webservicetype.md) | `latest."insertparameters"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_WSWEBSERVICETYPE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `WS_WEBSERVICE_ID` | not_null | not-null | the source column is NOT NULL |
| `WS_WEBSERVICE_ID` | relationships → ADEMPIERE__WS_WEBSERVICE."WS_WEBSERVICE_ID" | foreign-key | foreign key WSWEBSERVICE_WSWEBSERVICETYPE |
| `WS_WEBSERVICEMETHOD_ID` | not_null | not-null | the source column is NOT NULL |
| `WS_WEBSERVICEMETHOD_ID` | relationships → ADEMPIERE__WS_WEBSERVICEMETHOD."WS_WEBSERVICEMETHOD_ID" | foreign-key | foreign key WSWEBSERVICEMETHOD_WSWEBSERVIC |
| `WS_WEBSERVICETYPE_ID` | unique | primary-key | the source's primary key |
| `WS_WEBSERVICETYPE_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='WS_WEBSERVICETYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'WS_WEBSERVICETYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "WS_WEBSERVICETYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "WS_WEBSERVICE_ID",
    "WS_WEBSERVICEMETHOD_ID",
    "WS_WEBSERVICETYPE_ID",
    "WS_WEBSERVICETYPE_UU",
    "INSERTPARAMETERS",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
