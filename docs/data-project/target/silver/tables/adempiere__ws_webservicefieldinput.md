---
title: "ADEMPIERE__WS_WEBSERVICEFIELDINPUT"
order: 1032
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f3c353
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__WS_WEBSERVICEFIELDINPUT

|  |  |
|---|---|
| Source | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT](../../../source/tables/adempiere.ws_webservicefieldinput.md) |
| Bronze | `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` |
| Relation | `silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__WS_WEBSERVICEFIELDINPUT.sql` |
| Materialized | table |
| Key | WS_WEBSERVICEFIELDINPUT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.AD_CLIENT_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ad_client_id"` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.AD_COLUMN_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ad_column_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.AD_ORG_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.CREATED](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.CREATEDBY](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.ISACTIVE](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.UPDATED](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.UPDATEDBY](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."updatedby"` |
| `WS_WEBSERVICEFIELDINPUT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.WS_WEBSERVICEFIELDINPUT_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ws_webservicefieldinput_id"` |
| `WS_WEBSERVICETYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID" | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.WS_WEBSERVICETYPE_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ws_webservicetype_id"` |
| `AD_REFERENCE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.AD_REFERENCE_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ad_reference_id"` |
| `COLUMNNAME` | `varchar` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.COLUMNNAME](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."columnname"` |
| `IDENTIFIERLOGIC` | `varchar` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.IDENTIFIERLOGIC](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."identifierlogic"` |
| `ISIDENTIFIER` | `boolean` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.ISIDENTIFIER](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `CASE latest."isidentifier" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISNULLIDENTIFIER` | `boolean` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.ISNULLIDENTIFIER](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `CASE latest."isnullidentifier" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WS_WEBSERVICEFIELDINPUT_UU` | `varchar` |  |  | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.WS_WEBSERVICEFIELDINPUT_UU](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ws_webservicefieldinput_uu"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT.AD_REFERENCE_VALUE_ID](../../../source/tables/adempiere.ws_webservicefieldinput.md) | `latest."ad_reference_value_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_WSWEBSERVICEFIELDINPU | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `WS_WEBSERVICEFIELDINPUT_ID` | unique | primary-key | the source's primary key | — |
| `WS_WEBSERVICEFIELDINPUT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `WS_WEBSERVICETYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `WS_WEBSERVICETYPE_ID` | relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID" | foreign-key | foreign key WSWEBSERVICETYPE_WSWEBSERVICFI | — |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_WSWEBSERVICEFIELDI | — |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_WSWEBSERVICEF | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='WS_WEBSERVICEFIELDINPUT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'WS_WEBSERVICEFIELDINPUT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "WS_WEBSERVICEFIELDINPUT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_COLUMN_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "WS_WEBSERVICEFIELDINPUT_ID",
    "WS_WEBSERVICETYPE_ID",
    "AD_REFERENCE_ID",
    "COLUMNNAME",
    "IDENTIFIERLOGIC",
    case "ISIDENTIFIER" when 'Y' then true when 'N' then false end as "ISIDENTIFIER",
    case "ISNULLIDENTIFIER" when 'Y' then true when 'N' then false end as "ISNULLIDENTIFIER",
    "WS_WEBSERVICEFIELDINPUT_UU",
    "AD_REFERENCE_VALUE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
