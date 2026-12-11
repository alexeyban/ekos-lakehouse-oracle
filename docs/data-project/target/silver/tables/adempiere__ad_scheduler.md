---
title: "ADEMPIERE__AD_SCHEDULER"
order: 347
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.cde15e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_SCHEDULER

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SCHEDULER](../../../source/tables/adempiere.ad_scheduler.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SCHEDULER` |
| Relation | `silver_ADEMPIERE.AD_SCHEDULER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SCHEDULER.sql` |
| Materialized | table |
| Key | AD_SCHEDULER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_SCHEDULER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_SCHEDULER.AD_SCHEDULER_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_scheduler_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULER.AD_CLIENT_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULER.AD_ORG_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_SCHEDULER.ISACTIVE](../../../source/tables/adempiere.ad_scheduler.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_SCHEDULER.CREATED](../../../source/tables/adempiere.ad_scheduler.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULER.CREATEDBY](../../../source/tables/adempiere.ad_scheduler.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_SCHEDULER.UPDATED](../../../source/tables/adempiere.ad_scheduler.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULER.UPDATEDBY](../../../source/tables/adempiere.ad_scheduler.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_SCHEDULER.NAME](../../../source/tables/adempiere.ad_scheduler.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULER.DESCRIPTION](../../../source/tables/adempiere.ad_scheduler.md) | `latest."description"` |
| `AD_PROCESS_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_SCHEDULER.AD_PROCESS_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_process_id"` |
| `FREQUENCYTYPE` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULER.FREQUENCYTYPE](../../../source/tables/adempiere.ad_scheduler.md) | `latest."frequencytype"` |
| `FREQUENCY` | `bigint` |  |  | [ADEMPIERE.AD_SCHEDULER.FREQUENCY](../../../source/tables/adempiere.ad_scheduler.md) | `latest."frequency"` |
| `DATELASTRUN` | `timestamp(6) with time zone` |  |  | [ADEMPIERE.AD_SCHEDULER.DATELASTRUN](../../../source/tables/adempiere.ad_scheduler.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6) with time zone` |  |  | [ADEMPIERE.AD_SCHEDULER.DATENEXTRUN](../../../source/tables/adempiere.ad_scheduler.md) | `latest."datenextrun"` |
| `SUPERVISOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_SCHEDULER.SUPERVISOR_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."supervisor_id"` |
| `KEEPLOGDAYS` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULER.KEEPLOGDAYS](../../../source/tables/adempiere.ad_scheduler.md) | `latest."keeplogdays"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_SCHEDULER.PROCESSING](../../../source/tables/adempiere.ad_scheduler.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `WEEKDAY` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULER.WEEKDAY](../../../source/tables/adempiere.ad_scheduler.md) | `latest."weekday"` |
| `SCHEDULETYPE` | `varchar` |  | not_null | [ADEMPIERE.AD_SCHEDULER.SCHEDULETYPE](../../../source/tables/adempiere.ad_scheduler.md) | `latest."scheduletype"` |
| `MONTHDAY` | `bigint` |  |  | [ADEMPIERE.AD_SCHEDULER.MONTHDAY](../../../source/tables/adempiere.ad_scheduler.md) | `latest."monthday"` |
| `ISIGNOREPROCESSINGTIME` | `boolean` |  |  | [ADEMPIERE.AD_SCHEDULER.ISIGNOREPROCESSINGTIME](../../../source/tables/adempiere.ad_scheduler.md) | `CASE latest."isignoreprocessingtime" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CRONPATTERN` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULER.CRONPATTERN](../../../source/tables/adempiere.ad_scheduler.md) | `latest."cronpattern"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_SCHEDULER.AD_TABLE_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  |  | [ADEMPIERE.AD_SCHEDULER.RECORD_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."record_id"` |
| `AD_SCHEDULER_UU` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULER.AD_SCHEDULER_UU](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_scheduler_uu"` |
| `AD_SCHEDULE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | [ADEMPIERE.AD_SCHEDULER.AD_SCHEDULE_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_schedule_id"` |
| `R_MAILTEXT_ID` | `bigint` |  | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_SCHEDULER.R_MAILTEXT_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."r_mailtext_id"` |
| `REPORTOUTPUTTYPE` | `varchar` |  | accepted_values ['CSV', 'HTML', 'PDF', 'XLS', 'XLSX'] | [ADEMPIERE.AD_SCHEDULER.REPORTOUTPUTTYPE](../../../source/tables/adempiere.ad_scheduler.md) | `latest."reportoutputtype"` |
| `AD_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_SCHEDULER.AD_PRINTFORMAT_ID](../../../source/tables/adempiere.ad_scheduler.md) | `latest."ad_printformat_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_SCHEDULER_ID` | unique | primary-key | the source's primary key | — |
| `AD_SCHEDULER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADSCHEDULER | — |
| `SUPERVISOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADSCHEDULER | — |
| `KEEPLOGDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `SCHEDULETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADSCHEDULER | — |
| `AD_SCHEDULE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SCHEDULE_ID` | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | foreign-key | foreign key ADSCHEDULE_ADSCHEDULER | — |
| `R_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_ADSCHEDULER | — |
| `REPORTOUTPUTTYPE` | accepted_values ['CSV', 'HTML', 'PDF', 'XLS', 'XLSX'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_ADSCHEDULER | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_SCHEDULER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_SCHEDULER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_SCHEDULER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_SCHEDULER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "AD_PROCESS_ID",
    "FREQUENCYTYPE",
    "FREQUENCY",
    "DATELASTRUN",
    "DATENEXTRUN",
    "SUPERVISOR_ID",
    "KEEPLOGDAYS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "WEEKDAY",
    "SCHEDULETYPE",
    "MONTHDAY",
    case "ISIGNOREPROCESSINGTIME" when 'Y' then true when 'N' then false end as "ISIGNOREPROCESSINGTIME",
    "CRONPATTERN",
    "AD_TABLE_ID",
    "RECORD_ID",
    "AD_SCHEDULER_UU",
    "AD_SCHEDULE_ID",
    "R_MAILTEXT_ID",
    "REPORTOUTPUTTYPE",
    "AD_PRINTFORMAT_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
