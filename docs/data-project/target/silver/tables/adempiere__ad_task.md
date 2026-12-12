---
title: "ADEMPIERE__AD_TASK"
order: 373
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.a8aef3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_TASK

The silver table `silver_ADEMPIERE.AD_TASK` holds the source table `ADEMPIERE.AD_TASK` cleaned and typed for use: 17 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TASK](../../../source/data-model/ad/ad_task.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TASK` |
| Relation | `silver_ADEMPIERE.AD_TASK` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TASK.sql` |
| Materialized | table |
| Key | AD_TASK_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_TASK_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_TASK.AD_TASK_ID](../../../source/data-model/ad/ad_task.md) | `latest."ad_task_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_TASK.AD_CLIENT_ID](../../../source/data-model/ad/ad_task.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_TASK.AD_ORG_ID](../../../source/data-model/ad/ad_task.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_TASK.ISACTIVE](../../../source/data-model/ad/ad_task.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TASK.CREATED](../../../source/data-model/ad/ad_task.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TASK.CREATEDBY](../../../source/data-model/ad/ad_task.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_TASK.UPDATED](../../../source/data-model/ad/ad_task.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_TASK.UPDATEDBY](../../../source/data-model/ad/ad_task.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_TASK.NAME](../../../source/data-model/ad/ad_task.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_TASK.DESCRIPTION](../../../source/data-model/ad/ad_task.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_TASK.HELP](../../../source/data-model/ad/ad_task.md) | `latest."help"` |
| `ACCESSLEVEL` | `varchar` | not_null, accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All | [ADEMPIERE.AD_TASK.ACCESSLEVEL](../../../source/data-model/ad/ad_task.md) | `latest."accesslevel"` |
| `OS_COMMAND` | `varchar` | not_null | [ADEMPIERE.AD_TASK.OS_COMMAND](../../../source/data-model/ad/ad_task.md) | `latest."os_command"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_TASK.ENTITYTYPE](../../../source/data-model/ad/ad_task.md) | `latest."entitytype"` |
| `ISSERVERPROCESS` | `varchar` |  | [ADEMPIERE.AD_TASK.ISSERVERPROCESS](../../../source/data-model/ad/ad_task.md) | `latest."isserverprocess"` |
| `AD_TASK_UU` | `varchar` |  | [ADEMPIERE.AD_TASK.AD_TASK_UU](../../../source/data-model/ad/ad_task.md) | `latest."ad_task_uu"` |
| `AD_CTXHELP_ID` | `bigint` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_TASK.AD_CTXHELP_ID](../../../source/data-model/ad/ad_task.md) | `latest."ad_ctxhelp_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_TASK_ID` | unique | primary-key | the source's primary key |
| `AD_TASK_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key TASKCLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key TASKORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL |
| `ACCESSLEVEL` | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All | code-list | the application model's list (code-declared; the dictionary can add values) |
| `OS_COMMAND` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADTASK |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADTASK |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TASK') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TASK') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TASK_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_TASK_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "ACCESSLEVEL",
    "OS_COMMAND",
    "ENTITYTYPE",
    "ISSERVERPROCESS",
    "AD_TASK_UU",
    "AD_CTXHELP_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
