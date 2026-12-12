---
title: "ADEMPIERE__AD_ALERTPROCESSOR"
order: 201
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.129f7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ALERTPROCESSOR

The silver table `silver_ADEMPIERE.AD_ALERTPROCESSOR` holds the source table `ADEMPIERE.AD_ALERTPROCESSOR` cleaned and typed for use: 19 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ALERTPROCESSOR](../../../source/data-model/ad/ad_alertprocessor.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR` |
| Relation | `silver_ADEMPIERE.AD_ALERTPROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ALERTPROCESSOR.sql` |
| Materialized | table |
| Key | AD_ALERTPROCESSOR_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ALERTPROCESSOR_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ALERTPROCESSOR.AD_ALERTPROCESSOR_ID](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."ad_alertprocessor_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.AD_CLIENT_ID](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.AD_ORG_ID](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.ISACTIVE](../../../source/data-model/ad/ad_alertprocessor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.CREATED](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.CREATEDBY](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.UPDATED](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.UPDATEDBY](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.NAME](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ALERTPROCESSOR.DESCRIPTION](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."description"` |
| `FREQUENCYTYPE` | `varchar` |  | [ADEMPIERE.AD_ALERTPROCESSOR.FREQUENCYTYPE](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."frequencytype"` |
| `FREQUENCY` | `bigint` |  | [ADEMPIERE.AD_ALERTPROCESSOR.FREQUENCY](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."frequency"` |
| `DATELASTRUN` | `timestamp(6)` |  | [ADEMPIERE.AD_ALERTPROCESSOR.DATELASTRUN](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  | [ADEMPIERE.AD_ALERTPROCESSOR.DATENEXTRUN](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."datenextrun"` |
| `SUPERVISOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_ALERTPROCESSOR.SUPERVISOR_ID](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."supervisor_id"` |
| `KEEPLOGDAYS` | `bigint` | not_null | [ADEMPIERE.AD_ALERTPROCESSOR.KEEPLOGDAYS](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."keeplogdays"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_ALERTPROCESSOR.PROCESSING](../../../source/data-model/ad/ad_alertprocessor.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ALERTPROCESSOR_UU` | `varchar` |  | [ADEMPIERE.AD_ALERTPROCESSOR.AD_ALERTPROCESSOR_UU](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."ad_alertprocessor_uu"` |
| `AD_SCHEDULE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | [ADEMPIERE.AD_ALERTPROCESSOR.AD_SCHEDULE_ID](../../../source/data-model/ad/ad_alertprocessor.md) | `latest."ad_schedule_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ALERTPROCESSOR_ID` | unique | primary-key | the source's primary key |
| `AD_ALERTPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SUPERVISOR_ID` | not_null | not-null | the source column is NOT NULL |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CALERTPROCESSOR |
| `KEEPLOGDAYS` | not_null | not-null | the source column is NOT NULL |
| `AD_SCHEDULE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_SCHEDULE_ID` | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | foreign-key | foreign key ADSCHEDULE_ADALERTPROCESSOR |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ALERTPROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ALERTPROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ALERTPROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ALERTPROCESSOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "FREQUENCYTYPE",
    "FREQUENCY",
    "DATELASTRUN",
    "DATENEXTRUN",
    "SUPERVISOR_ID",
    "KEEPLOGDAYS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_ALERTPROCESSOR_UU",
    "AD_SCHEDULE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
