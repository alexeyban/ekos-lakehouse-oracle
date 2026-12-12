---
title: "AD_PROCESS"
order: 128
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.20a147
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PROCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Process`, access level 4 - System.

## Columns

35 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_process_id` | Process | numeric(10,0) | PK | yes |  | Process or Report |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `accesslevel` | Data Access Level | character(1) |  | yes | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `procedurename` | Procedure | character varying(60) |  |  |  | Name of the Database Procedure |
| `isreport` | Report | character(1) |  | yes | `Y` yes, `N` no | Indicates a Report record; default `'Y'::bpchar` |
| `isdirectprint` | Direct print | character(1) |  |  | `Y` yes, `N` no | Print without dialog; default `'N'::bpchar` |
| `ad_reportview_id` | Report View | numeric(10,0) | → [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  | View used to generate this report |
| `classname` | Classname | character varying(255) |  |  |  | Java Classname; ⚠️ may hold personal data (national id) |
| `statistic_count` | Statistic Count | numeric(10,0) |  |  |  | Internal statistics how often the entity was used |
| `statistic_seconds` | Statistic Seconds | numeric |  |  |  | Internal statistics how many seconds a process took |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format |
| `workflowvalue` | Workflow Key | character varying(40) |  |  |  | Key of the Workflow to start |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  | Workflow or combination of tasks |
| `isbetafunctionality` | Beta Functionality | character(1) |  | yes | `Y` yes, `N` no | This functionality is considered Beta; default `'N'::bpchar` |
| `isserverprocess` |  | character(1) |  |  |  |  |
| `showhelp` | Show Help | character(1) |  |  | `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, [1 more](#codes) | Show Help; default `'Y'::bpchar` |
| `jasperreport` | Jasper Report | character varying(255) |  |  |  | Jasper Report |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `copyfromprocess` | Copy From Report and Process | character(1) |  |  |  | Copy settings from one report and process to another.; default `NULL::bpchar` |
| `ad_process_uu` | AD_Process_UU | character varying(36) |  |  |  | AD_Process_UU; default `NULL::character varying` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |
| `executiontype` | Execution Type | character(1) |  |  | `B` Force Background, `F` Force Foreground | Execution Type defines whether the report/process will always run in background or foreground.; default `NULL::bpchar` |
| `allowmultipleexecution` | Allow Concurrent Execution | character varying(2) |  | yes | `N` Not from same user, `NA` Not from any user, `P` Not from same user and parameters, [2 more](#codes) | Allow or disallow executing a process/report multiple times concurrently; default `'P'::character varying` |
| `filenamepattern` | File Name Pattern | character varying(255) |  |  |  | File Name Pattern; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_process.ad_process_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process.ad_process_isdirectprint_check` | `isdirectprint = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_process.ad_process_isreport_check` | `isreport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_process.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_process.entitytype → ad_entitytype.entitytype |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_process.ad_form_id → ad_form.ad_form_id |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_process.ad_printformat_id → ad_printformat.ad_printformat_id |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_process.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_process.ad_workflow_id → ad_workflow.ad_workflow_id |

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

## Codes

The values the application's code names for 4 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSLEVEL` | `1` | Organization |
| `ACCESSLEVEL` | `2` | Client only |
| `ACCESSLEVEL` | `3` | Client+Organization |
| `ACCESSLEVEL` | `4` | System only |
| `ACCESSLEVEL` | `6` | System+Client |
| `ACCESSLEVEL` | `7` | All |
| `ALLOWMULTIPLEEXECUTION` | `N` | Not from same user |
| `ALLOWMULTIPLEEXECUTION` | `NA` | Not from any user |
| `ALLOWMULTIPLEEXECUTION` | `P` | Not from same user and parameters |
| `ALLOWMULTIPLEEXECUTION` | `PA` | Not from any user and same parameters |
| `ALLOWMULTIPLEEXECUTION` | `Y` | Yes |
| `EXECUTIONTYPE` | `B` | Force Background |
| `EXECUTIONTYPE` | `F` | Force Foreground |
| `SHOWHELP` | `A` | Ask user (for future use) |
| `SHOWHELP` | `N` | Don&#039;t show help |
| `SHOWHELP` | `S` | Run silently - Take Defaults |
| `SHOWHELP` | `Y` | Show Help |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |
| component | `org.idempiere.webservices` | read |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_process.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
