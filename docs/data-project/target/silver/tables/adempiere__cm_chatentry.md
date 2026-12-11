---
title: "ADEMPIERE__CM_CHATENTRY"
order: 519
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a30979
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__CM_CHATENTRY

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CHATENTRY](../../../source/tables/adempiere.cm_chatentry.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CHATENTRY` |
| Relation | `silver_ADEMPIERE.CM_CHATENTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CHATENTRY.sql` |
| Materialized | table |
| Key | CM_CHATENTRY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `CM_CHATENTRY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.CM_CHATENTRY.CM_CHATENTRY_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."cm_chatentry_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_CHATENTRY.AD_CLIENT_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_CHATENTRY.AD_ORG_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.CM_CHATENTRY.ISACTIVE](../../../source/tables/adempiere.cm_chatentry.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_CHATENTRY.CREATED](../../../source/tables/adempiere.cm_chatentry.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_CHATENTRY.CREATEDBY](../../../source/tables/adempiere.cm_chatentry.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_CHATENTRY.UPDATED](../../../source/tables/adempiere.cm_chatentry.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_CHATENTRY.UPDATEDBY](../../../source/tables/adempiere.cm_chatentry.md) | `latest."updatedby"` |
| `CM_CHAT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__CM_CHAT."CM_CHAT_ID" | [ADEMPIERE.CM_CHATENTRY.CM_CHAT_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."cm_chat_id"` |
| `CONFIDENTIALTYPE` | `varchar` |  | not_null, accepted_values ['A', 'C', 'I', 'P'] | [ADEMPIERE.CM_CHATENTRY.CONFIDENTIALTYPE](../../../source/tables/adempiere.cm_chatentry.md) | `latest."confidentialtype"` |
| `CHARACTERDATA` | `varchar` |  |  | [ADEMPIERE.CM_CHATENTRY.CHARACTERDATA](../../../source/tables/adempiere.cm_chatentry.md) | `latest."characterdata"` |
| `CM_CHATENTRYPARENT_ID` | `bigint` |  | relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID" | [ADEMPIERE.CM_CHATENTRY.CM_CHATENTRYPARENT_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."cm_chatentryparent_id"` |
| `CM_CHATENTRYGRANDPARENT_ID` | `bigint` |  | relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID" | [ADEMPIERE.CM_CHATENTRY.CM_CHATENTRYGRANDPARENT_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."cm_chatentrygrandparent_id"` |
| `CHATENTRYTYPE` | `varchar` |  | not_null, accepted_values ['F', 'N', 'W'] | [ADEMPIERE.CM_CHATENTRY.CHATENTRYTYPE](../../../source/tables/adempiere.cm_chatentry.md) | `latest."chatentrytype"` |
| `MODERATORSTATUS` | `varchar` |  | accepted_values ['N', 'P', 'R', 'S'] | [ADEMPIERE.CM_CHATENTRY.MODERATORSTATUS](../../../source/tables/adempiere.cm_chatentry.md) | `latest."moderatorstatus"` |
| `SUBJECT` | `varchar` |  |  | [ADEMPIERE.CM_CHATENTRY.SUBJECT](../../../source/tables/adempiere.cm_chatentry.md) | `latest."subject"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.CM_CHATENTRY.AD_USER_ID](../../../source/tables/adempiere.cm_chatentry.md) | `latest."ad_user_id"` |
| `CM_CHATENTRY_UU` | `varchar` |  |  | [ADEMPIERE.CM_CHATENTRY.CM_CHATENTRY_UU](../../../source/tables/adempiere.cm_chatentry.md) | `latest."cm_chatentry_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `CM_CHATENTRY_ID` | unique | primary-key | the source's primary key | — |
| `CM_CHATENTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CM_CHAT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CM_CHAT_ID` | relationships → ADEMPIERE__CM_CHAT."CM_CHAT_ID" | foreign-key | foreign key CMCHAT_CHCHATENTRY | — |
| `CONFIDENTIALTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `CONFIDENTIALTYPE` | accepted_values ['A', 'C', 'I', 'P'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CM_CHATENTRYPARENT_ID` | relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID" | foreign-key | foreign key CMENTRTY_CMENTRYPARENT | — |
| `CM_CHATENTRYGRANDPARENT_ID` | relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID" | foreign-key | foreign key CMCHATENTRY_GRANDPARENT | — |
| `CHATENTRYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `CHATENTRYTYPE` | accepted_values ['F', 'N', 'W'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `MODERATORSTATUS` | accepted_values ['N', 'P', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CMCHATENTRY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CHATENTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CHATENTRY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CHATENTRY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CHATENTRY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "CM_CHAT_ID",
    "CONFIDENTIALTYPE",
    "CHARACTERDATA",
    "CM_CHATENTRYPARENT_ID",
    "CM_CHATENTRYGRANDPARENT_ID",
    "CHATENTRYTYPE",
    "MODERATORSTATUS",
    "SUBJECT",
    "AD_USER_ID",
    "CM_CHATENTRY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
