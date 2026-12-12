---
title: "Data dictionary — ASP"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.064bd8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — ASP

Every column of area **ASP**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_field_id` | numeric(10,0) | yes | identifier | Field | Field on a database table | → [AD_FIELD](../../source/data-model/ad/ad_field.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_process_para_id` | numeric(10,0) | yes | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_task_id` | numeric(10,0) | yes | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_wf_node_id` | numeric(10,0) | yes | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `asp_clientexception_id` | numeric(10,0) | no | identifier | Tenant Exception | Tenant Exception |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md) | `asp_clientexception_uu` | character varying(36) | yes | text | ASP_ClientException_UU | ASP_ClientException_UU |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `asp_clientlevel_id` | numeric(10,0) | no | identifier | Tenant Level | Tenant Level |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `asp_module_id` | numeric(10,0) | no | identifier | ASP Module | ASP Module | → [ASP_MODULE](../../source/data-model/asp/asp_module.md) |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md) | `asp_clientlevel_uu` | character varying(36) | yes | text | ASP_ClientLevel_UU | ASP_ClientLevel_UU |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `ad_field_id` | numeric(10,0) | no | identifier | Field | Field on a database table | → [AD_FIELD](../../source/data-model/ad/ad_field.md) |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `asp_field_id` | numeric(10,0) | no | identifier | ASP Field | ASP Field |  |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `asp_tab_id` | numeric(10,0) | yes | identifier | ASP Tab | ASP Tab | → [ASP_TAB](../../source/data-model/asp/asp_tab.md) |
| [ASP_FIELD](../../source/data-model/asp/asp_field.md) | `asp_field_uu` | character varying(36) | yes | text | ASP_Field_UU | ASP_Field_UU |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `ad_form_id` | numeric(10,0) | no | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `asp_form_id` | numeric(10,0) | no | identifier | ASP Form | ASP Form |  |
| [ASP_FORM](../../source/data-model/asp/asp_form.md) | `asp_form_uu` | character varying(36) | yes | text | ASP_Form_UU | ASP_Form_UU |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `asp_module_id` | numeric(10,0) | no | identifier | ASP Module | ASP Module | → [ASP_MODULE](../../source/data-model/asp/asp_module.md) |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [ASP_LEVEL](../../source/data-model/asp/asp_level.md) | `asp_level_uu` | character varying(36) | yes | text | ASP_Level_UU | ASP_Level_UU |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `asp_module_id` | numeric(10,0) | no | identifier | ASP Module | ASP Module |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [ASP_MODULE](../../source/data-model/asp/asp_module.md) | `asp_module_uu` | character varying(36) | yes | text | ASP_Module_UU | ASP_Module_UU |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `asp_process_id` | numeric(10,0) | no | identifier | ASP Process | ASP Process |  |
| [ASP_PROCESS](../../source/data-model/asp/asp_process.md) | `asp_process_uu` | character varying(36) | yes | text | ASP_Process_UU | ASP_Process_UU |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `ad_process_para_id` | numeric(10,0) | no | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `asp_process_para_id` | numeric(10,0) | no | identifier | ASP Process Parameter | ASP Process Parameter |  |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `asp_process_id` | numeric(10,0) | yes | identifier | ASP Process | ASP Process | → [ASP_PROCESS](../../source/data-model/asp/asp_process.md) |
| [ASP_PROCESS_PARA](../../source/data-model/asp/asp_process_para.md) | `asp_process_para_uu` | character varying(36) | yes | text | ASP_Process_Para_UU | ASP_Process_Para_UU |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `ad_ref_list_id` | numeric(10,0) | no | identifier | Reference List | Reference List based on Table | → [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `asp_ref_list_id` | numeric(10,0) | no | identifier | ASP_Ref_List | ASP_Ref_List |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `asp_ref_list_uu` | character varying(36) | yes | text | ASP_Ref_List_UU | ASP_Ref_List_UU |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `asp_status` | character(1) | yes | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_REF_LIST](../../source/data-model/asp/asp_ref_list.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `ad_tab_id` | numeric(10,0) | no | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `allfields` | character(1) | yes | flag | All Fields | All Fields | `Y`, `N`<br>check `allfields = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `asp_tab_id` | numeric(10,0) | no | identifier | ASP Tab | ASP Tab |  |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `asp_window_id` | numeric(10,0) | yes | identifier | ASP Window | ASP Window | → [ASP_WINDOW](../../source/data-model/asp/asp_window.md) |
| [ASP_TAB](../../source/data-model/asp/asp_tab.md) | `asp_tab_uu` | character varying(36) | yes | text | ASP_Tab_UU | ASP_Tab_UU |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `ad_task_id` | numeric(10,0) | no | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `asp_task_id` | numeric(10,0) | no | identifier | ASP Task | ASP Task |  |
| [ASP_TASK](../../source/data-model/asp/asp_task.md) | `asp_task_uu` | character varying(36) | yes | text | ASP_Task_UU | ASP_Task_UU |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `asp_window_id` | numeric(10,0) | no | identifier | ASP Window | ASP Window |  |
| [ASP_WINDOW](../../source/data-model/asp/asp_window.md) | `asp_window_uu` | character varying(36) | yes | text | ASP_Window_UU | ASP_Window_UU |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `asp_level_id` | numeric(10,0) | no | identifier | ASP Level | ASP Level | → [ASP_LEVEL](../../source/data-model/asp/asp_level.md) |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `asp_status` | character(1) | no | code | ASP Status | ASP Status | `H` = Hide; `S` = Show; `U` = Undefined |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `asp_workflow_id` | numeric(10,0) | no | identifier | ASP Workflow | ASP Workflow |  |
| [ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md) | `asp_workflow_uu` | character varying(36) | yes | text | ASP_Workflow_UU | ASP_Workflow_UU |  |
