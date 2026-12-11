---
title: "ADEMPIERE__AD_WORKFLOW"
order: 438
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ff0809
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_WORKFLOW

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WORKFLOW](../../../source/tables/adempiere.ad_workflow.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WORKFLOW` |
| Relation | `silver_ADEMPIERE.AD_WORKFLOW` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WORKFLOW.sql` |
| Materialized | table |
| Key | AD_WORKFLOW_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_WORKFLOW_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOW_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_workflow_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_WORKFLOW.AD_CLIENT_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_WORKFLOW.AD_ORG_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_WORKFLOW.ISACTIVE](../../../source/tables/adempiere.ad_workflow.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_WORKFLOW.CREATED](../../../source/tables/adempiere.ad_workflow.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_WORKFLOW.CREATEDBY](../../../source/tables/adempiere.ad_workflow.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_WORKFLOW.UPDATED](../../../source/tables/adempiere.ad_workflow.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_WORKFLOW.UPDATEDBY](../../../source/tables/adempiere.ad_workflow.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_WORKFLOW.NAME](../../../source/tables/adempiere.ad_workflow.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_WORKFLOW.DESCRIPTION](../../../source/tables/adempiere.ad_workflow.md) | `bronze."description"` |
| `ACCESSLEVEL` | `varchar` |  | not_null, accepted_values ['1', '2', '3', '4', '6', '7'] | [ADEMPIERE.AD_WORKFLOW.ACCESSLEVEL](../../../source/tables/adempiere.ad_workflow.md) | `bronze."accesslevel"` |
| `AD_WF_NODE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.AD_WORKFLOW.AD_WF_NODE_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_wf_node_id"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WORKFLOW.ENTITYTYPE](../../../source/tables/adempiere.ad_workflow.md) | `bronze."entitytype"` |
| `DURATIONUNIT` | `varchar` |  | accepted_values ['D', 'M', 'Y', 'h', 'm', 's'] | [ADEMPIERE.AD_WORKFLOW.DURATIONUNIT](../../../source/tables/adempiere.ad_workflow.md) | `bronze."durationunit"` |
| `AUTHOR` | `varchar` |  | not_null | [ADEMPIERE.AD_WORKFLOW.AUTHOR](../../../source/tables/adempiere.ad_workflow.md) | `bronze."author"` |
| `VERSION` | `bigint` |  | not_null | [ADEMPIERE.AD_WORKFLOW.VERSION](../../../source/tables/adempiere.ad_workflow.md) | `bronze."version"` |
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.AD_WORKFLOW.VALIDFROM](../../../source/tables/adempiere.ad_workflow.md) | `bronze."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.AD_WORKFLOW.VALIDTO](../../../source/tables/adempiere.ad_workflow.md) | `bronze."validto"` |
| `PRIORITY` | `bigint` |  |  | [ADEMPIERE.AD_WORKFLOW.PRIORITY](../../../source/tables/adempiere.ad_workflow.md) | `bronze."priority"` |
| `LIMIT` | `bigint` |  |  | [ADEMPIERE.AD_WORKFLOW.LIMIT](../../../source/tables/adempiere.ad_workflow.md) | `bronze."limit"` |
| `DURATION` | `bigint` |  | not_null | [ADEMPIERE.AD_WORKFLOW.DURATION](../../../source/tables/adempiere.ad_workflow.md) | `bronze."duration"` |
| `COST` | `decimal(38,0)` |  | not_null | [ADEMPIERE.AD_WORKFLOW.COST](../../../source/tables/adempiere.ad_workflow.md) | `bronze."cost"` |
| `WORKINGTIME` | `bigint` |  | not_null | [ADEMPIERE.AD_WORKFLOW.WORKINGTIME](../../../source/tables/adempiere.ad_workflow.md) | `bronze."workingtime"` |
| `WAITINGTIME` | `bigint` |  | not_null | [ADEMPIERE.AD_WORKFLOW.WAITINGTIME](../../../source/tables/adempiere.ad_workflow.md) | `bronze."waitingtime"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.AD_WORKFLOW.AD_WF_RESPONSIBLE_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_wf_responsible_id"` |
| `PUBLISHSTATUS` | `varchar` |  | not_null, accepted_values ['R', 'T', 'U', 'V'] | [ADEMPIERE.AD_WORKFLOW.PUBLISHSTATUS](../../../source/tables/adempiere.ad_workflow.md) | `bronze."publishstatus"` |
| `AD_WORKFLOWPROCESSOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID" | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOWPROCESSOR_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_workflowprocessor_id"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.AD_WORKFLOW.VALUE](../../../source/tables/adempiere.ad_workflow.md) | `bronze."value"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.AD_WORKFLOW.ISDEFAULT](../../../source/tables/adempiere.ad_workflow.md) | `CASE bronze."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_WORKFLOW.AD_TABLE_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_table_id"` |
| `VALIDATEWORKFLOW` | `varchar` |  |  | [ADEMPIERE.AD_WORKFLOW.VALIDATEWORKFLOW](../../../source/tables/adempiere.ad_workflow.md) | `bronze."validateworkflow"` |
| `WORKFLOWTYPE` | `varchar` |  | not_null, accepted_values ['G', 'M', 'P', 'Q', 'V', 'W'] | [ADEMPIERE.AD_WORKFLOW.WORKFLOWTYPE](../../../source/tables/adempiere.ad_workflow.md) | `bronze."workflowtype"` |
| `DOCVALUELOGIC` | `varchar` |  |  | [ADEMPIERE.AD_WORKFLOW.DOCVALUELOGIC](../../../source/tables/adempiere.ad_workflow.md) | `bronze."docvaluelogic"` |
| `ISVALID` | `boolean` |  | not_null | [ADEMPIERE.AD_WORKFLOW.ISVALID](../../../source/tables/adempiere.ad_workflow.md) | `CASE bronze."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `S_RESOURCE_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.AD_WORKFLOW.S_RESOURCE_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."s_resource_id"` |
| `SETUPTIME` | `bigint` |  |  | [ADEMPIERE.AD_WORKFLOW.SETUPTIME](../../../source/tables/adempiere.ad_workflow.md) | `bronze."setuptime"` |
| `MOVINGTIME` | `bigint` |  |  | [ADEMPIERE.AD_WORKFLOW.MOVINGTIME](../../../source/tables/adempiere.ad_workflow.md) | `bronze."movingtime"` |
| `PROCESSTYPE` | `varchar` |  | accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL'] | [ADEMPIERE.AD_WORKFLOW.PROCESSTYPE](../../../source/tables/adempiere.ad_workflow.md) | `bronze."processtype"` |
| `DOCUMENTNO` | `varchar` |  |  | [ADEMPIERE.AD_WORKFLOW.DOCUMENTNO](../../../source/tables/adempiere.ad_workflow.md) | `bronze."documentno"` |
| `QTYBATCHSIZE` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_WORKFLOW.QTYBATCHSIZE](../../../source/tables/adempiere.ad_workflow.md) | `bronze."qtybatchsize"` |
| `QUEUINGTIME` | `bigint` |  |  | [ADEMPIERE.AD_WORKFLOW.QUEUINGTIME](../../../source/tables/adempiere.ad_workflow.md) | `bronze."queuingtime"` |
| `ISBETAFUNCTIONALITY` | `boolean` |  | not_null | [ADEMPIERE.AD_WORKFLOW.ISBETAFUNCTIONALITY](../../../source/tables/adempiere.ad_workflow.md) | `CASE bronze."isbetafunctionality" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `YIELD` | `bigint` |  |  | [ADEMPIERE.AD_WORKFLOW.YIELD](../../../source/tables/adempiere.ad_workflow.md) | `bronze."yield"` |
| `UNITSCYCLES` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_WORKFLOW.UNITSCYCLES](../../../source/tables/adempiere.ad_workflow.md) | `bronze."unitscycles"` |
| `OVERLAPUNITS` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_WORKFLOW.OVERLAPUNITS](../../../source/tables/adempiere.ad_workflow.md) | `bronze."overlapunits"` |
| `AD_WORKFLOW_UU` | `varchar` |  |  | [ADEMPIERE.AD_WORKFLOW.AD_WORKFLOW_UU](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_workflow_uu"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_WORKFLOW.HELP](../../../source/tables/adempiere.ad_workflow.md) | `bronze."help"` |
| `AD_CTXHELP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_WORKFLOW.AD_CTXHELP_ID](../../../source/tables/adempiere.ad_workflow.md) | `bronze."ad_ctxhelp_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_WORKFLOW_ID` | unique | primary-key | the source's primary key | — |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key WORKFLOWCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key WORKFLOWORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | accepted_values ['1', '2', '3', '4', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_ADWORKFLOW | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWORKFLOW | — |
| `DURATIONUNIT` | accepted_values ['D', 'M', 'Y', 'h', 'm', 's'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AUTHOR` | not_null | not-null | the source column is NOT NULL | — |
| `VERSION` | not_null | not-null | the source column is NOT NULL | — |
| `DURATION` | not_null | not-null | the source column is NOT NULL | — |
| `COST` | not_null | not-null | the source column is NOT NULL | — |
| `WORKINGTIME` | not_null | not-null | the source column is NOT NULL | — |
| `WAITINGTIME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIBLE_ADWORKFLOW | — |
| `PUBLISHSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `PUBLISHSTATUS` | accepted_values ['R', 'T', 'U', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_WORKFLOWPROCESSOR_ID` | relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID" | foreign-key | foreign key ADWORKFLOWPROCESSOR_ADWF | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADWORKFLOW | — |
| `WORKFLOWTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `WORKFLOWTYPE` | accepted_values ['G', 'M', 'P', 'Q', 'V', 'W'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_ADWORKFLOW | — |
| `PROCESSTYPE` | accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISBETAFUNCTIONALITY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADWORKFLOW | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WORKFLOW') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WORKFLOW') }}
)

select
    "AD_WORKFLOW_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "ACCESSLEVEL",
    "AD_WF_NODE_ID",
    "ENTITYTYPE",
    "DURATIONUNIT",
    "AUTHOR",
    "VERSION",
    "VALIDFROM",
    "VALIDTO",
    "PRIORITY",
    "LIMIT",
    "DURATION",
    "COST",
    "WORKINGTIME",
    "WAITINGTIME",
    "AD_WF_RESPONSIBLE_ID",
    "PUBLISHSTATUS",
    "AD_WORKFLOWPROCESSOR_ID",
    "VALUE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "AD_TABLE_ID",
    "VALIDATEWORKFLOW",
    "WORKFLOWTYPE",
    "DOCVALUELOGIC",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "S_RESOURCE_ID",
    "SETUPTIME",
    "MOVINGTIME",
    "PROCESSTYPE",
    "DOCUMENTNO",
    "QTYBATCHSIZE",
    "QUEUINGTIME",
    case "ISBETAFUNCTIONALITY" when 'Y' then true when 'N' then false end as "ISBETAFUNCTIONALITY",
    "YIELD",
    "UNITSCYCLES",
    "OVERLAPUNITS",
    "AD_WORKFLOW_UU",
    "HELP",
    "AD_CTXHELP_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
