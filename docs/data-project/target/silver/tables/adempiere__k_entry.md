---
title: "ADEMPIERE__K_ENTRY"
order: 792
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1ed951
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__K_ENTRY

|  |  |
|---|---|
| Source | [ADEMPIERE.K_ENTRY](../../../source/tables/adempiere.k_entry.md) |
| Bronze | `bronze_idem_ADEMPIERE.K_ENTRY` |
| Relation | `silver_ADEMPIERE.K_ENTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__K_ENTRY.sql` |
| Materialized | table |
| Key | K_ENTRY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `K_ENTRY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.K_ENTRY.K_ENTRY_ID](../../../source/tables/adempiere.k_entry.md) | `latest."k_entry_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.K_ENTRY.AD_CLIENT_ID](../../../source/tables/adempiere.k_entry.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.K_ENTRY.AD_ORG_ID](../../../source/tables/adempiere.k_entry.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.K_ENTRY.ISACTIVE](../../../source/tables/adempiere.k_entry.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.K_ENTRY.CREATED](../../../source/tables/adempiere.k_entry.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.K_ENTRY.CREATEDBY](../../../source/tables/adempiere.k_entry.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.K_ENTRY.UPDATED](../../../source/tables/adempiere.k_entry.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.K_ENTRY.UPDATEDBY](../../../source/tables/adempiere.k_entry.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.K_ENTRY.NAME](../../../source/tables/adempiere.k_entry.md) | `latest."name"` |
| `K_TOPIC_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__K_TOPIC."K_TOPIC_ID" | [ADEMPIERE.K_ENTRY.K_TOPIC_ID](../../../source/tables/adempiere.k_entry.md) | `latest."k_topic_id"` |
| `RATING` | `bigint` |  | not_null | [ADEMPIERE.K_ENTRY.RATING](../../../source/tables/adempiere.k_entry.md) | `latest."rating"` |
| `ISPUBLIC` | `boolean` |  | not_null | [ADEMPIERE.K_ENTRY.ISPUBLIC](../../../source/tables/adempiere.k_entry.md) | `CASE latest."ispublic" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `KEYWORDS` | `varchar` |  |  | [ADEMPIERE.K_ENTRY.KEYWORDS](../../../source/tables/adempiere.k_entry.md) | `latest."keywords"` |
| `K_SOURCE_ID` | `bigint` |  | relationships → ADEMPIERE__K_SOURCE."K_SOURCE_ID" | [ADEMPIERE.K_ENTRY.K_SOURCE_ID](../../../source/tables/adempiere.k_entry.md) | `latest."k_source_id"` |
| `DESCRIPTIONURL` | `varchar` |  |  | [ADEMPIERE.K_ENTRY.DESCRIPTIONURL](../../../source/tables/adempiere.k_entry.md) | `latest."descriptionurl"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.K_ENTRY.VALIDTO](../../../source/tables/adempiere.k_entry.md) | `latest."validto"` |
| `AD_SESSION_ID` | `bigint` |  | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID" | [ADEMPIERE.K_ENTRY.AD_SESSION_ID](../../../source/tables/adempiere.k_entry.md) | `latest."ad_session_id"` |
| `TEXTMSG` | `varchar` |  | not_null | [ADEMPIERE.K_ENTRY.TEXTMSG](../../../source/tables/adempiere.k_entry.md) | `latest."textmsg"` |
| `K_ENTRY_UU` | `varchar` |  |  | [ADEMPIERE.K_ENTRY.K_ENTRY_UU](../../../source/tables/adempiere.k_entry.md) | `latest."k_entry_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `K_ENTRY_ID` | unique | primary-key | the source's primary key | — |
| `K_ENTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `K_TOPIC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `K_TOPIC_ID` | relationships → ADEMPIERE__K_TOPIC."K_TOPIC_ID" | foreign-key | foreign key KTOPIC_KENTRY | — |
| `RATING` | not_null | not-null | the source column is NOT NULL | — |
| `ISPUBLIC` | not_null | not-null | the source column is NOT NULL | — |
| `K_SOURCE_ID` | relationships → ADEMPIERE__K_SOURCE."K_SOURCE_ID" | foreign-key | foreign key KSOURCE_KENTRY | — |
| `AD_SESSION_ID` | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID" | foreign-key | foreign key ADSESSION_KENTRY | — |
| `TEXTMSG` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='K_ENTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'K_ENTRY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "K_ENTRY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "K_ENTRY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "K_TOPIC_ID",
    "RATING",
    case "ISPUBLIC" when 'Y' then true when 'N' then false end as "ISPUBLIC",
    "KEYWORDS",
    "K_SOURCE_ID",
    "DESCRIPTIONURL",
    "VALIDTO",
    "AD_SESSION_ID",
    "TEXTMSG",
    "K_ENTRY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
