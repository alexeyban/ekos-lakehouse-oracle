---
title: "AD_PACKAGE_EXP_DETAIL"
order: 97
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f7fb4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_EXP_DETAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Exp_Detail`, access level 6 - System - Client.

## Columns

44 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_package_exp_detail_id` | Package Exp. Detail | numeric(10,0) | PK | yes |  | Package Exp. Detail |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric |  | yes |  | User who updated this records |
| `ad_form_id` | Special Form | numeric(10,0) | → [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  | Special Form |
| `ad_impformat_id` | Import Format | numeric(10,0) | → [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) |  |  | Import Format |
| `ad_menu_id` | Menu | numeric(10,0) | → [AD_MENU](../../../source/data-model/ad/ad_menu.md) |  |  | Identifies a Menu |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | Process or Report |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window |
| `ad_workflow_id` | Workflow | numeric(10,0) | → [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  | Workflow or combination of tasks |
| `file_directory` | File_Directory | character varying(255) |  |  |  | File_Directory |
| `filename` | File Name | character varying(255) |  |  |  | Name of the local file or URL |
| `destination_filename` | Destination_FileName | character varying(255) |  |  |  | Destination_FileName |
| `destination_directory` | Destination_Directory | character varying(255) |  |  |  | Destination_Directory |
| `description` | Description | character varying(1000) |  |  |  | Optional short description of the record |
| `dbtype` | DB Type | character varying(22) |  |  | `ALL` All Database Types, `DB2` DB2, `Firebird` Firebird, [5 more](#codes) | DB Type |
| `type` | Type | character varying(10) |  | yes | `B` Workbench, `C` File - Code or other, `D` Data, [22 more](#codes) | Type of Validation (SQL, Java Script, Java Language) |
| `target_directory` | Target_Directory | character varying(255) |  |  |  | Target_Directory |
| `sqlstatement` | SQL Expression/Statement | character varying(4000) |  |  |  | SQL Expression/Statement |
| `releaseno` | Release No | character varying(20) |  |  | `Release 2.5.2a` Release 2.5.2a, `Release 2.5.2b` Release 2.5.2b, `Release 2.5.2c` Release 2.5.2c, [8 more](#codes) | Internal Release Number |
| `processing` | Process Now | character(1) |  | yes | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed |
| `name2` | Name 2 | character varying(60) |  |  |  | Additional Name |
| `line` | Line No | numeric |  |  |  | Unique line for this document |
| `ad_workbench_id` |  | numeric(10,0) | → [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) |  |  |  |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information |
| `ad_reportview_id` | Report View | numeric(10,0) | → [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  | View used to generate this report |
| `ad_package_exp_id` | Package Exp | numeric(10,0) | → [AD_PACKAGE_EXP](../../../source/data-model/ad/ad_package_exp.md) | yes |  | Package Exp. |
| `ad_package_code_new` | New Package Code | character varying(2000) |  |  |  | New Package Code |
| `ad_package_code_old` | Old Package Code | character varying(2000) |  |  |  | Old Package Code |
| `ad_val_rule_id` | Dynamic Validation | numeric(10,0) | → [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  | Dynamic Validation Rule |
| `ad_message_id` | Message | numeric(10,0) | → [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  | System Message |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation |
| `ad_modelvalidator_id` | Model Validator | numeric(10,0) | → [AD_MODELVALIDATOR](../../../source/data-model/ad/ad_modelvalidator.md) |  |  | Model Validator; default `NULL::numeric` |
| `ad_entitytype_id` | Entity Type | numeric(10,0) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) |  |  | System Entity Type; default `NULL::numeric` |
| `ad_package_exp_detail_uu` | AD_Package_Exp_Detail_UU | character varying(36) |  |  |  | AD_Package_Exp_Detail_UU; default `NULL::character varying` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |
| `execcode` | Execution Code | text |  |  |  | Execution Code |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 18 rows).

| table | columns |
|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_package_exp_detail.ad_entitytype_id → ad_entitytype.ad_entitytype_id |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_package_exp_detail.ad_form_id → ad_form.ad_form_id |
| [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | ad_package_exp_detail.ad_impformat_id → ad_impformat.ad_impformat_id |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_package_exp_detail.ad_infowindow_id → ad_infowindow.ad_infowindow_id |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_package_exp_detail.ad_menu_id → ad_menu.ad_menu_id |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_package_exp_detail.ad_message_id → ad_message.ad_message_id |
| [AD_MODELVALIDATOR](../../../source/data-model/ad/ad_modelvalidator.md) | ad_package_exp_detail.ad_modelvalidator_id → ad_modelvalidator.ad_modelvalidator_id |
| [AD_PACKAGE_EXP](../../../source/data-model/ad/ad_package_exp.md) | ad_package_exp_detail.ad_package_exp_id → ad_package_exp.ad_package_exp_id |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_package_exp_detail.ad_printformat_id → ad_printformat.ad_printformat_id |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_package_exp_detail.ad_process_id → ad_process.ad_process_id |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_package_exp_detail.ad_reference_id → ad_reference.ad_reference_id |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_package_exp_detail.ad_reportview_id → ad_reportview.ad_reportview_id |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_package_exp_detail.ad_role_id → ad_role.ad_role_id |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_package_exp_detail.ad_table_id → ad_table.ad_table_id |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_package_exp_detail.ad_val_rule_id → ad_val_rule.ad_val_rule_id |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_package_exp_detail.ad_window_id → ad_window.ad_window_id |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_package_exp_detail.ad_workbench_id → ad_workbench.ad_workbench_id |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_package_exp_detail.ad_workflow_id → ad_workflow.ad_workflow_id |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_FORM ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_IMPFORMAT ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_INFOWINDOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_MENU ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_MESSAGE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_MODELVALIDATOR ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PACKAGE_EXP ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PRINTFORMAT ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PROCESS ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_REFERENCE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_REPORTVIEW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_ROLE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_TABLE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_VAL_RULE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WINDOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WORKBENCH ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WORKFLOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DBTYPE` | `ALL` | All Database Types |
| `DBTYPE` | `DB2` | DB2 |
| `DBTYPE` | `Firebird` | Firebird |
| `DBTYPE` | `MySQL` | MySQL |
| `DBTYPE` | `Oracle` | Oracle |
| `DBTYPE` | `Postgres` | Postgres |
| `DBTYPE` | `SQL` | SQL Server |
| `DBTYPE` | `Sybase` | Sybase |
| `RELEASENO` | `Release 2.5.2a` | Release 2.5.2a |
| `RELEASENO` | `Release 2.5.2b` | Release 2.5.2b |
| `RELEASENO` | `Release 2.5.2c` | Release 2.5.2c |
| `RELEASENO` | `Release 2.5.2d` | Release 2.5.2d |
| `RELEASENO` | `Release 2.5.2e` | Release 2.5.2e |
| `RELEASENO` | `Release 2.5.3a` | Release 2.5.3a |
| `RELEASENO` | `Release 2.5.3b` | Release 2.5.3b |
| `RELEASENO` | `Release 3.1.0` | Release 3.1.0 |
| `RELEASENO` | `Release 3.2.0` | Release 3.2.0 |
| `RELEASENO` | `Release 3.3.0` | Release 3.3.0 |
| `RELEASENO` | `all` | No specific release |
| `TYPE` | `B` | Workbench |
| `TYPE` | `C` | File - Code or other |
| `TYPE` | `D` | Data |
| `TYPE` | `DS` | Data Single |
| `TYPE` | `ET` | Entity Type |
| `TYPE` | `F` | Workflow |
| `TYPE` | `IMP` | Import Format |
| `TYPE` | `IW` | Info Window |
| `TYPE` | `M` | Application or Module |
| `TYPE` | `MSG` | Message |
| `TYPE` | `MV` | Model Validator |
| `TYPE` | `P` | Process/Report |
| `TYPE` | `PFT` | PrintFormat |
| `TYPE` | `R` | ReportView |
| `TYPE` | `REF` | Reference |
| `TYPE` | `S` | Role |
| `TYPE` | `SCJ` | Script JSR223 |
| `TYPE` | `SH` | Shell Script |
| `TYPE` | `SNI` | Code Snippet |
| `TYPE` | `SQL` | SQL Statement |
| `TYPE` | `SQM` | SQL Mandatory |
| `TYPE` | `T` | Table |
| `TYPE` | `V` | Dynamic Validation Rule |
| `TYPE` | `W` | Window |
| `TYPE` | `X` | Form |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |

## Schema history

88 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_exp_detail.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
