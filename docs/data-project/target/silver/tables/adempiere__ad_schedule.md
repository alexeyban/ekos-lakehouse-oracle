---
title: "ADEMPIERE__AD_SCHEDULE"
order: 346
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.a358ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_SCHEDULE

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_SCHEDULE](../../../source/tables/adempiere.ad_schedule.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_SCHEDULE` |
| Relation | `silver_ADEMPIERE.AD_SCHEDULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_SCHEDULE.sql` |
| Materialized | table |
| Key | AD_SCHEDULE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULE.AD_CLIENT_ID](../../../source/tables/adempiere.ad_schedule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULE.AD_ORG_ID](../../../source/tables/adempiere.ad_schedule.md) | `latest."ad_org_id"` |
| `AD_SCHEDULE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_ID](../../../source/tables/adempiere.ad_schedule.md) | `latest."ad_schedule_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_SCHEDULE.CREATED](../../../source/tables/adempiere.ad_schedule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULE.CREATEDBY](../../../source/tables/adempiere.ad_schedule.md) | `latest."createdby"` |
| `CRONPATTERN` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULE.CRONPATTERN](../../../source/tables/adempiere.ad_schedule.md) | `latest."cronpattern"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULE.DESCRIPTION](../../../source/tables/adempiere.ad_schedule.md) | `latest."description"` |
| `FREQUENCY` | `bigint` |  |  | [ADEMPIERE.AD_SCHEDULE.FREQUENCY](../../../source/tables/adempiere.ad_schedule.md) | `latest."frequency"` |
| `FREQUENCYTYPE` | `varchar` |  | accepted_values ['D', 'H', 'M'] | [ADEMPIERE.AD_SCHEDULE.FREQUENCYTYPE](../../../source/tables/adempiere.ad_schedule.md) | `latest."frequencytype"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_SCHEDULE.ISACTIVE](../../../source/tables/adempiere.ad_schedule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MONTHDAY` | `bigint` |  |  | [ADEMPIERE.AD_SCHEDULE.MONTHDAY](../../../source/tables/adempiere.ad_schedule.md) | `latest."monthday"` |
| `RUNONLYONIP` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULE.RUNONLYONIP](../../../source/tables/adempiere.ad_schedule.md) | `latest."runonlyonip"` |
| `SCHEDULETYPE` | `varchar` |  | accepted_values ['C', 'F', 'M', 'W'] | [ADEMPIERE.AD_SCHEDULE.SCHEDULETYPE](../../../source/tables/adempiere.ad_schedule.md) | `latest."scheduletype"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_SCHEDULE.UPDATED](../../../source/tables/adempiere.ad_schedule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_SCHEDULE.UPDATEDBY](../../../source/tables/adempiere.ad_schedule.md) | `latest."updatedby"` |
| `WEEKDAY` | `varchar` |  | accepted_values ['1', '2', '3', '4', '5', '6', '7'] | [ADEMPIERE.AD_SCHEDULE.WEEKDAY](../../../source/tables/adempiere.ad_schedule.md) | `latest."weekday"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_SCHEDULE.NAME](../../../source/tables/adempiere.ad_schedule.md) | `latest."name"` |
| `AD_SCHEDULE_UU` | `varchar` |  |  | [ADEMPIERE.AD_SCHEDULE.AD_SCHEDULE_UU](../../../source/tables/adempiere.ad_schedule.md) | `latest."ad_schedule_uu"` |
| `ISIGNOREPROCESSINGTIME` | `boolean` |  | not_null | [ADEMPIERE.AD_SCHEDULE.ISIGNOREPROCESSINGTIME](../../../source/tables/adempiere.ad_schedule.md) | `CASE latest."isignoreprocessingtime" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSYSTEMSCHEDULE` | `boolean` |  | not_null | [ADEMPIERE.AD_SCHEDULE.ISSYSTEMSCHEDULE](../../../source/tables/adempiere.ad_schedule.md) | `CASE latest."issystemschedule" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SCHEDULE_ID` | unique | primary-key | the source's primary key | — |
| `AD_SCHEDULE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `FREQUENCYTYPE` | accepted_values ['D', 'H', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `SCHEDULETYPE` | accepted_values ['C', 'F', 'M', 'W'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `WEEKDAY` | accepted_values ['1', '2', '3', '4', '5', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISIGNOREPROCESSINGTIME` | not_null | not-null | the source column is NOT NULL | — |
| `ISSYSTEMSCHEDULE` | not_null | not-null | the source column is NOT NULL | — |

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
