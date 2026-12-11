---
title: "AD_ROLE"
order: 155
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6dd494
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ROLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Role`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_role_id` | numeric(10,0) | PK | yes | Role |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `userlevel` | character(3) |  | yes | User Level |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `amtapproval` | numeric |  |  | Approval Amount |  |  |  |
| `ad_tree_menu_id` | numeric(10,0) |  |  | Menu Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `ismanual` | character(1) |  | yes | Manual |  |  |  |
| `isshowacct` | character(1) |  | yes | Show Accounting |  |  |  |
| `ispersonallock` | character(1) |  | yes | Personal Lock |  |  |  |
| `ispersonalaccess` | character(1) |  | yes | Personal Access |  |  |  |
| `iscanexport` | character(1) |  | yes | Can Export |  |  |  |
| `iscanreport` | character(1) |  | yes | Can Report |  |  |  |
| `supervisor_id` | numeric(10,0) |  |  | Supervisor | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `iscanapproveowndoc` | character(1) |  | yes | Approve own Documents |  |  |  |
| `isaccessallorgs` | character(1) |  | yes | Access all Orgs |  |  |  |
| `ischangelog` | character(1) |  | yes | Maintain Change Log |  |  |  |
| `preferencetype` | character(1) |  | yes | Preference Level |  |  |  |
| `overwritepricelimit` | character(1) |  | yes | Overwrite Price Limit |  |  |  |
| `isuseuserorgaccess` | character(1) |  | yes | Use User Org Access |  |  |  |
| `ad_tree_org_id` | numeric(10,0) |  |  | Organization Tree | [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  |
| `confirmqueryrecords` | numeric(10,0) |  | yes | Confirm Query Records |  |  |  |
| `maxqueryrecords` | numeric(10,0) |  | yes | Max Query Records |  |  |  |
| `connectionprofile` | character(1) |  |  |  |  |  |  |
| `allow_info_account` | character(1) |  | yes | Allow Info Account |  |  |  |
| `allow_info_asset` | character(1) |  | yes | Allow Info Asset |  |  |  |
| `allow_info_bpartner` | character(1) |  | yes | Allow Info BPartner |  |  |  |
| `allow_info_cashjournal` | character(1) |  | yes |  |  |  |  |
| `allow_info_inout` | character(1) |  | yes | Allow Shipment Info |  |  |  |
| `allow_info_invoice` | character(1) |  | yes | Allow Info Invoice |  |  |  |
| `allow_info_order` | character(1) |  | yes | Allow Info Order |  |  |  |
| `allow_info_payment` | character(1) |  | yes | Allow Info Payment |  |  |  |
| `allow_info_product` | character(1) |  | yes | Allow Info Product |  |  |  |
| `allow_info_resource` | character(1) |  | yes | Allow Info Resource |  |  |  |
| `allow_info_schedule` | character(1) |  | yes | Allow Info Schedule |  |  |  |
| `userdiscount` | numeric(22,2) |  |  | User Discount |  |  |  |
| `allow_info_mrp` | character(1) |  | yes |  |  |  |  |
| `allow_info_crp` | character(1) |  | yes |  |  |  |  |
| `isdiscountuptolimitprice` | character(1) |  | yes | Is Discount Up to Limit Price |  |  |  |
| `isdiscountallowedontotal` | character(1) |  | yes | Is Discount Allowed On Total |  |  |  |
| `amtapprovalaccum` | numeric |  |  | Approval Amount Accumulated |  |  |  |
| `daysapprovalaccum` | numeric(10,0) |  |  | Days Approval Accumulated |  |  |  |
| `ad_role_uu` | character varying(36) |  |  | AD_Role_UU |  |  |  |
| `ismenuautoexpand` | character(1) |  | yes | Auto expand menu |  |  |  |
| `ismasterrole` | character(1) |  | yes | Role Template |  |  |  |
| `isaccessadvanced` | character(1) |  |  | Access Advanced |  |  |  |
| `roletype` | character varying(2) |  |  | Role Type |  |  |  |
| `isclientadministrator` | character(1) |  | yes | Tenant Administrator |  |  |  |
| `predefinedcontextvariables` | character varying(4000) |  |  | Predefined Context Variables |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_role.ad_role_allow_info_crp_check` | `allow_info_crp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_role.ad_role_allow_info_mrp_check` | `allow_info_mrp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_role.ad_role_isaccessadvanced_check` | `isaccessadvanced = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_role.ad_role_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_role.ad_role_isclientadministrator_check` | `isclientadministrator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_role.ad_role_ismasterrole_check` | `ismasterrole = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_role.ad_role_ismenuautoexpand_check` | `ismenuautoexpand = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_role.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_role.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | ad_role.ad_tree_menu_id → ad_tree.ad_tree_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_role.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | ad_role.c_currency_id → c_currency.c_currency_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ALERTRECIPIENT](../../../source/data-model/ad/ad_alertrecipient.md) | ad_alertrecipient.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | ad_broadcastmessage.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_COLUMN_ACCESS](../../../source/data-model/ad/ad_column_access.md) | ad_column_access.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_DOCUMENT_ACTION_ACCESS](../../../source/data-model/ad/ad_document_action_access.md) | ad_document_action_access.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_FORM_ACCESS](../../../source/data-model/ad/ad_form_access.md) | ad_form_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | ad_importtemplateaccess.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_INFOWINDOW_ACCESS](../../../source/data-model/ad/ad_infowindow_access.md) | ad_infowindow_access.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_PROCESS_ACCESS](../../../source/data-model/ad/ad_process_access.md) | ad_process_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_RECENTITEM](../../../source/data-model/ad/ad_recentitem.md) | ad_recentitem.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_RECORD_ACCESS](../../../source/data-model/ad/ad_record_access.md) | ad_record_access.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_ROLE_INCLUDED](../../../source/data-model/ad/ad_role_included.md) | ad_role_included.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_ROLE_ORGACCESS](../../../source/data-model/ad/ad_role_orgaccess.md) | ad_role_orgaccess.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_SCHEDULERRECIPIENT](../../../source/data-model/ad/ad_schedulerrecipient.md) | ad_schedulerrecipient.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_SESSION](../../../source/data-model/ad/ad_session.md) | ad_session.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_TABLEVALRULE](../../../source/data-model/ad/ad_tablevalrule.md) | ad_tablevalrule.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TABLE_ACCESS](../../../source/data-model/ad/ad_table_access.md) | ad_table_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TASK_ACCESS](../../../source/data-model/ad/ad_task_access.md) | ad_task_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | ad_toolbarbuttonrestrict.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | ad_userdef_proc.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | ad_userdef_theme.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | ad_userdef_win.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) | ad_userquery.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USER_ROLES](../../../source/data-model/ad/ad_user_roles.md) | ad_user_roles.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_responsible.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_WINDOW_ACCESS](../../../source/data-model/ad/ad_window_access.md) | ad_window_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_WORKFLOW_ACCESS](../../../source/data-model/ad/ad_workflow_access.md) | ad_workflow_access.ad_role_id → ad_role.ad_role_id | CASCADE |
| [CM_ACCESSLISTROLE](../../../source/data-model/cm/cm_accesslistrole.md) | cm_accesslistrole.ad_role_id → ad_role.ad_role_id | CASCADE |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) | pa_dashboardcontent_access.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [PA_DASHBOARDPREFERENCE](../../../source/data-model/pa/pa_dashboardpreference.md) | pa_dashboardpreference.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.ad_role_id → ad_role.ad_role_id | CASCADE |
| [PA_DOCUMENTSTATUSACCESS](../../../source/data-model/pa/pa_documentstatusaccess.md) | pa_documentstatusaccess.ad_role_id → ad_role.ad_role_id | CASCADE |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goal.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [U_ROLEMENU](../../../source/data-model/u/u_rolemenu.md) | u_rolemenu.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [WS_WEBSERVICETYPEACCESS](../../../source/data-model/ws/ws_webservicetypeaccess.md) | ws_webservicetypeaccess.ad_role_id → ad_role.ad_role_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_ROLE : ""
  AD_ORG ||--o{ AD_ROLE : ""
  AD_ROLE ||--o{ AD_ALERTRECIPIENT : ""
  AD_ROLE ||--o{ AD_BROADCASTMESSAGE : ""
  AD_ROLE ||--o{ AD_COLUMN_ACCESS : ""
  AD_ROLE ||--o{ AD_DOCUMENT_ACTION_ACCESS : ""
  AD_ROLE ||--o{ AD_FORM_ACCESS : ""
  AD_ROLE ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_ROLE ||--o{ AD_INFOWINDOW_ACCESS : ""
  AD_ROLE ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_ROLE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_ROLE ||--o{ AD_PROCESS_ACCESS : ""
  AD_ROLE ||--o{ AD_RECENTITEM : ""
  AD_ROLE ||--o{ AD_RECORD_ACCESS : ""
  AD_ROLE ||--o{ AD_ROLE_INCLUDED : ""
  AD_ROLE ||--o{ AD_ROLE_ORGACCESS : ""
  AD_ROLE ||--o{ AD_SCHEDULERRECIPIENT : ""
  AD_ROLE ||--o{ AD_SESSION : ""
  AD_ROLE ||--o{ AD_TABLEVALRULE : ""
  AD_ROLE ||--o{ AD_TABLE_ACCESS : ""
  AD_ROLE ||--o{ AD_TASK_ACCESS : ""
  AD_ROLE ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
  AD_ROLE ||--o{ AD_USERDEF_INFO : ""
  AD_ROLE ||--o{ AD_USERDEF_PROC : ""
  AD_ROLE ||--o{ AD_USERDEF_THEME : ""
  AD_ROLE ||--o{ AD_USERDEF_WIN : ""
  AD_ROLE ||--o{ AD_USERQUERY : ""
  AD_TREE ||--o{ AD_ROLE : ""
  AD_USER ||--o{ AD_ROLE : ""
```

16 more neighbour(s) not drawn.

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
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.pipo` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| component | `org.idempiere.webservices` | read |  |  |
| routine | `ad_allroles_v` | read |  |  |
| routine | `ad_alluserroles_v` | read |  |  |
| routine | `ad_sessioninfo_v` | read |  |  |
| routine | `ad_user_roles_v` | read |  |  |
| routine | [role_access_update](../../../source/logic/role_access_update.md) | read |  |  |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-10-14T15:35 | iD12 | `modify_column` | UserLevel | IDEMPIERE-6697 |
| 2025-10-14T15:35 | iD12 | `modify_column` | UserLevel | IDEMPIERE-6697 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-26T23:58 | iD11 | `add_column` | PredefinedContextVariables | IDEMPIERE-5647 |
| 2023-03-26T23:58 | iD11 | `add_column` | PredefinedContextVariables | IDEMPIERE-5647 |
| 2022-03-03T14:17 | i9 | `add_column` | IsClientAdministrator | IDEMPIERE-5214 |
| 2022-03-03T14:17 | i9 | `add_column` | IsClientAdministrator | IDEMPIERE-5214 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_role.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
