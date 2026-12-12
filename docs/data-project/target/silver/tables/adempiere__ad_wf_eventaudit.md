---
title: "ADEMPIERE__AD_WF_EVENTAUDIT"
order: 421
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8070eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WF_EVENTAUDIT

The silver table `silver_ADEMPIERE.AD_WF_EVENTAUDIT` holds the source table `ADEMPIERE.AD_WF_EVENTAUDIT` cleaned and typed for use: 23 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_EVENTAUDIT` |
| Relation | `silver_ADEMPIERE.AD_WF_EVENTAUDIT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_EVENTAUDIT.sql` |
| Materialized | table |
| Key | AD_WF_EVENTAUDIT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WF_EVENTAUDIT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_WF_EVENTAUDIT_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_wf_eventaudit_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_CLIENT_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_ORG_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.ISACTIVE](../../../source/data-model/ad/ad_wf_eventaudit.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.CREATED](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.CREATEDBY](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.UPDATED](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.UPDATEDBY](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."updatedby"` |
| `EVENTTYPE` | `varchar` | not_null, accepted values `PC` Process Created, `PX` Process Completed, `SC` State Changed | [ADEMPIERE.AD_WF_EVENTAUDIT.EVENTTYPE](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."eventtype"` |
| `WFSTATE` | `varchar` | not_null, accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended | [ADEMPIERE.AD_WF_EVENTAUDIT.WFSTATE](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."wfstate"` |
| `AD_WF_PROCESS_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID" | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_WF_PROCESS_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_wf_process_id"` |
| `AD_WF_NODE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_WF_NODE_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_wf_node_id"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_TABLE_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.RECORD_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."record_id"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_WF_RESPONSIBLE_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_wf_responsible_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_USER_ID](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_user_id"` |
| `ELAPSEDTIMEMS` | `decimal(38,0)` | not_null | [ADEMPIERE.AD_WF_EVENTAUDIT.ELAPSEDTIMEMS](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."elapsedtimems"` |
| `ATTRIBUTENAME` | `varchar` |  | [ADEMPIERE.AD_WF_EVENTAUDIT.ATTRIBUTENAME](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."attributename"` |
| `OLDVALUE` | `varchar` |  | [ADEMPIERE.AD_WF_EVENTAUDIT.OLDVALUE](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."oldvalue"` |
| `NEWVALUE` | `varchar` |  | [ADEMPIERE.AD_WF_EVENTAUDIT.NEWVALUE](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."newvalue"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_WF_EVENTAUDIT.DESCRIPTION](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."description"` |
| `TEXTMSG` | `varchar` |  | [ADEMPIERE.AD_WF_EVENTAUDIT.TEXTMSG](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."textmsg"` |
| `AD_WF_EVENTAUDIT_UU` | `varchar` |  | [ADEMPIERE.AD_WF_EVENTAUDIT.AD_WF_EVENTAUDIT_UU](../../../source/data-model/ad/ad_wf_eventaudit.md) | `latest."ad_wf_eventaudit_uu"` |

Description is given for 1 of 23 rows only: `AD_TABLE_ID` (AD_Table_ID Definition).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WF_EVENTAUDIT_ID` | unique | primary-key | the source's primary key |
| `AD_WF_EVENTAUDIT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `EVENTTYPE` | not_null | not-null | the source column is NOT NULL |
| `EVENTTYPE` | accepted values `PC` Process Created, `PX` Process Completed, `SC` State Changed | code-list | the application model's list (code-declared; the dictionary can add values) |
| `WFSTATE` | not_null | not-null | the source column is NOT NULL |
| `WFSTATE` | accepted values `CA` Aborted, `CC` Completed, `CT` Terminated, `ON` Not Started, `OR` Running, `OS` Suspended | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_WF_PROCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_PROCESS_ID` | relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID" | foreign-key | foreign key ADWFPROCESS_ADWFEVENTAUDIT |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_ADWFEVENTAUDIT |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADWFEVENTAUDIT |
| `RECORD_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_RESPONSIBLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIB_ADWFEVENTAUDIT |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADWFEVENTAUDIT |
| `ELAPSEDTIMEMS` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WF_EVENTAUDIT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WF_EVENTAUDIT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_WF_EVENTAUDIT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_WF_EVENTAUDIT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "EVENTTYPE",
    "WFSTATE",
    "AD_WF_PROCESS_ID",
    "AD_WF_NODE_ID",
    "AD_TABLE_ID",
    "RECORD_ID",
    "AD_WF_RESPONSIBLE_ID",
    "AD_USER_ID",
    "ELAPSEDTIMEMS",
    "ATTRIBUTENAME",
    "OLDVALUE",
    "NEWVALUE",
    "DESCRIPTION",
    "TEXTMSG",
    "AD_WF_EVENTAUDIT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
