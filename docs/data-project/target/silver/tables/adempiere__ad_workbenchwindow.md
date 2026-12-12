---
title: "ADEMPIERE__AD_WORKBENCHWINDOW"
order: 436
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8db4e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WORKBENCHWINDOW

The silver table `silver_ADEMPIERE.AD_WORKBENCHWINDOW` holds the source table `ADEMPIERE.AD_WORKBENCHWINDOW` cleaned and typed for use: 17 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WORKBENCHWINDOW` |
| Relation | `silver_ADEMPIERE.AD_WORKBENCHWINDOW` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WORKBENCHWINDOW.sql` |
| Materialized | table |
| Key | AD_WORKBENCHWINDOW_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WORKBENCHWINDOW_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_WORKBENCHWINDOW_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_workbenchwindow_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_CLIENT_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_ORG_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.ISACTIVE](../../../source/data-model/ad/ad_workbenchwindow.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.CREATED](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.CREATEDBY](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.UPDATED](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.UPDATEDBY](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."updatedby"` |
| `AD_WORKBENCH_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_WORKBENCH_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_workbench_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.SEQNO](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."seqno"` |
| `ISPRIMARY` | `boolean` | not_null | [ADEMPIERE.AD_WORKBENCHWINDOW.ISPRIMARY](../../../source/data-model/ad/ad_workbenchwindow.md) | `CASE latest."isprimary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_WINDOW_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_window_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_FORM_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_form_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_PROCESS_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_process_id"` |
| `AD_TASK_ID` | `bigint` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_TASK_ID](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_task_id"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WORKBENCHWINDOW.ENTITYTYPE](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."entitytype"` |
| `AD_WORKBENCHWINDOW_UU` | `varchar` |  | [ADEMPIERE.AD_WORKBENCHWINDOW.AD_WORKBENCHWINDOW_UU](../../../source/data-model/ad/ad_workbenchwindow.md) | `latest."ad_workbenchwindow_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WORKBENCHWINDOW_ID` | unique | primary-key | the source's primary key |
| `AD_WORKBENCHWINDOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKBENCH_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKBENCH_ID` | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID" | foreign-key | foreign key ADWORKBENCH_ADWORKBENCHWINDOW |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `ISPRIMARY` | not_null | not-null | the source column is NOT NULL |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADWORKBENCHWINDOW |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADWORKBENCHWINDOW |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADWORKBENCHWINDOW |
| `AD_TASK_ID` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | foreign-key | foreign key ADTASK_ADWORKBENCHWINDOW |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWORKBENCHWINDOW |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WORKBENCHWINDOW') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WORKBENCHWINDOW') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_WORKBENCHWINDOW_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_WORKBENCHWINDOW_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_WORKBENCH_ID",
    "SEQNO",
    case "ISPRIMARY" when 'Y' then true when 'N' then false end as "ISPRIMARY",
    "AD_WINDOW_ID",
    "AD_FORM_ID",
    "AD_PROCESS_ID",
    "AD_TASK_ID",
    "ENTITYTYPE",
    "AD_WORKBENCHWINDOW_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
