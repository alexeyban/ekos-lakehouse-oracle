---
title: "ADEMPIERE__PP_ORDER_NODE"
order: 967
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d6eb08
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER_NODE

The silver table `silver_ADEMPIERE.PP_ORDER_NODE` holds the source table `ADEMPIERE.PP_ORDER_NODE` cleaned and typed for use: 70 column(s) checked by 51 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_NODE` |
| Relation | `silver_ADEMPIERE.PP_ORDER_NODE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_NODE.sql` |
| Materialized | table |
| Key | PP_ORDER_NODE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` | not_null | [ADEMPIERE.PP_ORDER_NODE.NAME](../../../source/data-model/pp/pp_order_node.md) | `latest."name"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_COLUMN_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_column_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_FORM_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_form_id"` |
| `AD_IMAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_IMAGE_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_image_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.AD_ORG_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_org_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_PROCESS_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_process_id"` |
| `AD_TASK_ID` | `bigint` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_TASK_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_task_id"` |
| `AD_WF_BLOCK_ID` | `bigint` | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WF_BLOCK_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_wf_block_id"` |
| `AD_WF_NODE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WF_NODE_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_wf_node_id"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WF_RESPONSIBLE_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_wf_responsible_id"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WINDOW_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_window_id"` |
| `AD_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE.AD_WORKFLOW_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_workflow_id"` |
| `ACTION` | `varchar` | not_null, accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep) | [ADEMPIERE.PP_ORDER_NODE.ACTION](../../../source/data-model/pp/pp_order_node.md) | `latest."action"` |
| `ATTRIBUTENAME` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE.ATTRIBUTENAME](../../../source/data-model/pp/pp_order_node.md) | `latest."attributename"` |
| `ATTRIBUTEVALUE` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE.ATTRIBUTEVALUE](../../../source/data-model/pp/pp_order_node.md) | `latest."attributevalue"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PP_ORDER_NODE.C_BPARTNER_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."c_bpartner_id"` |
| `COST` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_NODE.COST](../../../source/data-model/pp/pp_order_node.md) | `latest."cost"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_NODE.CREATED](../../../source/data-model/pp/pp_order_node.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.CREATEDBY](../../../source/data-model/pp/pp_order_node.md) | `latest."createdby"` |
| `DATEFINISH` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_NODE.DATEFINISH](../../../source/data-model/pp/pp_order_node.md) | `latest."datefinish"` |
| `DATEFINISHSCHEDULE` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_NODE.DATEFINISHSCHEDULE](../../../source/data-model/pp/pp_order_node.md) | `latest."datefinishschedule"` |
| `DATESTART` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_NODE.DATESTART](../../../source/data-model/pp/pp_order_node.md) | `latest."datestart"` |
| `DATESTARTSCHEDULE` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_NODE.DATESTARTSCHEDULE](../../../source/data-model/pp/pp_order_node.md) | `latest."datestartschedule"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE.DESCRIPTION](../../../source/data-model/pp/pp_order_node.md) | `latest."description"` |
| `DOCACTION` | `varchar` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.PP_ORDER_NODE.DOCACTION](../../../source/data-model/pp/pp_order_node.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.PP_ORDER_NODE.DOCSTATUS](../../../source/data-model/pp/pp_order_node.md) | `latest."docstatus"` |
| `DURATION` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.DURATION](../../../source/data-model/pp/pp_order_node.md) | `latest."duration"` |
| `DURATIONREAL` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.DURATIONREAL](../../../source/data-model/pp/pp_order_node.md) | `latest."durationreal"` |
| `DURATIONREQUIERED` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.DURATIONREQUIERED](../../../source/data-model/pp/pp_order_node.md) | `latest."durationrequiered"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PP_ORDER_NODE.ENTITYTYPE](../../../source/data-model/pp/pp_order_node.md) | `latest."entitytype"` |
| `FINISHMODE` | `varchar` | accepted values `A` Automatic, `M` Manual | [ADEMPIERE.PP_ORDER_NODE.FINISHMODE](../../../source/data-model/pp/pp_order_node.md) | `latest."finishmode"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE.HELP](../../../source/data-model/pp/pp_order_node.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_NODE.ISACTIVE](../../../source/data-model/pp/pp_order_node.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCENTRALLYMAINTAINED` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_NODE.ISCENTRALLYMAINTAINED](../../../source/data-model/pp/pp_order_node.md) | `CASE latest."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMILESTONE` | `boolean` |  | [ADEMPIERE.PP_ORDER_NODE.ISMILESTONE](../../../source/data-model/pp/pp_order_node.md) | `CASE latest."ismilestone" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUBCONTRACTING` | `boolean` |  | [ADEMPIERE.PP_ORDER_NODE.ISSUBCONTRACTING](../../../source/data-model/pp/pp_order_node.md) | `CASE latest."issubcontracting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `JOINELEMENT` | `varchar` | not_null, accepted values `A` AND, `X` XOR | [ADEMPIERE.PP_ORDER_NODE.JOINELEMENT](../../../source/data-model/pp/pp_order_node.md) | `latest."joinelement"` |
| `LIMIT` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.LIMIT](../../../source/data-model/pp/pp_order_node.md) | `latest."limit"` |
| `MOVINGTIME` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.MOVINGTIME](../../../source/data-model/pp/pp_order_node.md) | `latest."movingtime"` |
| `OVERLAPUNITS` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.OVERLAPUNITS](../../../source/data-model/pp/pp_order_node.md) | `latest."overlapunits"` |
| `PP_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."pp_order_id"` |
| `PP_ORDER_NODE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."pp_order_node_id"` |
| `PP_ORDER_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_WORKFLOW_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."pp_order_workflow_id"` |
| `PRIORITY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.PRIORITY](../../../source/data-model/pp/pp_order_node.md) | `latest."priority"` |
| `QTYDELIVERED` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_NODE.QTYDELIVERED](../../../source/data-model/pp/pp_order_node.md) | `latest."qtydelivered"` |
| `QTYREJECT` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_NODE.QTYREJECT](../../../source/data-model/pp/pp_order_node.md) | `latest."qtyreject"` |
| `QTYREQUIERED` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_NODE.QTYREQUIERED](../../../source/data-model/pp/pp_order_node.md) | `latest."qtyrequiered"` |
| `QTYSCRAP` | `decimal(38,10)` |  | [ADEMPIERE.PP_ORDER_NODE.QTYSCRAP](../../../source/data-model/pp/pp_order_node.md) | `latest."qtyscrap"` |
| `QUEUINGTIME` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.QUEUINGTIME](../../../source/data-model/pp/pp_order_node.md) | `latest."queuingtime"` |
| `S_RESOURCE_ID` | `bigint` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.PP_ORDER_NODE.S_RESOURCE_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."s_resource_id"` |
| `SETUPTIME` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.SETUPTIME](../../../source/data-model/pp/pp_order_node.md) | `latest."setuptime"` |
| `SETUPTIMEREAL` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.SETUPTIMEREAL](../../../source/data-model/pp/pp_order_node.md) | `latest."setuptimereal"` |
| `SETUPTIMEREQUIERED` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.SETUPTIMEREQUIERED](../../../source/data-model/pp/pp_order_node.md) | `latest."setuptimerequiered"` |
| `SPLITELEMENT` | `varchar` | not_null, accepted values `A` AND, `X` XOR | [ADEMPIERE.PP_ORDER_NODE.SPLITELEMENT](../../../source/data-model/pp/pp_order_node.md) | `latest."splitelement"` |
| `STARTMODE` | `varchar` | accepted values `A` Automatic, `M` Manual | [ADEMPIERE.PP_ORDER_NODE.STARTMODE](../../../source/data-model/pp/pp_order_node.md) | `latest."startmode"` |
| `SUBFLOWEXECUTION` | `varchar` | accepted values `A` Asynchronously, `S` Synchronously | [ADEMPIERE.PP_ORDER_NODE.SUBFLOWEXECUTION](../../../source/data-model/pp/pp_order_node.md) | `latest."subflowexecution"` |
| `UNITSCYCLES` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.UNITSCYCLES](../../../source/data-model/pp/pp_order_node.md) | `latest."unitscycles"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_NODE.UPDATED](../../../source/data-model/pp/pp_order_node.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.UPDATEDBY](../../../source/data-model/pp/pp_order_node.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_NODE.VALIDFROM](../../../source/data-model/pp/pp_order_node.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_NODE.VALIDTO](../../../source/data-model/pp/pp_order_node.md) | `latest."validto"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.PP_ORDER_NODE.VALUE](../../../source/data-model/pp/pp_order_node.md) | `latest."value"` |
| `WAITINGTIME` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.WAITINGTIME](../../../source/data-model/pp/pp_order_node.md) | `latest."waitingtime"` |
| `WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.PP_ORDER_NODE.WORKFLOW_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."workflow_id"` |
| `WORKINGTIME` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.WORKINGTIME](../../../source/data-model/pp/pp_order_node.md) | `latest."workingtime"` |
| `XPOSITION` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.XPOSITION](../../../source/data-model/pp/pp_order_node.md) | `latest."xposition"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.AD_CLIENT_ID](../../../source/data-model/pp/pp_order_node.md) | `latest."ad_client_id"` |
| `YPOSITION` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_NODE.YPOSITION](../../../source/data-model/pp/pp_order_node.md) | `latest."yposition"` |
| `YIELD` | `bigint` |  | [ADEMPIERE.PP_ORDER_NODE.YIELD](../../../source/data-model/pp/pp_order_node.md) | `latest."yield"` |
| `PP_ORDER_NODE_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER_NODE.PP_ORDER_NODE_UU](../../../source/data-model/pp/pp_order_node.md) | `latest."pp_order_node_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_PPORDERNODE |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_PPORDERNODE |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_PPORDERNODE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_PPORDERNODE |
| `AD_TASK_ID` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | foreign-key | foreign key ADTASK_PPORDERNODE |
| `AD_WF_BLOCK_ID` | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID" | foreign-key | foreign key ADWFBLOCK_PPORDERNODE |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_NODE_ID` | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID" | foreign-key | foreign key ADWFNODE_PPORDERNODE |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIBLE_PPORDERNODE |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_PPORDERNODE |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_PPORDERNODE |
| `ACTION` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PPORDERNODE |
| `COST` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PPORDERNODE |
| `FINISHMODE` | accepted values `A` Automatic, `M` Manual | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL |
| `JOINELEMENT` | not_null | not-null | the source column is NOT NULL |
| `JOINELEMENT` | accepted values `A` AND, `X` XOR | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LIMIT` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERNODE |
| `PP_ORDER_NODE_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_WORKFLOW_ID` | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID" | foreign-key | foreign key PPORDERWORKFLOW_PPORDERNODE |
| `PRIORITY` | not_null | not-null | the source column is NOT NULL |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_PPORDERNODE |
| `SPLITELEMENT` | not_null | not-null | the source column is NOT NULL |
| `SPLITELEMENT` | accepted values `A` AND, `X` XOR | code-list | the application model's list (code-declared; the dictionary can add values) |
| `STARTMODE` | accepted values `A` Automatic, `M` Manual | code-list | the application model's list (code-declared; the dictionary can add values) |
| `SUBFLOWEXECUTION` | accepted values `A` Asynchronously, `S` Synchronously | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `WAITINGTIME` | not_null | not-null | the source column is NOT NULL |
| `WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key WORKFLOW_PPORDERNODE |
| `WORKINGTIME` | not_null | not-null | the source column is NOT NULL |
| `XPOSITION` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `YPOSITION` | not_null | not-null | the source column is NOT NULL |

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
