---
title: "AD_PACKAGE_EXP_DETAIL"
order: 97
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0c8932
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PACKAGE_EXP_DETAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Exp_Detail`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_package_exp_detail_id` | numeric(10,0) | PK | yes | Package Exp. Detail |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric |  | yes | Updated By |  |  |  |
| `ad_form_id` | numeric(10,0) |  |  | Special Form | [AD_FORM](../../../source/data-model/ad/ad_form.md) |  |  |
| `ad_impformat_id` | numeric(10,0) |  |  | Import Format | [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) |  |  |
| `ad_menu_id` | numeric(10,0) |  |  | Menu | [AD_MENU](../../../source/data-model/ad/ad_menu.md) |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_workflow_id` | numeric(10,0) |  |  | Workflow | [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) |  |  |
| `file_directory` | character varying(255) |  |  | File_Directory |  |  |  |
| `filename` | character varying(255) |  |  | File Name |  |  |  |
| `destination_filename` | character varying(255) |  |  | Destination_FileName |  |  |  |
| `destination_directory` | character varying(255) |  |  | Destination_Directory |  |  |  |
| `description` | character varying(1000) |  |  | Description |  |  |  |
| `dbtype` | character varying(22) |  |  | DB Type |  |  |  |
| `type` | character varying(10) |  | yes | Type |  |  |  |
| `target_directory` | character varying(255) |  |  | Target_Directory |  |  |  |
| `sqlstatement` | character varying(4000) |  |  | SQL Expression/Statement |  |  |  |
| `releaseno` | character varying(20) |  |  | Release No |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `name2` | character varying(60) |  |  | Name 2 |  |  |  |
| `line` | numeric |  |  | Line No |  |  |  |
| `ad_workbench_id` | numeric(10,0) |  |  |  |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_reportview_id` | numeric(10,0) |  |  | Report View | [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  |
| `ad_package_exp_id` | numeric(10,0) |  | yes | Package Exp | [AD_PACKAGE_EXP](../../../source/data-model/ad/ad_package_exp.md) |  |  |
| `ad_package_code_new` | character varying(2000) |  |  | New Package Code |  |  |  |
| `ad_package_code_old` | character varying(2000) |  |  | Old Package Code |  |  |  |
| `ad_val_rule_id` | numeric(10,0) |  |  | Dynamic Validation | [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) |  |  |
| `ad_message_id` | numeric(10,0) |  |  | Message | [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `ad_reference_id` | numeric(10,0) |  |  | Reference | [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  |
| `ad_modelvalidator_id` | numeric(10,0) |  |  | Model Validator | [AD_MODELVALIDATOR](../../../source/data-model/ad/ad_modelvalidator.md) |  |  |
| `ad_entitytype_id` | numeric(10,0) |  |  | Entity Type | [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) |  |  |
| `ad_package_exp_detail_uu` | character varying(36) |  |  | AD_Package_Exp_Detail_UU |  |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `execcode` | text |  |  | Execution Code |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_package_exp_detail.ad_entitytype_id → ad_entitytype.ad_entitytype_id | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_package_exp_detail.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | ad_package_exp_detail.ad_impformat_id → ad_impformat.ad_impformat_id | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_package_exp_detail.ad_infowindow_id → ad_infowindow.ad_infowindow_id | NO ACTION |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_package_exp_detail.ad_menu_id → ad_menu.ad_menu_id | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_package_exp_detail.ad_message_id → ad_message.ad_message_id | NO ACTION |
| [AD_MODELVALIDATOR](../../../source/data-model/ad/ad_modelvalidator.md) | ad_package_exp_detail.ad_modelvalidator_id → ad_modelvalidator.ad_modelvalidator_id | NO ACTION |
| [AD_PACKAGE_EXP](../../../source/data-model/ad/ad_package_exp.md) | ad_package_exp_detail.ad_package_exp_id → ad_package_exp.ad_package_exp_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_package_exp_detail.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_package_exp_detail.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_package_exp_detail.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_package_exp_detail.ad_reportview_id → ad_reportview.ad_reportview_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_package_exp_detail.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_package_exp_detail.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_package_exp_detail.ad_val_rule_id → ad_val_rule.ad_val_rule_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_package_exp_detail.ad_window_id → ad_window.ad_window_id | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_package_exp_detail.ad_workbench_id → ad_workbench.ad_workbench_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_package_exp_detail.ad_workflow_id → ad_workflow.ad_workflow_id | NO ACTION |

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_package_exp_detail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
