---
title: "ADEMPIERE__AD_WF_PROCESS"
order: 427
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cc1f74
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WF_PROCESS

The silver table `silver_ADEMPIERE.AD_WF_PROCESS` holds the source table `ADEMPIERE.AD_WF_PROCESS` cleaned and typed for use: 20 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_PROCESS` |
| Relation | `silver_ADEMPIERE.AD_WF_PROCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_PROCESS.sql` |
| Materialized | table |
| Key | AD_WF_PROCESS_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WF_PROCESS_ID` | `bigint` | unique, not_null, relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_WF_PROCESS_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_wf_process_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_CLIENT_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_ORG_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WF_PROCESS.ISACTIVE](../../../source/data-model/ad/ad_wf_process.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_PROCESS.CREATED](../../../source/data-model/ad/ad_wf_process.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_PROCESS.CREATEDBY](../../../source/data-model/ad/ad_wf_process.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_PROCESS.UPDATED](../../../source/data-model/ad/ad_wf_process.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_PROCESS.UPDATEDBY](../../../source/data-model/ad/ad_wf_process.md) | `latest."updatedby"` |
| `AD_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_WORKFLOW_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_workflow_id"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_WF_RESPONSIBLE_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_wf_responsible_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_USER_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_user_id"` |
| `WFSTATE` | `varchar` | not_null, accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended | [ADEMPIERE.AD_WF_PROCESS.WFSTATE](../../../source/data-model/ad/ad_wf_process.md) | `latest."wfstate"` |
| `AD_MESSAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_MESSAGE_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_message_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_WF_PROCESS.PROCESSING](../../../source/data-model/ad/ad_wf_process.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.AD_WF_PROCESS.PROCESSED](../../../source/data-model/ad/ad_wf_process.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TEXTMSG` | `varchar` |  | [ADEMPIERE.AD_WF_PROCESS.TEXTMSG](../../../source/data-model/ad/ad_wf_process.md) | `latest."textmsg"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_WF_PROCESS.AD_TABLE_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_PROCESS.RECORD_ID](../../../source/data-model/ad/ad_wf_process.md) | `latest."record_id"` |
| `PRIORITY` | `bigint` |  | [ADEMPIERE.AD_WF_PROCESS.PRIORITY](../../../source/data-model/ad/ad_wf_process.md) | `latest."priority"` |
| `AD_WF_PROCESS_UU` | `varchar` |  | [ADEMPIERE.AD_WF_PROCESS.AD_WF_PROCESS_UU](../../../source/data-model/ad/ad_wf_process.md) | `latest."ad_wf_process_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WF_PROCESS_ID` | unique | primary-key | the source's primary key |
| `AD_WF_PROCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_PROCESS_ID` | relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID" | foreign-key | foreign key ADWFPROCESS_ADWFPROCESS |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key WF_INSTANCECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key WF_INSTANCEORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADWFPROCESS |
| `AD_WF_RESPONSIBLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIBLE_ADWFPROCESS |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADWFPROCESS |
| `WFSTATE` | not_null | not-null | the source column is NOT NULL |
| `WFSTATE` | accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_MESSAGE_ID` | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID" | foreign-key | foreign key ADMESSAGE_ADWFPROCESS |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADWFPROCESS |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WF_PROCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WF_PROCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_WF_PROCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_WF_PROCESS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_WORKFLOW_ID",
    "AD_WF_RESPONSIBLE_ID",
    "AD_USER_ID",
    "WFSTATE",
    "AD_MESSAGE_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "TEXTMSG",
    "AD_TABLE_ID",
    "RECORD_ID",
    "PRIORITY",
    "AD_WF_PROCESS_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
