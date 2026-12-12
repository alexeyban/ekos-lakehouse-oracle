---
title: "ADEMPIERE__AD_NOTE"
order: 282
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.aac3f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_NOTE

The silver table `silver_ADEMPIERE.AD_NOTE` holds the source table `ADEMPIERE.AD_NOTE` cleaned and typed for use: 20 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_NOTE](../../../source/data-model/ad/ad_note.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_NOTE` |
| Relation | `silver_ADEMPIERE.AD_NOTE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_NOTE.sql` |
| Materialized | table |
| Key | AD_NOTE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_NOTE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_NOTE.AD_NOTE_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_note_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_NOTE.AD_CLIENT_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_NOTE.AD_ORG_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_NOTE.ISACTIVE](../../../source/data-model/ad/ad_note.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_NOTE.CREATED](../../../source/data-model/ad/ad_note.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_NOTE.CREATEDBY](../../../source/data-model/ad/ad_note.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_NOTE.UPDATED](../../../source/data-model/ad/ad_note.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_NOTE.UPDATEDBY](../../../source/data-model/ad/ad_note.md) | `bronze."updatedby"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_NOTE.AD_USER_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_user_id"` |
| `AD_MESSAGE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_NOTE.AD_MESSAGE_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_message_id"` |
| `REFERENCE` | `varchar` |  | [ADEMPIERE.AD_NOTE.REFERENCE](../../../source/data-model/ad/ad_note.md) | `bronze."reference"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_NOTE.AD_TABLE_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_NOTE.RECORD_ID](../../../source/data-model/ad/ad_note.md) | `bronze."record_id"` |
| `PROCESSED` | `boolean` |  | [ADEMPIERE.AD_NOTE.PROCESSED](../../../source/data-model/ad/ad_note.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_NOTE.PROCESSING](../../../source/data-model/ad/ad_note.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_NOTE.DESCRIPTION](../../../source/data-model/ad/ad_note.md) | `bronze."description"` |
| `AD_WF_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID" | [ADEMPIERE.AD_NOTE.AD_WF_ACTIVITY_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_wf_activity_id"` |
| `TEXTMSG` | `varchar` |  | [ADEMPIERE.AD_NOTE.TEXTMSG](../../../source/data-model/ad/ad_note.md) | `bronze."textmsg"` |
| `AD_NOTE_UU` | `varchar` |  | [ADEMPIERE.AD_NOTE.AD_NOTE_UU](../../../source/data-model/ad/ad_note.md) | `bronze."ad_note_uu"` |
| `AD_BROADCASTMESSAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID" | [ADEMPIERE.AD_NOTE.AD_BROADCASTMESSAGE_ID](../../../source/data-model/ad/ad_note.md) | `bronze."ad_broadcastmessage_id"` |

Description is given for 1 of 20 rows only: `AD_TABLE_ID` (AD_Table_ID Definition).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_NOTE_ID` | unique | primary-key | the source's primary key |
| `AD_NOTE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADNOTE |
| `AD_MESSAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_MESSAGE_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key ADMESSAGE_ADNOTE |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADNOTE |
| `AD_WF_ACTIVITY_ID` | relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID" | foreign-key | foreign key ADWFACTIVITY_ADNOTE |
| `AD_BROADCASTMESSAGE_ID` | relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID" | foreign-key | foreign key ADBROADCASTMESSAGE_ADNOTE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_NOTE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_NOTE') }}
)

select
    "AD_NOTE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USER_ID",
    "AD_MESSAGE_ID",
    "REFERENCE",
    "AD_TABLE_ID",
    "RECORD_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "DESCRIPTION",
    "AD_WF_ACTIVITY_ID",
    "TEXTMSG",
    "AD_NOTE_UU",
    "AD_BROADCASTMESSAGE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
