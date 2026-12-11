---
title: "AD_PROCESS"
order: 128
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fc3c86
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PROCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_process_id` | numeric(10,0) | PK | yes | Process |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `accesslevel` | character(1) |  | yes | Data Access Level |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `procedurename` | character varying(60) |  |  | Procedure |  |  |  |
| `isreport` | character(1) |  | yes | Report |  |  |  |
| `isdirectprint` | character(1) |  |  | Direct print |  |  |  |
| `ad_reportview_id` | numeric(10,0) |  |  | Report View | [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  |
| `classname` | character varying(255) |  |  | Classname |  |  |  |
| `statistic_count` | numeric(10,0) |  |  | Statistic Count |  |  |  |
| `statistic_seconds` | numeric |  |  | Statistic Seconds |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `workflowvalue` | character varying(40) |  |  | Workflow Key |  |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `isbetafunctionality` | character(1) |  | yes | Beta Functionality |  |  |  |
| `isserverprocess` | character(1) |  |  |  |  |  |  |
| `showhelp` | character(1) |  |  | Show Help |  |  |  |
| `jasperreport` | character varying(255) |  |  | Jasper Report |  |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `copyfromprocess` | character(1) |  |  | Copy From Report and Process |  |  |  |
| `ad_process_uu` | character varying(36) |  |  | AD_Process_UU |  |  |  |
| `ad_ctxhelp_id` | numeric(10,0) |  |  | Context Help | [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  |
| `executiontype` | character(1) |  |  | Execution Type |  |  |  |
| `allowmultipleexecution` | character varying(2) |  | yes | Allow Concurrent Execution |  |  |  |
| `filenamepattern` | character varying(255) |  |  | File Name Pattern |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_process.ad_process_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process.ad_process_isdirectprint_check` | `isdirectprint = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process.ad_process_isreport_check` | `isreport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_process.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_process.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_process.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_process.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_process.ad_reportview_id → ad_reportview.ad_reportview_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_process.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ARCHIVE](../../../source/data-model/ad/ad_archive.md) | ad_archive.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_process_id → ad_process.ad_process_id | SET NULL |
| [AD_INFOPROCESS](../../../source/data-model/ad/ad_infoprocess.md) | ad_infoprocess.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infowindow.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | ad_issue.ad_process_id → ad_process.ad_process_id | SET NULL |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_pinstance.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.jasperprocess_id → ad_process.ad_process_id | NO ACTION |
| [AD_PROCESS_ACCESS](../../../source/data-model/ad/ad_process_access.md) | ad_process_access.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_para.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_PROCESS_TRL](../../../source/data-model/ad/ad_process_trl.md) | ad_process_trl.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_scheduler.ad_process_id → ad_process.ad_process_id | CASCADE |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) | ad_toolbarbutton.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | ad_toolbarbuttonrestrict.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | ad_userdef_proc.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | ad_userdef_tab.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | ad_workbenchwindow.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [ASP_PROCESS](../../../source/data-model/asp/asp_process.md) | asp_process.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | pa_report.jasperprocess_id → ad_process.ad_process_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_process_id → ad_process.ad_process_id | NO ACTION |

```mermaid
erDiagram
  AD_CTXHELP ||--o{ AD_PROCESS : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS : ""
  AD_FORM ||--o{ AD_PROCESS : ""
  AD_PRINTFORMAT ||--o{ AD_PROCESS : ""
  AD_PROCESS ||--o{ AD_ARCHIVE : ""
  AD_PROCESS ||--o{ AD_COLUMN : ""
  AD_PROCESS ||--o{ AD_INFOPROCESS : ""
  AD_PROCESS ||--o{ AD_INFOWINDOW : ""
  AD_PROCESS ||--o{ AD_ISSUE : ""
  AD_PROCESS ||--o{ AD_MENU : ""
  AD_PROCESS ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_PROCESS ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PROCESS ||--o{ AD_PINSTANCE : ""
  AD_PROCESS ||--o{ AD_PREFERENCE : ""
  AD_PROCESS ||--o{ AD_PRINTFORMAT : ""
  AD_PROCESS ||--o{ AD_PROCESS_ACCESS : ""
  AD_PROCESS ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_PROCESS ||--o{ AD_PROCESS_PARA : ""
  AD_PROCESS ||--o{ AD_PROCESS_TRL : ""
  AD_PROCESS ||--o{ AD_SCHEDULER : ""
  AD_PROCESS ||--o{ AD_TAB : ""
  AD_PROCESS ||--o{ AD_TOOLBARBUTTON : ""
  AD_PROCESS ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_PROCESS ||--o{ AD_USERDEF_PROC : ""
  AD_PROCESS ||--o{ AD_USERDEF_TAB : ""
  AD_PROCESS ||--o{ AD_WF_NODE : ""
  AD_PROCESS ||--o{ AD_WORKBENCHWINDOW : ""
  AD_PROCESS ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_REPORTVIEW ||--o{ AD_PROCESS : ""
  AD_WORKFLOW ||--o{ AD_PROCESS : ""
```

4 more neighbour(s) not drawn.

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| component | `org.idempiere.webservices` | read |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |  |  |

## Schema history

64 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-08-24T13:36 | iD11 | `modify_column` | AllowMultipleExecution | IDEMPIERE-5835 |
| 2023-08-24T13:36 | iD11 | `modify_column` | AllowMultipleExecution | IDEMPIERE-5835 |
| 2023-08-24T13:36 | iD11 | `modify_column` | AllowMultipleExecution | IDEMPIERE-5835 |
| 2023-08-24T13:36 | iD11 | `modify_column` | AllowMultipleExecution | IDEMPIERE-5835 |
| 2023-08-24T13:36 | iD11 | `modify_column` | AllowMultipleExecution | IDEMPIERE-5835 |
| 2023-08-24T13:36 | iD11 | `modify_column` | AllowMultipleExecution | IDEMPIERE-5835 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-15T16:32 | i9 | `add_column` | FileNamePattern | IDEMPIERE-4753 |
| 2022-03-15T16:32 | i9 | `add_column` | FileNamePattern | IDEMPIERE-4753 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_process.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
