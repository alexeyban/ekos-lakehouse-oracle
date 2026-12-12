---
title: "ADEMPIERE__AD_WF_NODE"
order: 423
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bb6dfa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WF_NODE

The silver table `silver_ADEMPIERE.AD_WF_NODE` holds the source table `ADEMPIERE.AD_WF_NODE` cleaned and typed for use: 63 column(s) checked by 51 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_NODE` |
| Relation | `silver_ADEMPIERE.AD_WF_NODE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_NODE.sql` |
| Materialized | table |
| Key | AD_WF_NODE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WF_NODE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_wf_node_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_WF_NODE.AD_CLIENT_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_WF_NODE.AD_ORG_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WF_NODE.ISACTIVE](../../../source/data-model/ad/ad_wf_node.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_NODE.CREATED](../../../source/data-model/ad/ad_wf_node.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.CREATEDBY](../../../source/data-model/ad/ad_wf_node.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_NODE.UPDATED](../../../source/data-model/ad/ad_wf_node.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.UPDATEDBY](../../../source/data-model/ad/ad_wf_node.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_WF_NODE.NAME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_WF_NODE.DESCRIPTION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."description"` |
| `AD_WORKFLOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_WF_NODE.AD_WORKFLOW_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_workflow_id"` |
| `ISCENTRALLYMAINTAINED` | `boolean` | not_null | [ADEMPIERE.AD_WF_NODE.ISCENTRALLYMAINTAINED](../../../source/data-model/ad/ad_wf_node.md) | `CASE bronze."iscentrallymaintained" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACTION` | `varchar` | not_null, accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep) | [ADEMPIERE.AD_WF_NODE.ACTION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."action"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_WF_NODE.AD_WINDOW_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_window_id"` |
| `WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.AD_WF_NODE.WORKFLOW_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."workflow_id"` |
| `AD_TASK_ID` | `bigint` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | [ADEMPIERE.AD_WF_NODE.AD_TASK_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_task_id"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_WF_NODE.AD_PROCESS_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_process_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_WF_NODE.AD_FORM_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_form_id"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WF_NODE.ENTITYTYPE](../../../source/data-model/ad/ad_wf_node.md) | `bronze."entitytype"` |
| `XPOSITION` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.XPOSITION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."xposition"` |
| `YPOSITION` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.YPOSITION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."yposition"` |
| `AD_WF_BLOCK_ID` | `bigint` | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID" | [ADEMPIERE.AD_WF_NODE.AD_WF_BLOCK_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_wf_block_id"` |
| `SUBFLOWEXECUTION` | `varchar` | accepted values `A` Asynchronously, `S` Synchronously | [ADEMPIERE.AD_WF_NODE.SUBFLOWEXECUTION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."subflowexecution"` |
| `STARTMODE` | `varchar` | accepted values `A` Automatic, `M` Manual | [ADEMPIERE.AD_WF_NODE.STARTMODE](../../../source/data-model/ad/ad_wf_node.md) | `bronze."startmode"` |
| `FINISHMODE` | `varchar` | accepted values `A` Automatic, `M` Manual | [ADEMPIERE.AD_WF_NODE.FINISHMODE](../../../source/data-model/ad/ad_wf_node.md) | `bronze."finishmode"` |
| `LIMIT` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.LIMIT](../../../source/data-model/ad/ad_wf_node.md) | `bronze."limit"` |
| `PRIORITY` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.PRIORITY](../../../source/data-model/ad/ad_wf_node.md) | `bronze."priority"` |
| `DURATION` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.DURATION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."duration"` |
| `COST` | `decimal(38,0)` | not_null | [ADEMPIERE.AD_WF_NODE.COST](../../../source/data-model/ad/ad_wf_node.md) | `bronze."cost"` |
| `WORKINGTIME` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.WORKINGTIME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."workingtime"` |
| `WAITINGTIME` | `bigint` | not_null | [ADEMPIERE.AD_WF_NODE.WAITINGTIME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."waitingtime"` |
| `AD_WF_RESPONSIBLE_ID` | `bigint` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | [ADEMPIERE.AD_WF_NODE.AD_WF_RESPONSIBLE_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_wf_responsible_id"` |
| `AD_IMAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_WF_NODE.AD_IMAGE_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_image_id"` |
| `JOINELEMENT` | `varchar` | not_null, accepted values `A` AND, `X` XOR | [ADEMPIERE.AD_WF_NODE.JOINELEMENT](../../../source/data-model/ad/ad_wf_node.md) | `bronze."joinelement"` |
| `SPLITELEMENT` | `varchar` | not_null, accepted values `A` AND, `X` XOR | [ADEMPIERE.AD_WF_NODE.SPLITELEMENT](../../../source/data-model/ad/ad_wf_node.md) | `bronze."splitelement"` |
| `WAITTIME` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.WAITTIME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."waittime"` |
| `AD_COLUMN_ID` | `bigint` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | [ADEMPIERE.AD_WF_NODE.AD_COLUMN_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_column_id"` |
| `ATTRIBUTENAME` | `varchar` |  | [ADEMPIERE.AD_WF_NODE.ATTRIBUTENAME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."attributename"` |
| `ATTRIBUTEVALUE` | `varchar` |  | [ADEMPIERE.AD_WF_NODE.ATTRIBUTEVALUE](../../../source/data-model/ad/ad_wf_node.md) | `bronze."attributevalue"` |
| `DOCACTION` | `varchar` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.AD_WF_NODE.DOCACTION](../../../source/data-model/ad/ad_wf_node.md) | `bronze."docaction"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.AD_WF_NODE.VALUE](../../../source/data-model/ad/ad_wf_node.md) | `bronze."value"` |
| `DYNPRIORITYUNIT` | `varchar` | accepted values `D` Day, `H` Hour, `M` Minute | [ADEMPIERE.AD_WF_NODE.DYNPRIORITYUNIT](../../../source/data-model/ad/ad_wf_node.md) | `bronze."dynpriorityunit"` |
| `DYNPRIORITYCHANGE` | `decimal(38,0)` |  | [ADEMPIERE.AD_WF_NODE.DYNPRIORITYCHANGE](../../../source/data-model/ad/ad_wf_node.md) | `bronze."dynprioritychange"` |
| `EMAILRECIPIENT` | `varchar` | accepted values `B` Document Business Partner, `D` Document Owner, `R` WF Responsible | [ADEMPIERE.AD_WF_NODE.EMAILRECIPIENT](../../../source/data-model/ad/ad_wf_node.md) | `bronze."emailrecipient"` |
| `EMAIL` | `varchar` |  | [ADEMPIERE.AD_WF_NODE.EMAIL](../../../source/data-model/ad/ad_wf_node.md) | `bronze."email"` |
| `R_MAILTEXT_ID` | `bigint` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_WF_NODE.R_MAILTEXT_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."r_mailtext_id"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.AD_WF_NODE.VALIDTO](../../../source/data-model/ad/ad_wf_node.md) | `bronze."validto"` |
| `ISMILESTONE` | `boolean` |  | [ADEMPIERE.AD_WF_NODE.ISMILESTONE](../../../source/data-model/ad/ad_wf_node.md) | `CASE bronze."ismilestone" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUBCONTRACTING` | `boolean` |  | [ADEMPIERE.AD_WF_NODE.ISSUBCONTRACTING](../../../source/data-model/ad/ad_wf_node.md) | `CASE bronze."issubcontracting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UNITSCYCLES` | `decimal(38,0)` |  | [ADEMPIERE.AD_WF_NODE.UNITSCYCLES](../../../source/data-model/ad/ad_wf_node.md) | `bronze."unitscycles"` |
| `MOVINGTIME` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.MOVINGTIME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."movingtime"` |
| `OVERLAPUNITS` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.OVERLAPUNITS](../../../source/data-model/ad/ad_wf_node.md) | `bronze."overlapunits"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.AD_WF_NODE.C_BPARTNER_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."c_bpartner_id"` |
| `QUEUINGTIME` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.QUEUINGTIME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."queuingtime"` |
| `S_RESOURCE_ID` | `bigint` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.AD_WF_NODE.S_RESOURCE_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."s_resource_id"` |
| `SETUPTIME` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.SETUPTIME](../../../source/data-model/ad/ad_wf_node.md) | `bronze."setuptime"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.AD_WF_NODE.VALIDFROM](../../../source/data-model/ad/ad_wf_node.md) | `bronze."validfrom"` |
| `YIELD` | `bigint` |  | [ADEMPIERE.AD_WF_NODE.YIELD](../../../source/data-model/ad/ad_wf_node.md) | `bronze."yield"` |
| `AD_WF_NODE_UU` | `varchar` |  | [ADEMPIERE.AD_WF_NODE.AD_WF_NODE_UU](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_wf_node_uu"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_WF_NODE.HELP](../../../source/data-model/ad/ad_wf_node.md) | `bronze."help"` |
| `AD_CTXHELP_ID` | `bigint` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_WF_NODE.AD_CTXHELP_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_ctxhelp_id"` |
| `AD_INFOWINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_WF_NODE.AD_INFOWINDOW_ID](../../../source/data-model/ad/ad_wf_node.md) | `bronze."ad_infowindow_id"` |
| `ISATTACHEDDOCUMENTTOEMAIL` | `boolean` | not_null | [ADEMPIERE.AD_WF_NODE.ISATTACHEDDOCUMENTTOEMAIL](../../../source/data-model/ad/ad_wf_node.md) | `CASE bronze."isattacheddocumenttoemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WF_NODE_ID` | unique | primary-key | the source's primary key |
| `AD_WF_NODE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key WF_NODECLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key WF_NODEORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADWFNODE |
| `ISCENTRALLYMAINTAINED` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | not_null | not-null | the source column is NOT NULL |
| `ACTION` | accepted values `B` User Workbench, `C` User Choice, `D` Document Action, `F` Sub Workflow, `I` User Info, `M` EMail, `P` Apps Process, `R` Apps Report, `T` Apps Task, `V` Set Variable, `W` User Window, `X` User Form, `Z` Wait (Sleep) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADWFNODE |
| `WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_ADWFNODESUBFLOW |
| `AD_TASK_ID` | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID" | foreign-key | foreign key ADTASK_ADWFNODE |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADWFNODE |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADWFNODE |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWFNODE |
| `XPOSITION` | not_null | not-null | the source column is NOT NULL |
| `YPOSITION` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_BLOCK_ID` | relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID" | foreign-key | foreign key ADWFBLOCK_ADWFNODE |
| `SUBFLOWEXECUTION` | accepted values `A` Asynchronously, `S` Synchronously | code-list | the application model's list (code-declared; the dictionary can add values) |
| `STARTMODE` | accepted values `A` Automatic, `M` Manual | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FINISHMODE` | accepted values `A` Automatic, `M` Manual | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LIMIT` | not_null | not-null | the source column is NOT NULL |
| `DURATION` | not_null | not-null | the source column is NOT NULL |
| `COST` | not_null | not-null | the source column is NOT NULL |
| `WAITINGTIME` | not_null | not-null | the source column is NOT NULL |
| `AD_WF_RESPONSIBLE_ID` | relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID" | foreign-key | foreign key ADWFRESPONSIBLE_ADWFNODE |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADWFNODE |
| `JOINELEMENT` | not_null | not-null | the source column is NOT NULL |
| `JOINELEMENT` | accepted values `A` AND, `X` XOR | code-list | the application model's list (code-declared; the dictionary can add values) |
| `SPLITELEMENT` | not_null | not-null | the source column is NOT NULL |
| `SPLITELEMENT` | accepted values `A` AND, `X` XOR | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_COLUMN_ID` | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID" | foreign-key | foreign key ADCOLUMN_ADWFNODE |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `DYNPRIORITYUNIT` | accepted values `D` Day, `H` Hour, `M` Minute | code-list | the application model's list (code-declared; the dictionary can add values) |
| `EMAILRECIPIENT` | accepted values `B` Document Business Partner, `D` Document Owner, `R` WF Responsible | code-list | the application model's list (code-declared; the dictionary can add values) |
| `R_MAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RMAILTEXT_ADWFNODE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_ADWFNODE |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_ADWFNODE |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADWFNODE |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADWFNODE |
| `ISATTACHEDDOCUMENTTOEMAIL` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WF_NODE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WF_NODE') }}
)

select
    "AD_WF_NODE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "AD_WORKFLOW_ID",
    case "ISCENTRALLYMAINTAINED" when 'Y' then true when 'N' then false end as "ISCENTRALLYMAINTAINED",
    "ACTION",
    "AD_WINDOW_ID",
    "WORKFLOW_ID",
    "AD_TASK_ID",
    "AD_PROCESS_ID",
    "AD_FORM_ID",
    "ENTITYTYPE",
    "XPOSITION",
    "YPOSITION",
    "AD_WF_BLOCK_ID",
    "SUBFLOWEXECUTION",
    "STARTMODE",
    "FINISHMODE",
    "LIMIT",
    "PRIORITY",
    "DURATION",
    "COST",
    "WORKINGTIME",
    "WAITINGTIME",
    "AD_WF_RESPONSIBLE_ID",
    "AD_IMAGE_ID",
    "JOINELEMENT",
    "SPLITELEMENT",
    "WAITTIME",
    "AD_COLUMN_ID",
    "ATTRIBUTENAME",
    "ATTRIBUTEVALUE",
    "DOCACTION",
    "VALUE",
    "DYNPRIORITYUNIT",
    "DYNPRIORITYCHANGE",
    "EMAILRECIPIENT",
    "EMAIL",
    "R_MAILTEXT_ID",
    "VALIDTO",
    case "ISMILESTONE" when 'Y' then true when 'N' then false end as "ISMILESTONE",
    case "ISSUBCONTRACTING" when 'Y' then true when 'N' then false end as "ISSUBCONTRACTING",
    "UNITSCYCLES",
    "MOVINGTIME",
    "OVERLAPUNITS",
    "C_BPARTNER_ID",
    "QUEUINGTIME",
    "S_RESOURCE_ID",
    "SETUPTIME",
    "VALIDFROM",
    "YIELD",
    "AD_WF_NODE_UU",
    "HELP",
    "AD_CTXHELP_ID",
    "AD_INFOWINDOW_ID",
    case "ISATTACHEDDOCUMENTTOEMAIL" when 'Y' then true when 'N' then false end as "ISATTACHEDDOCUMENTTOEMAIL",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
