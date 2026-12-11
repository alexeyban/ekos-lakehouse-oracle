---
title: "AD_ENTITYTYPE"
order: 44
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a0e471
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ENTITYTYPE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_EntityType`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `entitytype` | character varying(40) | PK | yes | Entity Type |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_entitytype_id` | numeric(10,0) |  | yes | Entity Type |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `version` | character varying(20) |  |  | Version |  |  |  |
| `modelpackage` | character varying(255) |  |  | Model Package |  |  |  |
| `classpath` | character varying(255) |  |  | Classpath |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `ad_entitytype_uu` | character varying(36) |  |  | AD_EntityType_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_entitytype.ad_entitytype_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | ad_chart.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) | ad_chartdatasource.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | ad_element.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | ad_fieldgroup.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | ad_form.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_image.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INDEXCOLUMN](../../../source/data-model/ad/ad_indexcolumn.md) | ad_indexcolumn.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | ad_infocolumn.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOPROCESS](../../../source/data-model/ad/ad_infoprocess.md) | ad_infoprocess.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_inforelated.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infowindow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_message.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MODELVALIDATOR](../../../source/data-model/ad/ad_modelvalidator.md) | ad_modelvalidator.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_MODIFICATION](../../../source/data-model/ad/ad_modification.md) | ad_modification.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_entitytype_id → ad_entitytype.ad_entitytype_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | ad_process_para.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_reference.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | ad_ref_list.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_RELATIONTYPE](../../../source/data-model/ad/ad_relationtype.md) | ad_relationtype.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) | ad_replicationstrategy.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REPLICATIONTABLE](../../../source/data-model/ad/ad_replicationtable.md) | ad_replicationtable.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_reportview.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | ad_rule.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_SEARCHDEFINITION](../../../source/data-model/ad/ad_searchdefinition.md) | ad_searchdefinition.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statusline.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_style.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_STYLELINE](../../../source/data-model/ad/ad_styleline.md) | ad_styleline.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_SYSCONFIG](../../../source/data-model/ad/ad_sysconfig.md) | ad_sysconfig.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TABLEINDEX](../../../source/data-model/ad/ad_tableindex.md) | ad_tableindex.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_task.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) | ad_toolbarbutton.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_val_rule.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_VIEWCOLUMN](../../../source/data-model/ad/ad_viewcolumn.md) | ad_viewcolumn.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_VIEWCOMPONENT](../../../source/data-model/ad/ad_viewcomponent.md) | ad_viewcomponent.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NEXTCONDITION](../../../source/data-model/ad/ad_wf_nextcondition.md) | ad_wf_nextcondition.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | ad_wf_nodenext.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_NODE_PARA](../../../source/data-model/ad/ad_wf_node_para.md) | ad_wf_node_para.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_responsible.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_window.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbench.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | ad_workbenchwindow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_ZOOMCONDITION](../../../source/data-model/ad/ad_zoomcondition.md) | ad_zoomcondition.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) | pa_colorschema.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) | pa_measurecalc.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PP_ORDER_NODENEXT](../../../source/data-model/pp/pp_order_nodenext.md) | pp_order_nodenext.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PP_ORDER_WORKFLOW](../../../source/data-model/pp/pp_order_workflow.md) | pp_order_workflow.entitytype → ad_entitytype.entitytype | NO ACTION |
| [PP_WF_NODE_PRODUCT](../../../source/data-model/pp/pp_wf_node_product.md) | pp_wf_node_product.entitytype → ad_entitytype.entitytype | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_CHART : ""
  AD_ENTITYTYPE ||--o{ AD_CHARTDATASOURCE : ""
  AD_ENTITYTYPE ||--o{ AD_COLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_ELEMENT : ""
  AD_ENTITYTYPE ||--o{ AD_FIELD : ""
  AD_ENTITYTYPE ||--o{ AD_FIELDGROUP : ""
  AD_ENTITYTYPE ||--o{ AD_FORM : ""
  AD_ENTITYTYPE ||--o{ AD_IMAGE : ""
  AD_ENTITYTYPE ||--o{ AD_INDEXCOLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_INFOCOLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_INFOPROCESS : ""
  AD_ENTITYTYPE ||--o{ AD_INFORELATED : ""
  AD_ENTITYTYPE ||--o{ AD_INFOWINDOW : ""
  AD_ENTITYTYPE ||--o{ AD_MENU : ""
  AD_ENTITYTYPE ||--o{ AD_MESSAGE : ""
  AD_ENTITYTYPE ||--o{ AD_MODELVALIDATOR : ""
  AD_ENTITYTYPE ||--o{ AD_MODIFICATION : ""
  AD_ENTITYTYPE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS_PARA : ""
  AD_ENTITYTYPE ||--o{ AD_REFERENCE : ""
  AD_ENTITYTYPE ||--o{ AD_REF_LIST : ""
  AD_ENTITYTYPE ||--o{ AD_REF_TABLE : ""
  AD_ENTITYTYPE ||--o{ AD_RELATIONTYPE : ""
  AD_ENTITYTYPE ||--o{ AD_REPLICATIONSTRATEGY : ""
  AD_ENTITYTYPE ||--o{ AD_REPLICATIONTABLE : ""
  AD_ENTITYTYPE ||--o{ AD_REPORTVIEW : ""
  AD_ENTITYTYPE ||--o{ AD_RULE : ""
  AD_ENTITYTYPE ||--o{ AD_SEARCHDEFINITION : ""
```

30 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VERSION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_entitytype.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
