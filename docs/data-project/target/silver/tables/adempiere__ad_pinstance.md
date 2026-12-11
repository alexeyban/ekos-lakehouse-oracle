---
title: "ADEMPIERE__AD_PINSTANCE"
order: 297
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.fa8884
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_PINSTANCE

Internal Process Table

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PINSTANCE](../../../source/tables/adempiere.ad_pinstance.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PINSTANCE` |
| Relation | `silver_ADEMPIERE.AD_PINSTANCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PINSTANCE.sql` |
| Materialized | table |
| Key | AD_PINSTANCE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_PINSTANCE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_PINSTANCE.AD_PINSTANCE_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_pinstance_id"` |
| `AD_PROCESS_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PINSTANCE.AD_PROCESS_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_process_id"` |
| `RECORD_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_PINSTANCE.RECORD_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."record_id"` |
| `ISPROCESSING` | `boolean` |  | not_null | [ADEMPIERE.AD_PINSTANCE.ISPROCESSING](../../../source/tables/adempiere.ad_pinstance.md) | `CASE bronze."isprocessing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PINSTANCE.CREATED](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."created"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_PINSTANCE.AD_USER_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_user_id"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_PINSTANCE.UPDATED](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."updated"` |
| `RESULT` | `bigint` | 0 = Error, 1 = Success |  | [ADEMPIERE.AD_PINSTANCE.RESULT](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."result"` |
| `ERRORMSG` | `varchar` | Not just Error Messages |  | [ADEMPIERE.AD_PINSTANCE.ERRORMSG](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."errormsg"` |
| `AD_CLIENT_ID` | `bigint` |  |  | [ADEMPIERE.AD_PINSTANCE.AD_CLIENT_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  |  | [ADEMPIERE.AD_PINSTANCE.AD_ORG_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_org_id"` |
| `CREATEDBY` | `bigint` |  |  | [ADEMPIERE.AD_PINSTANCE.CREATEDBY](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."createdby"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_PINSTANCE.UPDATEDBY](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."updatedby"` |
| `ISACTIVE` | `boolean` |  |  | [ADEMPIERE.AD_PINSTANCE.ISACTIVE](../../../source/tables/adempiere.ad_pinstance.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PINSTANCE_UU` | `varchar` |  |  | [ADEMPIERE.AD_PINSTANCE.AD_PINSTANCE_UU](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_pinstance_uu"` |
| `ISRUNASJOB` | `boolean` |  |  | [ADEMPIERE.AD_PINSTANCE.ISRUNASJOB](../../../source/tables/adempiere.ad_pinstance.md) | `CASE bronze."isrunasjob" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NOTIFICATIONTYPE` | `varchar` |  | accepted_values ['B', 'E', 'N', 'X'] | [ADEMPIERE.AD_PINSTANCE.NOTIFICATIONTYPE](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."notificationtype"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_PINSTANCE.NAME](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."name"` |
| `REPORTTYPE` | `varchar` |  |  | [ADEMPIERE.AD_PINSTANCE.REPORTTYPE](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."reporttype"` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PINSTANCE.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_printformat_id"` |
| `ISSUMMARY` | `boolean` |  |  | [ADEMPIERE.AD_PINSTANCE.ISSUMMARY](../../../source/tables/adempiere.ad_pinstance.md) | `CASE bronze."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_LANGUAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE_ID" | [ADEMPIERE.AD_PINSTANCE.AD_LANGUAGE_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_language_id"` |
| `AD_SESSION_ID` | `bigint` |  | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID" | [ADEMPIERE.AD_PINSTANCE.AD_SESSION_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_session_id"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PINSTANCE.AD_TABLE_ID](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."ad_table_id"` |
| `RECORD_UU` | `varchar` |  |  | [ADEMPIERE.AD_PINSTANCE.RECORD_UU](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."record_uu"` |
| `JSONDATA` | `varchar` |  |  | [ADEMPIERE.AD_PINSTANCE.JSONDATA](../../../source/tables/adempiere.ad_pinstance.md) | `bronze."jsondata"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_PINSTANCE_ID` | unique | primary-key | the source's primary key | — |
| `AD_PINSTANCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADPINSTANCE | — |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISPROCESSING` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PINSTANCE | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NOTIFICATIONTYPE` | accepted_values ['B', 'E', 'N', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_ADPINSTANCE | — |
| `AD_LANGUAGE_ID` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE_ID" | foreign-key | foreign key ADLANGUAGE_ADPINSTANCE | — |
| `AD_SESSION_ID` | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID" | foreign-key | foreign key ADSESSION_ADPINSTANCE | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADPINSTANCE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PINSTANCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PINSTANCE') }}
)

select
    "AD_PINSTANCE_ID",
    "AD_PROCESS_ID",
    "RECORD_ID",
    case "ISPROCESSING" when 'Y' then true when 'N' then false end as "ISPROCESSING",
    "CREATED",
    "AD_USER_ID",
    "UPDATED",
    "RESULT",
    "ERRORMSG",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATEDBY",
    "UPDATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "AD_PINSTANCE_UU",
    case "ISRUNASJOB" when 'Y' then true when 'N' then false end as "ISRUNASJOB",
    "NOTIFICATIONTYPE",
    "NAME",
    "REPORTTYPE",
    "AD_PRINTFORMAT_ID",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    "AD_LANGUAGE_ID",
    "AD_SESSION_ID",
    "AD_TABLE_ID",
    "RECORD_UU",
    "JSONDATA",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
