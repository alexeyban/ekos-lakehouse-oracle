---
title: "ADEMPIERE__AD_SCHEDULE"
order: 346
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.40a9a0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_SCHEDULE

The silver table `silver_ADEMPIERE.AD_SCHEDULE` holds the source table `ADEMPIERE.AD_SCHEDULE` cleaned and typed for use: 20 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SCHEDULE` |
| Relation | `silver_ADEMPIERE.AD_SCHEDULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SCHEDULE.sql` |
| Materialized | table |
| Key | AD_SCHEDULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULE.AD_CLIENT_ID](../../../source/data-model/ad/ad_schedule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULE.AD_ORG_ID](../../../source/data-model/ad/ad_schedule.md) | `latest."ad_org_id"` |
| `AD_SCHEDULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../../source/data-model/ad/ad_schedule.md) | `latest."ad_schedule_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SCHEDULE.CREATED](../../../source/data-model/ad/ad_schedule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULE.CREATEDBY](../../../source/data-model/ad/ad_schedule.md) | `latest."createdby"` |
| `CRONPATTERN` | `varchar` |  | [ADEMPIERE.AD_SCHEDULE.CRONPATTERN](../../../source/data-model/ad/ad_schedule.md) | `latest."cronpattern"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_SCHEDULE.DESCRIPTION](../../../source/data-model/ad/ad_schedule.md) | `latest."description"` |
| `FREQUENCY` | `bigint` |  | [ADEMPIERE.AD_SCHEDULE.FREQUENCY](../../../source/data-model/ad/ad_schedule.md) | `latest."frequency"` |
| `FREQUENCYTYPE` | `varchar` | accepted values `D` Day, `H` Hour, `M` Minute | [ADEMPIERE.AD_SCHEDULE.FREQUENCYTYPE](../../../source/data-model/ad/ad_schedule.md) | `latest."frequencytype"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_SCHEDULE.ISACTIVE](../../../source/data-model/ad/ad_schedule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MONTHDAY` | `bigint` |  | [ADEMPIERE.AD_SCHEDULE.MONTHDAY](../../../source/data-model/ad/ad_schedule.md) | `latest."monthday"` |
| `RUNONLYONIP` | `varchar` |  | [ADEMPIERE.AD_SCHEDULE.RUNONLYONIP](../../../source/data-model/ad/ad_schedule.md) | `latest."runonlyonip"` |
| `SCHEDULETYPE` | `varchar` | accepted values `C` Cron Scheduling Pattern, `F` Frequency, `M` Month Day, `W` Week Day | [ADEMPIERE.AD_SCHEDULE.SCHEDULETYPE](../../../source/data-model/ad/ad_schedule.md) | `latest."scheduletype"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_SCHEDULE.UPDATED](../../../source/data-model/ad/ad_schedule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_SCHEDULE.UPDATEDBY](../../../source/data-model/ad/ad_schedule.md) | `latest."updatedby"` |
| `WEEKDAY` | `varchar` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | [ADEMPIERE.AD_SCHEDULE.WEEKDAY](../../../source/data-model/ad/ad_schedule.md) | `latest."weekday"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_SCHEDULE.NAME](../../../source/data-model/ad/ad_schedule.md) | `latest."name"` |
| `AD_SCHEDULE_UU` | `varchar` |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_UU](../../../source/data-model/ad/ad_schedule.md) | `latest."ad_schedule_uu"` |
| `ISIGNOREPROCESSINGTIME` | `boolean` | not_null | [ADEMPIERE.AD_SCHEDULE.ISIGNOREPROCESSINGTIME](../../../source/data-model/ad/ad_schedule.md) | `CASE latest."isignoreprocessingtime" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSYSTEMSCHEDULE` | `boolean` | not_null | [ADEMPIERE.AD_SCHEDULE.ISSYSTEMSCHEDULE](../../../source/data-model/ad/ad_schedule.md) | `CASE latest."issystemschedule" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_SCHEDULE_ID` | unique | primary-key | the source's primary key |
| `AD_SCHEDULE_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `FREQUENCYTYPE` | accepted values `D` Day, `H` Hour, `M` Minute | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `SCHEDULETYPE` | accepted values `C` Cron Scheduling Pattern, `F` Frequency, `M` Month Day, `W` Week Day | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `WEEKDAY` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | code-list | the application model's list (code-declared; the dictionary can add values) |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISIGNOREPROCESSINGTIME` | not_null | not-null | the source column is NOT NULL |
| `ISSYSTEMSCHEDULE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_SCHEDULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_SCHEDULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_SCHEDULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_SCHEDULE_ID",
    "CREATED",
    "CREATEDBY",
    "CRONPATTERN",
    "DESCRIPTION",
    "FREQUENCY",
    "FREQUENCYTYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "MONTHDAY",
    "RUNONLYONIP",
    "SCHEDULETYPE",
    "UPDATED",
    "UPDATEDBY",
    "WEEKDAY",
    "NAME",
    "AD_SCHEDULE_UU",
    case "ISIGNOREPROCESSINGTIME" when 'Y' then true when 'N' then false end as "ISIGNOREPROCESSINGTIME",
    case "ISSYSTEMSCHEDULE" when 'Y' then true when 'N' then false end as "ISSYSTEMSCHEDULE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
