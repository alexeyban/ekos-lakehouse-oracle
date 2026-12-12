---
title: "AD_ROLE"
order: 155
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e73a50
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ROLE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Role`, access level 6 - System - Client.

## Columns

56 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_role_id` | Role | numeric(10,0) | PK | yes |  | Responsibility Role |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `userlevel` | User Level | character(3) |  | yes | `  O` Organization, ` C ` Client, ` CO` Client+Organization, [1 more](#codes) | System Tenant Organization; default `'  O'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `amtapproval` | Approval Amount | numeric |  |  |  | The approval amount limit for this role; default `0` |
| `ad_tree_menu_id` | Menu Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) |  |  | Tree of the menu |
| `ismanual` | Manual | character(1) |  | yes | `Y` yes, `N` no | This is a manual process; default `'Y'::bpchar` |
| `isshowacct` | Show Accounting | character(1) |  | yes | `Y` yes, `N` no | Users with this role can see accounting information; default `'Y'::bpchar` |
| `ispersonallock` | Personal Lock | character(1) |  | yes | `Y` yes, `N` no | Allow users with role to lock access to personal records; default `'N'::bpchar` |
| `ispersonalaccess` | Personal Access | character(1) |  | yes | `Y` yes, `N` no | Allow access to all personal records; default `'N'::bpchar` |
| `iscanexport` | Can Export | character(1) |  | yes | `Y` yes, `N` no | Users with this role can export data; default `'Y'::bpchar` |
| `iscanreport` | Can Report | character(1) |  | yes | `Y` yes, `N` no | Users with this role can create reports; default `'Y'::bpchar` |
| `supervisor_id` | Supervisor | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Supervisor for this user/organization - used for escalation and approval |
| `iscanapproveowndoc` | Approve own Documents | character(1) |  | yes | `Y` yes, `N` no | Users with this role can approve their own documents; default `'Y'::bpchar` |
| `isaccessallorgs` | Access all Orgs | character(1) |  | yes | `Y` yes, `N` no | Access all Organizations (no org access control) of the tenant; default `'N'::bpchar` |
| `ischangelog` | Maintain Change Log | character(1) |  | yes | `Y` yes, `N` no | Maintain a log of changes; default `'N'::bpchar` |
| `preferencetype` | Preference Level | character(1) |  | yes | `C` Client, `N` None, `O` Organization, [1 more](#codes) | Determines what preferences the user can set; default `'C'::bpchar` |
| `overwritepricelimit` | Overwrite Price Limit | character(1) |  | yes | `Y` yes, `N` no | Overwrite Price Limit if the Price List  enforces the Price Limit; default `'N'::bpchar` |
| `isuseuserorgaccess` | Use User Org Access | character(1) |  | yes | `Y` yes, `N` no | Use Org Access defined by user instead of Role Org Access; default `'N'::bpchar` |
| `ad_tree_org_id` | Organization Tree | numeric(10,0) | → [AD_TREE](../../../source/data-model/ad/ad_tree.md) (code) |  |  | Trees are used for (financial) reporting and security access (via role) |
| `confirmqueryrecords` | Confirm Query Records | numeric(10,0) |  | yes |  | Require Confirmation if more records will be returned by the query (If not defined 500); default `0` |
| `maxqueryrecords` | Max Query Records | numeric(10,0) |  | yes |  | If defined, you cannot query more records as defined - the query criteria needs to be changed to query less records; default `0` |
| `connectionprofile` |  | character(1) |  |  |  |  |
| `allow_info_account` | Allow Info Account | character(1) |  | yes | `Y` yes, `N` no | Allow Info Account; default `'Y'::bpchar` |
| `allow_info_asset` | Allow Info Asset | character(1) |  | yes | `Y` yes, `N` no | Allow Info Asset; default `'Y'::bpchar` |
| `allow_info_bpartner` | Allow Info BPartner | character(1) |  | yes | `Y` yes, `N` no | Allow Info BPartner; default `'Y'::bpchar` |
| `allow_info_cashjournal` |  | character(1) |  | yes |  | default `'N'::bpchar` |
| `allow_info_inout` | Allow Shipment Info | character(1) |  | yes | `Y` yes, `N` no | Allow Shipment Info; default `'Y'::bpchar` |
| `allow_info_invoice` | Allow Info Invoice | character(1) |  | yes | `Y` yes, `N` no | Allow Info Invoice; default `'Y'::bpchar` |
| `allow_info_order` | Allow Info Order | character(1) |  | yes | `Y` yes, `N` no | Allow Info Order; default `'Y'::bpchar` |
| `allow_info_payment` | Allow Info Payment | character(1) |  | yes | `Y` yes, `N` no | Allow Info Payment; default `'Y'::bpchar` |
| `allow_info_product` | Allow Info Product | character(1) |  | yes | `Y` yes, `N` no | Allow Info Product; default `'Y'::bpchar` |
| `allow_info_resource` | Allow Info Resource | character(1) |  | yes | `Y` yes, `N` no | Allow Info Resource; default `'Y'::bpchar` |
| `allow_info_schedule` | Allow Info Schedule | character(1) |  | yes | `Y` yes, `N` no | Allow Info Schedule; default `'Y'::bpchar` |
| `userdiscount` | User Discount | numeric(22,2) |  |  |  | User Discount |
| `allow_info_mrp` |  | character(1) |  | yes |  | default `'N'::bpchar` |
| `allow_info_crp` |  | character(1) |  | yes |  | default `'N'::bpchar` |
| `isdiscountuptolimitprice` | Is Discount Up to Limit Price | character(1) |  | yes | `Y` yes, `N` no | Is Discount Up to Limit Price; default `'N'::bpchar` |
| `isdiscountallowedontotal` | Is Discount Allowed On Total | character(1) |  | yes | `Y` yes, `N` no | Is Discount Allowed On Total; default `'N'::bpchar` |
| `amtapprovalaccum` | Approval Amount Accumulated | numeric |  |  |  | The approval amount limit for this role accumulated on a period |
| `daysapprovalaccum` | Days Approval Accumulated | numeric(10,0) |  |  |  | The days approval indicates the days to take into account to verify the accumulated approval amount. |
| `ad_role_uu` | AD_Role_UU | character varying(36) |  |  |  | AD_Role_UU; default `NULL::character varying` |
| `ismenuautoexpand` | Auto expand menu | character(1) |  | yes | `Y` yes, `N` no | If ticked, the menu is automatically expanded; default `'N'::bpchar` |
| `ismasterrole` | Role Template | character(1) |  | yes | `Y` yes, `N` no | A role template cannot be assigned to users, it is intended to define access to menu option and documents and inherit to other roles; default `'N'::bpchar` |
| `isaccessadvanced` | Access Advanced | character(1) |  |  | `Y` yes, `N` no | Access Advanced; default `'N'::bpchar` |
| `roletype` | Role Type | character varying(2) |  |  | `E1` External App 1, `E2` External App 2, `E3` External App 3, [7 more](#codes) | Role Type; default `NULL::character varying` |
| `isclientadministrator` | Tenant Administrator | character(1) |  | yes | `Y` yes, `N` no | This role is a tenant administrator; default `'N'::bpchar` |
| `predefinedcontextvariables` | Predefined Context Variables | character varying(4000) |  |  |  | Predefined context variables to inject when opening a menu entry or a window; default `NULL::character varying` |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PREFERENCETYPE` | `C` | Client |
| `PREFERENCETYPE` | `N` | None |
| `PREFERENCETYPE` | `O` | Organization |
| `PREFERENCETYPE` | `U` | User |
| `ROLETYPE` | `E1` | External App 1 |
| `ROLETYPE` | `E2` | External App 2 |
| `ROLETYPE` | `E3` | External App 3 |
| `ROLETYPE` | `E4` | External App 4 |
| `ROLETYPE` | `E5` | External App 5 |
| `ROLETYPE` | `MO` | Mobile |
| `ROLETYPE` | `SS` | System Support |
| `ROLETYPE` | `SW` | Swing |
| `ROLETYPE` | `WS` | WebService |
| `ROLETYPE` | `ZK` | WebUI |
| `USERLEVEL` | `  O` | Organization |
| `USERLEVEL` | ` C ` | Client |
| `USERLEVEL` | ` CO` | Client+Organization |
| `USERLEVEL` | `S  ` | System |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 10 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.pipo` |
| component | `org.adempiere.ui.zk` |
| component | `org.idempiere.webservices` |
| routine | `ad_allroles_v` |
| routine | `ad_alluserroles_v` |
| routine | `ad_sessioninfo_v` |
| routine | `ad_user_roles_v` |
| routine | [role_access_update](../../../source/logic/role_access_update.md) |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_role.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
