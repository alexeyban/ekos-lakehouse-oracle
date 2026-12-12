---
title: "ADEMPIERE__AD_BROADCASTMESSAGE"
order: 213
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.646a00
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_BROADCASTMESSAGE

The silver table `silver_ADEMPIERE.AD_BROADCASTMESSAGE` holds the source table `ADEMPIERE.AD_BROADCASTMESSAGE` cleaned and typed for use: 25 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE` |
| Relation | `silver_ADEMPIERE.AD_BROADCASTMESSAGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_BROADCASTMESSAGE.sql` |
| Materialized | table |
| Key | AD_BROADCASTMESSAGE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_CLIENT_ID](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_ORG_ID](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.ISACTIVE](../../../source/data-model/ad/ad_broadcastmessage.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.CREATED](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.CREATEDBY](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.UPDATED](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.UPDATEDBY](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."updatedby"` |
| `BROADCASTFREQUENCY` | `varchar` | not_null, accepted values `A` Until Acknowledge, `E` Until Expiration, `J` Just Once, `O` Until Expiration or Acknowledge | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTFREQUENCY](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."broadcastfrequency"` |
| `BROADCASTTYPE` | `varchar` | not_null, accepted values `I` Immediate, `IL` Immediate + Login, `L` Login | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTTYPE](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."broadcasttype"` |
| `EXPIRATION` | `timestamp(6)` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRATION](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."expiration"` |
| `LOGACKNOWLEDGE` | `boolean` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.LOGACKNOWLEDGE](../../../source/data-model/ad/ad_broadcastmessage.md) | `CASE latest."logacknowledge" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TARGET` | `varchar` | not_null, accepted values `C` Client, `E` Everybody, `R` Role, `U` User | [ADEMPIERE.AD_BROADCASTMESSAGE.TARGET](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."target"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_ROLE_ID](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_USER_ID](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."ad_user_id"` |
| `TESTMESSAGE` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.TESTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."testmessage"` |
| `PUBLISH` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.PUBLISH](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."publish"` |
| `EXPIRENOW` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRENOW](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."expirenow"` |
| `AD_BROADCASTMESSAGE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_BROADCASTMESSAGE_ID](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."ad_broadcastmessage_id"` |
| `ISPUBLISHED` | `boolean` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.ISPUBLISHED](../../../source/data-model/ad/ad_broadcastmessage.md) | `CASE latest."ispublished" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.PROCESSED](../../../source/data-model/ad/ad_broadcastmessage.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EXPIRED` | `boolean` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRED](../../../source/data-model/ad/ad_broadcastmessage.md) | `CASE latest."expired" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_BROADCASTMESSAGE_UU` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.AD_BROADCASTMESSAGE_UU](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."ad_broadcastmessage_uu"` |
| `NOTIFICATION_CLIENT_ID` | `bigint` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE.NOTIFICATION_CLIENT_ID](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."notification_client_id"` |
| `TITLE` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.TITLE](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."title"` |
| `BROADCASTMESSAGE` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE.BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | `latest."broadcastmessage"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `BROADCASTFREQUENCY` | not_null | not-null | the source column is NOT NULL |
| `BROADCASTFREQUENCY` | accepted values `A` Until Acknowledge, `E` Until Expiration, `J` Just Once, `O` Until Expiration or Acknowledge | code-list | the application model's list (code-declared; the dictionary can add values) |
| `BROADCASTTYPE` | not_null | not-null | the source column is NOT NULL |
| `BROADCASTTYPE` | accepted values `I` Immediate, `IL` Immediate + Login, `L` Login | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LOGACKNOWLEDGE` | not_null | not-null | the source column is NOT NULL |
| `TARGET` | not_null | not-null | the source column is NOT NULL |
| `TARGET` | accepted values `C` Client, `E` Everybody, `R` Role, `U` User | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADBROADCASTMESSAGE |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADBROADCASTMESSAGE |
| `AD_BROADCASTMESSAGE_ID` | unique | primary-key | the source's primary key |
| `AD_BROADCASTMESSAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `NOTIFICATION_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key NOTIFICATIONCLIENT_ADBROADCAST |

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
