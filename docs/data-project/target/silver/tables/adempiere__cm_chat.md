---
title: "ADEMPIERE__CM_CHAT"
order: 518
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.001995
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_CHAT

The silver table `silver_ADEMPIERE.CM_CHAT` holds the source table `ADEMPIERE.CM_CHAT` cleaned and typed for use: 16 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CHAT](../../../source/data-model/cm/cm_chat.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CHAT` |
| Relation | `silver_ADEMPIERE.CM_CHAT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CHAT.sql` |
| Materialized | table |
| Key | CM_CHAT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_CHAT_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_CHAT.CM_CHAT_ID](../../../source/data-model/cm/cm_chat.md) | `latest."cm_chat_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_CHAT.AD_CLIENT_ID](../../../source/data-model/cm/cm_chat.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_CHAT.AD_ORG_ID](../../../source/data-model/cm/cm_chat.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_CHAT.ISACTIVE](../../../source/data-model/cm/cm_chat.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CHAT.CREATED](../../../source/data-model/cm/cm_chat.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CHAT.CREATEDBY](../../../source/data-model/cm/cm_chat.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CHAT.UPDATED](../../../source/data-model/cm/cm_chat.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CHAT.UPDATEDBY](../../../source/data-model/cm/cm_chat.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` | not_null | [ADEMPIERE.CM_CHAT.DESCRIPTION](../../../source/data-model/cm/cm_chat.md) | `latest."description"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.CM_CHAT.AD_TABLE_ID](../../../source/data-model/cm/cm_chat.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.CM_CHAT.RECORD_ID](../../../source/data-model/cm/cm_chat.md) | `latest."record_id"` |
| `CONFIDENTIALTYPE` | `varchar` | not_null, accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | [ADEMPIERE.CM_CHAT.CONFIDENTIALTYPE](../../../source/data-model/cm/cm_chat.md) | `latest."confidentialtype"` |
| `CM_CHATTYPE_ID` | `bigint` | relationships → ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID" | [ADEMPIERE.CM_CHAT.CM_CHATTYPE_ID](../../../source/data-model/cm/cm_chat.md) | `latest."cm_chattype_id"` |
| `MODERATIONTYPE` | `varchar` | accepted values `A` After Publishing, `B` Before Publishing, `N` Not moderated | [ADEMPIERE.CM_CHAT.MODERATIONTYPE](../../../source/data-model/cm/cm_chat.md) | `latest."moderationtype"` |
| `CM_CHAT_UU` | `varchar` |  | [ADEMPIERE.CM_CHAT.CM_CHAT_UU](../../../source/data-model/cm/cm_chat.md) | `latest."cm_chat_uu"` |
| `RECORD_UU` | `varchar` |  | [ADEMPIERE.CM_CHAT.RECORD_UU](../../../source/data-model/cm/cm_chat.md) | `latest."record_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_CHAT_ID` | unique | primary-key | the source's primary key |
| `CM_CHAT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_CMCHAT |
| `CONFIDENTIALTYPE` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPE` | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CM_CHATTYPE_ID` | relationships → ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID" | foreign-key | foreign key CMCHATTYPE_CMCHAT |
| `MODERATIONTYPE` | accepted values `A` After Publishing, `B` Before Publishing, `N` Not moderated | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CHAT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CHAT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CHAT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CHAT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "AD_TABLE_ID",
    "RECORD_ID",
    "CONFIDENTIALTYPE",
    "CM_CHATTYPE_ID",
    "MODERATIONTYPE",
    "CM_CHAT_UU",
    "RECORD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
