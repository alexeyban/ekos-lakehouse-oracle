---
title: "ADEMPIERE__PP_ORDER_WORKFLOW"
order: 972
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.476b65
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PP_ORDER_WORKFLOW

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_WORKFLOW](../../../source/tables/adempiere.pp_order_workflow.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW` |
| Relation | `silver_ADEMPIERE.PP_ORDER_WORKFLOW` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_WORKFLOW.sql` |
| Materialized | table |
| Key | PP_ORDER_WORKFLOW_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `WORKFLOWTYPE` | `varchar` |  | accepted_values ['M', 'Q', 'S', 'T'] | [ADEMPIERE.PP_ORDER_WORKFLOW.WORKFLOWTYPE](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."workflowtype"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.NAME](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."name"` |
| `AD_TABLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_TABLE_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_table_id"` |
| `AD_WF_NODE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_WF_NODE_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_wf_node_id"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_WF_RESPONSIBLE_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_wf_responsible_id"` |
| `AD_WORKFLOWPROCESSOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_WORKFLOWPROCESSOR_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_workflowprocessor_id"` |
| `AD_WORKFLOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_WORKFLOW_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_workflow_id"` |
| `ACCESSLEVEL` | `varchar` |  | not_null, accepted_values ['1', '2', '3', '4', '6', '7'] | [ADEMPIERE.PP_ORDER_WORKFLOW.ACCESSLEVEL](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."accesslevel"` |
| `AUTHOR` | `varchar` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.AUTHOR](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."author"` |
| `COST` | `decimal(38,0)` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.COST](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."cost"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.CREATED](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.CREATEDBY](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.DESCRIPTION](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."description"` |
| `DOCUMENTNO` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.DOCUMENTNO](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."documentno"` |
| `DURATION` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.DURATION](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."duration"` |
| `DURATIONUNIT` | `varchar` |  | not_null, accepted_values ['D', 'M', 'Y', 'h', 'm', 's'] | [ADEMPIERE.PP_ORDER_WORKFLOW.DURATIONUNIT](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."durationunit"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PP_ORDER_WORKFLOW.ENTITYTYPE](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."entitytype"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.HELP](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.ISACTIVE](../../../source/tables/adempiere.pp_order_workflow.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULT` | `boolean` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.ISDEFAULT](../../../source/tables/adempiere.pp_order_workflow.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LIMIT` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.LIMIT](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."limit"` |
| `MOVINGTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.MOVINGTIME](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."movingtime"` |
| `PP_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."pp_order_id"` |
| `PP_ORDER_NODE_ID` | `bigint` |  | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_NODE_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."pp_order_node_id"` |
| `PP_ORDER_WORKFLOW_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_WORKFLOW_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."pp_order_workflow_id"` |
| `PRIORITY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.PRIORITY](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."priority"` |
| `PROCESSTYPE` | `varchar` |  | accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL'] | [ADEMPIERE.PP_ORDER_WORKFLOW.PROCESSTYPE](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."processtype"` |
| `PUBLISHSTATUS` | `varchar` |  | not_null, accepted_values ['R', 'T', 'U', 'V'] | [ADEMPIERE.PP_ORDER_WORKFLOW.PUBLISHSTATUS](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."publishstatus"` |
| `QTYBATCHSIZE` | `decimal(38,0)` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.QTYBATCHSIZE](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."qtybatchsize"` |
| `QUEUINGTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.QUEUINGTIME](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."queuingtime"` |
| `S_RESOURCE_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_ORDER_WORKFLOW.S_RESOURCE_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."s_resource_id"` |
| `SETUPTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.SETUPTIME](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."setuptime"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.UPDATED](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.UPDATEDBY](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.VALIDFROM](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.VALIDTO](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."validto"` |
| `VALIDATEWORKFLOW` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.VALIDATEWORKFLOW](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."validateworkflow"` |
| `VALUE` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.VALUE](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."value"` |
| `VERSION` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.VERSION](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."version"` |
| `WAITINGTIME` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.WAITINGTIME](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."waitingtime"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_CLIENT_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_client_id"` |
| `WORKINGTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.WORKINGTIME](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."workingtime"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_WORKFLOW.AD_ORG_ID](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."ad_org_id"` |
| `YIELD` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.YIELD](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."yield"` |
| `UNITSCYCLES` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.UNITSCYCLES](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."unitscycles"` |
| `OVERLAPUNITS` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.OVERLAPUNITS](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."overlapunits"` |
| `PP_ORDER_WORKFLOW_UU` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_WORKFLOW.PP_ORDER_WORKFLOW_UU](../../../source/tables/adempiere.pp_order_workflow.md) | `latest."pp_order_workflow_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `WORKFLOWTYPE` | accepted_values ['M', 'Q', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_PPORDERWORKFLOW | — |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_PPORDERWORKFLOW | — |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIBLE_PPORDERWORKFLO | — |
| `AD_WORKFLOWPROCESSOR_ID` | relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID" | foreign-key | foreign key ADWORKFLOWPROCESSOR_PPORDERWOR | — |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_PPORDERWORKFLOW | — |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | accepted_values ['1', '2', '3', '4', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AUTHOR` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DURATION` | not_null | not-null | the source column is NOT NULL | — |
| `DURATIONUNIT` | not_null | not-null | the source column is NOT NULL | — |
| `DURATIONUNIT` | accepted_values ['D', 'M', 'Y', 'h', 'm', 's'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PPORDERWORKFLOW | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `LIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERWORKFLOW | — |
| `PP_ORDER_NODE_ID` | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID" | foreign-key | foreign key PPORDERNODE_PPORDERWORKFLOW | — |
| `PP_ORDER_WORKFLOW_ID` | unique | primary-key | the source's primary key | — |
| `PP_ORDER_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PRIORITY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSTYPE` | accepted_values ['BF', 'CF', 'DR', 'JS', 'MR', 'PL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PUBLISHSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `PUBLISHSTATUS` | accepted_values ['R', 'T', 'U', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPORDERWORKFLOW | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VERSION` | not_null | not-null | the source column is NOT NULL | — |
| `WAITINGTIME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_WORKFLOW') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_WORKFLOW') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_WORKFLOW_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "WORKFLOWTYPE",
    "NAME",
    "AD_TABLE_ID",
    "AD_WF_NODE_ID",
    "AD_WF_RESPONSIBLE_ID",
    "AD_WORKFLOWPROCESSOR_ID",
    "AD_WORKFLOW_ID",
    "ACCESSLEVEL",
    "AUTHOR",
    "COST",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "DOCUMENTNO",
    "DURATION",
    "DURATIONUNIT",
    "ENTITYTYPE",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "LIMIT",
    "MOVINGTIME",
    "PP_ORDER_ID",
    "PP_ORDER_NODE_ID",
    "PP_ORDER_WORKFLOW_ID",
    "PRIORITY",
    "PROCESSTYPE",
    "PUBLISHSTATUS",
    "QTYBATCHSIZE",
    "QUEUINGTIME",
    "S_RESOURCE_ID",
    "SETUPTIME",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    "VALIDATEWORKFLOW",
    "VALUE",
    "VERSION",
    "WAITINGTIME",
    "AD_CLIENT_ID",
    "WORKINGTIME",
    "AD_ORG_ID",
    "YIELD",
    "UNITSCYCLES",
    "OVERLAPUNITS",
    "PP_ORDER_WORKFLOW_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
