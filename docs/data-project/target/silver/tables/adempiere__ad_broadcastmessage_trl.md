---
title: "ADEMPIERE__AD_BROADCASTMESSAGE_TRL"
order: 214
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e0c1cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_BROADCASTMESSAGE_TRL

The silver table `silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` holds the source table `ADEMPIERE.AD_BROADCASTMESSAGE_TRL` cleaned and typed for use: 13 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` |
| Relation | `silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_BROADCASTMESSAGE_TRL.sql` |
| Materialized | table |
| Key | AD_BROADCASTMESSAGE_ID, AD_LANGUAGE |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_BROADCASTMESSAGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.AD_BROADCASTMESSAGE_ID](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."ad_broadcastmessage_id"` |
| `AD_BROADCASTMESSAGE_TRL_UU` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.AD_BROADCASTMESSAGE_TRL_UU](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."ad_broadcastmessage_trl_uu"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.AD_CLIENT_ID](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.AD_LANGUAGE](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.AD_ORG_ID](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.CREATED](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.CREATEDBY](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.ISACTIVE](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.ISTRANSLATED](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.UPDATED](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.UPDATEDBY](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."updatedby"` |
| `TITLE` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.TITLE](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."title"` |
| `BROADCASTMESSAGE` | `varchar` |  | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL.BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | `latest."broadcastmessage"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_BROADCASTMESSAGE_ID, AD_LANGUAGE) | primary-key | the source's primary key |
| `AD_BROADCASTMESSAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_BROADCASTMESSAGE_ID` | relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID" | foreign-key | foreign key ADBROADCASTMESSAGE_ADBROADCAST |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADBROADCASTMESSAGETRL |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADBROADCASTMESSAGET |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADBROADCASTMESSAGETRL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADBROADCASTMESSAGETR |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADBROADCASTMESSAGETR |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_BROADCASTMESSAGE_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_BROADCASTMESSAGE_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_BROADCASTMESSAGE_ID", "AD_LANGUAGE"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_BROADCASTMESSAGE_ID",
    "AD_BROADCASTMESSAGE_TRL_UU",
    "AD_CLIENT_ID",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "UPDATED",
    "UPDATEDBY",
    "TITLE",
    "BROADCASTMESSAGE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
