---
title: "ADEMPIERE__AD_BROADCASTMESSAGE"
order: 213
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.3fdde2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_BROADCASTMESSAGE

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_BROADCASTMESSAGE](../../../source/tables/adempiere.ad_broadcastmessage.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE` |
| Relation | `silver_ADEMPIERE.AD_BROADCASTMESSAGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_BROADCASTMESSAGE.sql` |
| Materialized | table |
| Key | AD_BROADCASTMESSAGE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_CLIENT_ID](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_ORG_ID](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.ISACTIVE](../../../source/tables/adempiere.ad_broadcastmessage.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.CREATED](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.CREATEDBY](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.UPDATED](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.UPDATEDBY](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."updatedby"` |
| `BROADCASTFREQUENCY` | `varchar` |  | not_null, accepted_values ['A', 'E', 'J', 'O'] | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTFREQUENCY](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."broadcastfrequency"` |
| `BROADCASTTYPE` | `varchar` |  | not_null, accepted_values ['I', 'IL', 'L'] | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTTYPE](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."broadcasttype"` |
| `EXPIRATION` | `timestamp(6)` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRATION](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."expiration"` |
| `LOGACKNOWLEDGE` | `boolean` |  | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.LOGACKNOWLEDGE](../../../source/tables/adempiere.ad_broadcastmessage.md) | `CASE latest."logacknowledge" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TARGET` | `varchar` |  | not_null, accepted_values ['C', 'E', 'R', 'U'] | [ADEMPIERE.AD_BROADCASTMESSAGE.TARGET](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."target"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_ROLE_ID](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_USER_ID](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."ad_user_id"` |
| `TESTMESSAGE` | `varchar` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.TESTMESSAGE](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."testmessage"` |
| `PUBLISH` | `varchar` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.PUBLISH](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."publish"` |
| `EXPIRENOW` | `varchar` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRENOW](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."expirenow"` |
| `AD_BROADCASTMESSAGE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_BROADCASTMESSAGE_ID](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."ad_broadcastmessage_id"` |
| `ISPUBLISHED` | `boolean` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.ISPUBLISHED](../../../source/tables/adempiere.ad_broadcastmessage.md) | `CASE latest."ispublished" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.PROCESSED](../../../source/tables/adempiere.ad_broadcastmessage.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EXPIRED` | `boolean` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRED](../../../source/tables/adempiere.ad_broadcastmessage.md) | `CASE latest."expired" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_BROADCASTMESSAGE_UU` | `varchar` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_BROADCASTMESSAGE_UU](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."ad_broadcastmessage_uu"` |
| `NOTIFICATION_CLIENT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE.NOTIFICATION_CLIENT_ID](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."notification_client_id"` |
| `TITLE` | `varchar` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.TITLE](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."title"` |
| `BROADCASTMESSAGE` | `varchar` |  |  | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTMESSAGE](../../../source/tables/adempiere.ad_broadcastmessage.md) | `latest."broadcastmessage"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `BROADCASTFREQUENCY` | not_null | not-null | the source column is NOT NULL | — |
| `BROADCASTFREQUENCY` | accepted_values ['A', 'E', 'J', 'O'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `BROADCASTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `BROADCASTTYPE` | accepted_values ['I', 'IL', 'L'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `LOGACKNOWLEDGE` | not_null | not-null | the source column is NOT NULL | — |
| `TARGET` | not_null | not-null | the source column is NOT NULL | — |
| `TARGET` | accepted_values ['C', 'E', 'R', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADBROADCASTMESSAGE | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADBROADCASTMESSAGE | — |
| `AD_BROADCASTMESSAGE_ID` | unique | primary-key | the source's primary key | — |
| `AD_BROADCASTMESSAGE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `NOTIFICATION_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key NOTIFICATIONCLIENT_ADBROADCAST | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_BROADCASTMESSAGE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_BROADCASTMESSAGE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_BROADCASTMESSAGE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "BROADCASTFREQUENCY",
    "BROADCASTTYPE",
    "EXPIRATION",
    case "LOGACKNOWLEDGE" when 'Y' then true when 'N' then false end as "LOGACKNOWLEDGE",
    "TARGET",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "TESTMESSAGE",
    "PUBLISH",
    "EXPIRENOW",
    "AD_BROADCASTMESSAGE_ID",
    case "ISPUBLISHED" when 'Y' then true when 'N' then false end as "ISPUBLISHED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "EXPIRED" when 'Y' then true when 'N' then false end as "EXPIRED",
    "AD_BROADCASTMESSAGE_UU",
    "NOTIFICATION_CLIENT_ID",
    "TITLE",
    "BROADCASTMESSAGE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
