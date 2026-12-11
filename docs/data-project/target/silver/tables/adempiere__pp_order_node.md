---
title: "ADEMPIERE__PP_ORDER_NODE"
order: 967
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b0af4e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PP_ORDER_NODE

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_NODE](../../../source/tables/adempiere.pp_order_node.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_NODE` |
| Relation | `silver_ADEMPIERE.PP_ORDER_NODE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_NODE.sql` |
| Materialized | table |
| Key | PP_ORDER_NODE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.NAME](../../../source/tables/adempiere.pp_order_node.md) | `latest."name"` |
| `AD_COLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_COLUMN_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_column_id"` |
| `AD_FORM_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_FORM_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_form_id"` |
| `AD_IMAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_IMAGE_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_image_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.AD_ORG_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_org_id"` |
| `AD_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_PROCESS_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_process_id"` |
| `AD_TASK_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_TASK_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_task_id"` |
| `AD_WF_BLOCK_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WF_BLOCK_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_wf_block_id"` |
| `AD_WF_NODE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WF_NODE_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_wf_node_id"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WF_RESPONSIBLE_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_wf_responsible_id"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WINDOW_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_window_id"` |
| `AD_WORKFLOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WORKFLOW_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_workflow_id"` |
| `ACTION` | `varchar` |  | not_null, accepted_values ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z'] | [ADEMPIERE.PP_ORDER_NODE.ACTION](../../../source/tables/adempiere.pp_order_node.md) | `latest."action"` |
| `ATTRIBUTENAME` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODE.ATTRIBUTENAME](../../../source/tables/adempiere.pp_order_node.md) | `latest."attributename"` |
| `ATTRIBUTEVALUE` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODE.ATTRIBUTEVALUE](../../../source/tables/adempiere.pp_order_node.md) | `latest."attributevalue"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PP_ORDER_NODE.C_BPARTNER_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."c_bpartner_id"` |
| `COST` | `decimal(38,0)` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.COST](../../../source/tables/adempiere.pp_order_node.md) | `latest."cost"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.CREATED](../../../source/tables/adempiere.pp_order_node.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.CREATEDBY](../../../source/tables/adempiere.pp_order_node.md) | `latest."createdby"` |
| `DATEFINISH` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_NODE.DATEFINISH](../../../source/tables/adempiere.pp_order_node.md) | `latest."datefinish"` |
| `DATEFINISHSCHEDULE` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_NODE.DATEFINISHSCHEDULE](../../../source/tables/adempiere.pp_order_node.md) | `latest."datefinishschedule"` |
| `DATESTART` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_NODE.DATESTART](../../../source/tables/adempiere.pp_order_node.md) | `latest."datestart"` |
| `DATESTARTSCHEDULE` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_NODE.DATESTARTSCHEDULE](../../../source/tables/adempiere.pp_order_node.md) | `latest."datestartschedule"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODE.DESCRIPTION](../../../source/tables/adempiere.pp_order_node.md) | `latest."description"` |
| `DOCACTION` | `varchar` |  | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.PP_ORDER_NODE.DOCACTION](../../../source/tables/adempiere.pp_order_node.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` |  | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.PP_ORDER_NODE.DOCSTATUS](../../../source/tables/adempiere.pp_order_node.md) | `latest."docstatus"` |
| `DURATION` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.DURATION](../../../source/tables/adempiere.pp_order_node.md) | `latest."duration"` |
| `DURATIONREAL` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.DURATIONREAL](../../../source/tables/adempiere.pp_order_node.md) | `latest."durationreal"` |
| `DURATIONREQUIERED` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.DURATIONREQUIERED](../../../source/tables/adempiere.pp_order_node.md) | `latest."durationrequiered"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PP_ORDER_NODE.ENTITYTYPE](../../../source/tables/adempiere.pp_order_node.md) | `latest."entitytype"` |
| `FINISHMODE` | `varchar` |  | accepted_values ['A', 'M'] | [ADEMPIERE.PP_ORDER_NODE.FINISHMODE](../../../source/tables/adempiere.pp_order_node.md) | `latest."finishmode"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODE.HELP](../../../source/tables/adempiere.pp_order_node.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.ISACTIVE](../../../source/tables/adempiere.pp_order_node.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCENTRALLYMAINTAINED` | `boolean` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.ISCENTRALLYMAINTAINED](../../../source/tables/adempiere.pp_order_node.md) | `CASE latest."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMILESTONE` | `boolean` |  |  | [ADEMPIERE.PP_ORDER_NODE.ISMILESTONE](../../../source/tables/adempiere.pp_order_node.md) | `CASE latest."ismilestone" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUBCONTRACTING` | `boolean` |  |  | [ADEMPIERE.PP_ORDER_NODE.ISSUBCONTRACTING](../../../source/tables/adempiere.pp_order_node.md) | `CASE latest."issubcontracting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `JOINELEMENT` | `varchar` |  | not_null, accepted_values ['A', 'X'] | [ADEMPIERE.PP_ORDER_NODE.JOINELEMENT](../../../source/tables/adempiere.pp_order_node.md) | `latest."joinelement"` |
| `LIMIT` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.LIMIT](../../../source/tables/adempiere.pp_order_node.md) | `latest."limit"` |
| `MOVINGTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.MOVINGTIME](../../../source/tables/adempiere.pp_order_node.md) | `latest."movingtime"` |
| `OVERLAPUNITS` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.OVERLAPUNITS](../../../source/tables/adempiere.pp_order_node.md) | `latest."overlapunits"` |
| `PP_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."pp_order_id"` |
| `PP_ORDER_NODE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."pp_order_node_id"` |
| `PP_ORDER_WORKFLOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_WORKFLOW_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."pp_order_workflow_id"` |
| `PRIORITY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.PRIORITY](../../../source/tables/adempiere.pp_order_node.md) | `latest."priority"` |
| `QTYDELIVERED` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_ORDER_NODE.QTYDELIVERED](../../../source/tables/adempiere.pp_order_node.md) | `latest."qtydelivered"` |
| `QTYREJECT` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_ORDER_NODE.QTYREJECT](../../../source/tables/adempiere.pp_order_node.md) | `latest."qtyreject"` |
| `QTYREQUIERED` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_ORDER_NODE.QTYREQUIERED](../../../source/tables/adempiere.pp_order_node.md) | `latest."qtyrequiered"` |
| `QTYSCRAP` | `decimal(38,10)` |  |  | [ADEMPIERE.PP_ORDER_NODE.QTYSCRAP](../../../source/tables/adempiere.pp_order_node.md) | `latest."qtyscrap"` |
| `QUEUINGTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.QUEUINGTIME](../../../source/tables/adempiere.pp_order_node.md) | `latest."queuingtime"` |
| `S_RESOURCE_ID` | `bigint` |  | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_ORDER_NODE.S_RESOURCE_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."s_resource_id"` |
| `SETUPTIME` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.SETUPTIME](../../../source/tables/adempiere.pp_order_node.md) | `latest."setuptime"` |
| `SETUPTIMEREAL` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.SETUPTIMEREAL](../../../source/tables/adempiere.pp_order_node.md) | `latest."setuptimereal"` |
| `SETUPTIMEREQUIERED` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.SETUPTIMEREQUIERED](../../../source/tables/adempiere.pp_order_node.md) | `latest."setuptimerequiered"` |
| `SPLITELEMENT` | `varchar` |  | not_null, accepted_values ['A', 'X'] | [ADEMPIERE.PP_ORDER_NODE.SPLITELEMENT](../../../source/tables/adempiere.pp_order_node.md) | `latest."splitelement"` |
| `STARTMODE` | `varchar` |  | accepted_values ['A', 'M'] | [ADEMPIERE.PP_ORDER_NODE.STARTMODE](../../../source/tables/adempiere.pp_order_node.md) | `latest."startmode"` |
| `SUBFLOWEXECUTION` | `varchar` |  | accepted_values ['A', 'S'] | [ADEMPIERE.PP_ORDER_NODE.SUBFLOWEXECUTION](../../../source/tables/adempiere.pp_order_node.md) | `latest."subflowexecution"` |
| `UNITSCYCLES` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.UNITSCYCLES](../../../source/tables/adempiere.pp_order_node.md) | `latest."unitscycles"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.UPDATED](../../../source/tables/adempiere.pp_order_node.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.UPDATEDBY](../../../source/tables/adempiere.pp_order_node.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_NODE.VALIDFROM](../../../source/tables/adempiere.pp_order_node.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.PP_ORDER_NODE.VALIDTO](../../../source/tables/adempiere.pp_order_node.md) | `latest."validto"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.VALUE](../../../source/tables/adempiere.pp_order_node.md) | `latest."value"` |
| `WAITINGTIME` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.WAITINGTIME](../../../source/tables/adempiere.pp_order_node.md) | `latest."waitingtime"` |
| `WORKFLOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE.WORKFLOW_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."workflow_id"` |
| `WORKINGTIME` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.WORKINGTIME](../../../source/tables/adempiere.pp_order_node.md) | `latest."workingtime"` |
| `XPOSITION` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.XPOSITION](../../../source/tables/adempiere.pp_order_node.md) | `latest."xposition"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.AD_CLIENT_ID](../../../source/tables/adempiere.pp_order_node.md) | `latest."ad_client_id"` |
| `YPOSITION` | `bigint` |  | not_null | [ADEMPIERE.PP_ORDER_NODE.YPOSITION](../../../source/tables/adempiere.pp_order_node.md) | `latest."yposition"` |
| `YIELD` | `bigint` |  |  | [ADEMPIERE.PP_ORDER_NODE.YIELD](../../../source/tables/adempiere.pp_order_node.md) | `latest."yield"` |
| `PP_ORDER_NODE_UU` | `varchar` |  |  | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_UU](../../../source/tables/adempiere.pp_order_node.md) | `latest."pp_order_node_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_PPORDERNODE | — |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_PPORDERNODE | — |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_PPORDERNODE | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_PPORDERNODE | — |
| `AD_TASK_ID` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | foreign-key | foreign key ADTASK_PPORDERNODE | — |
| `AD_WF_BLOCK_ID` | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID" | foreign-key | foreign key ADWFBLOCK_PPORDERNODE | — |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_PPORDERNODE | — |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIBLE_PPORDERNODE | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_PPORDERNODE | — |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_PPORDERNODE | — |
| `ACTION` | not_null | not-null | the source column is NOT NULL | — |
| `ACTION` | accepted_values ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PPORDERNODE | — |
| `COST` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PPORDERNODE | — |
| `FINISHMODE` | accepted_values ['A', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL | — |
| `JOINELEMENT` | not_null | not-null | the source column is NOT NULL | — |
| `JOINELEMENT` | accepted_values ['A', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `LIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERNODE | — |
| `PP_ORDER_NODE_ID` | unique | primary-key | the source's primary key | — |
| `PP_ORDER_NODE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PP_ORDER_WORKFLOW_ID` | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | foreign-key | foreign key PPORDERWORKFLOW_PPORDERNODE | — |
| `PRIORITY` | not_null | not-null | the source column is NOT NULL | — |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPORDERNODE | — |
| `SPLITELEMENT` | not_null | not-null | the source column is NOT NULL | — |
| `SPLITELEMENT` | accepted_values ['A', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `STARTMODE` | accepted_values ['A', 'M'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `SUBFLOWEXECUTION` | accepted_values ['A', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `WAITINGTIME` | not_null | not-null | the source column is NOT NULL | — |
| `WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key WORKFLOW_PPORDERNODE | — |
| `WORKINGTIME` | not_null | not-null | the source column is NOT NULL | — |
| `XPOSITION` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `YPOSITION` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_NODE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_NODE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_NODE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_COLUMN_ID",
    "AD_FORM_ID",
    "AD_IMAGE_ID",
    "AD_ORG_ID",
    "AD_PROCESS_ID",
    "AD_TASK_ID",
    "AD_WF_BLOCK_ID",
    "AD_WF_NODE_ID",
    "AD_WF_RESPONSIBLE_ID",
    "AD_WINDOW_ID",
    "AD_WORKFLOW_ID",
    "ACTION",
    "ATTRIBUTENAME",
    "ATTRIBUTEVALUE",
    "C_BPARTNER_ID",
    "COST",
    "CREATED",
    "CREATEDBY",
    "DATEFINISH",
    "DATEFINISHSCHEDULE",
    "DATESTART",
    "DATESTARTSCHEDULE",
    "DESCRIPTION",
    "DOCACTION",
    "DOCSTATUS",
    "DURATION",
    "DURATIONREAL",
    "DURATIONREQUIERED",
    "ENTITYTYPE",
    "FINISHMODE",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    case "ISMILESTONE" when 'Y' then true when 'N' then false end as "ISMILESTONE",
    case "ISSUBCONTRACTING" when 'Y' then true when 'N' then false end as "ISSUBCONTRACTING",
    "JOINELEMENT",
    "LIMIT",
    "MOVINGTIME",
    "OVERLAPUNITS",
    "PP_ORDER_ID",
    "PP_ORDER_NODE_ID",
    "PP_ORDER_WORKFLOW_ID",
    "PRIORITY",
    "QTYDELIVERED",
    "QTYREJECT",
    "QTYREQUIERED",
    "QTYSCRAP",
    "QUEUINGTIME",
    "S_RESOURCE_ID",
    "SETUPTIME",
    "SETUPTIMEREAL",
    "SETUPTIMEREQUIERED",
    "SPLITELEMENT",
    "STARTMODE",
    "SUBFLOWEXECUTION",
    "UNITSCYCLES",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "VALIDTO",
    "VALUE",
    "WAITINGTIME",
    "WORKFLOW_ID",
    "WORKINGTIME",
    "XPOSITION",
    "AD_CLIENT_ID",
    "YPOSITION",
    "YIELD",
    "PP_ORDER_NODE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
