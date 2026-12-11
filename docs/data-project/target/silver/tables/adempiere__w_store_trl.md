---
title: "ADEMPIERE__W_STORE_TRL"
order: 1048
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.0c5cdc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__W_STORE_TRL

|  |  |
|---|---|
| Source | [ADEMPIERE.W_STORE_TRL](../../../source/tables/adempiere.w_store_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.W_STORE_TRL` |
| Relation | `silver_ADEMPIERE.W_STORE_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__W_STORE_TRL.sql` |
| Materialized | table |
| Key | W_STORE_ID, AD_LANGUAGE |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `W_STORE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__W_STORE."W_STORE_ID" | [ADEMPIERE.W_STORE_TRL.W_STORE_ID](../../../source/tables/adempiere.w_store_trl.md) | `latest."w_store_id"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.W_STORE_TRL.AD_LANGUAGE](../../../source/tables/adempiere.w_store_trl.md) | `latest."ad_language"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.W_STORE_TRL.AD_CLIENT_ID](../../../source/tables/adempiere.w_store_trl.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.W_STORE_TRL.AD_ORG_ID](../../../source/tables/adempiere.w_store_trl.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.W_STORE_TRL.ISACTIVE](../../../source/tables/adempiere.w_store_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.W_STORE_TRL.CREATED](../../../source/tables/adempiere.w_store_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.W_STORE_TRL.CREATEDBY](../../../source/tables/adempiere.w_store_trl.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.W_STORE_TRL.UPDATED](../../../source/tables/adempiere.w_store_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.W_STORE_TRL.UPDATEDBY](../../../source/tables/adempiere.w_store_trl.md) | `latest."updatedby"` |
| `ISTRANSLATED` | `boolean` |  | not_null | [ADEMPIERE.W_STORE_TRL.ISTRANSLATED](../../../source/tables/adempiere.w_store_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WEBINFO` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBINFO](../../../source/tables/adempiere.w_store_trl.md) | `latest."webinfo"` |
| `WEBPARAM1` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBPARAM1](../../../source/tables/adempiere.w_store_trl.md) | `latest."webparam1"` |
| `WEBPARAM2` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBPARAM2](../../../source/tables/adempiere.w_store_trl.md) | `latest."webparam2"` |
| `WEBPARAM3` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBPARAM3](../../../source/tables/adempiere.w_store_trl.md) | `latest."webparam3"` |
| `WEBPARAM4` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBPARAM4](../../../source/tables/adempiere.w_store_trl.md) | `latest."webparam4"` |
| `WEBPARAM5` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBPARAM5](../../../source/tables/adempiere.w_store_trl.md) | `latest."webparam5"` |
| `WEBPARAM6` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.WEBPARAM6](../../../source/tables/adempiere.w_store_trl.md) | `latest."webparam6"` |
| `EMAILHEADER` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.EMAILHEADER](../../../source/tables/adempiere.w_store_trl.md) | `latest."emailheader"` |
| `EMAILFOOTER` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.EMAILFOOTER](../../../source/tables/adempiere.w_store_trl.md) | `latest."emailfooter"` |
| `W_STORE_TRL_UU` | `varchar` |  |  | [ADEMPIERE.W_STORE_TRL.W_STORE_TRL_UU](../../../source/tables/adempiere.w_store_trl.md) | `latest."w_store_trl_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (W_STORE_ID, AD_LANGUAGE) | primary-key | the source's primary key | — |
| `W_STORE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `W_STORE_ID` | relationships → ADEMPIERE__W_STORE."W_STORE_ID" | foreign-key | foreign key WSTORE_WSTORETRL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key WSTORETRL_ADLANGAUGE | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='W_STORE_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'W_STORE_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "W_STORE_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "W_STORE_ID",
    "AD_LANGUAGE",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "WEBINFO",
    "WEBPARAM1",
    "WEBPARAM2",
    "WEBPARAM3",
    "WEBPARAM4",
    "WEBPARAM5",
    "WEBPARAM6",
    "EMAILHEADER",
    "EMAILFOOTER",
    "W_STORE_TRL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
