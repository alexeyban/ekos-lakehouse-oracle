---
title: "AD_CLIENT"
order: 26
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7fdaa0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_CLIENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Client`, access level 6 - System - Client.

## Columns

42 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `smtphost` | Mail Host | character varying(60) |  |  | Hostname of Mail Server for SMTP and IMAP |
| `requestemail` | Request EMail | character varying(60) |  |  | EMail address to send automated mails from or receive mails for automated processing (fully qualified); ⚠️ may hold personal data (email) |
| `requestuser` | Request User | character varying(60) |  |  | User Name (ID) of the email owner |
| `requestuserpw` | Request User Password | character varying(255) |  |  | Password of the user name (ID) for mail processing |
| `requestfolder` | Request Folder | character varying(20) |  |  | EMail folder to process incoming emails; if empty INBOX is used |
| `ad_language` | Language | character varying(6) |  |  | Language for this entity |
| `ismultilingualdocument` | Multi Lingual Documents | character(1) | yes | `Y` yes, `N` no | Documents are Multi Lingual; default `'N'::bpchar` |
| `issmtpauthorization` | SMTP Authentication | character(1) | yes | `Y` yes, `N` no | Your mail server requires Authentication; default `'N'::bpchar` |
| `isusebetafunctions` | Use Beta Functions | character(1) | yes | `Y` yes, `N` no | Enable the use of Beta Functionality; default `'N'::bpchar` |
| `ldapquery` |  | character varying(255) |  |  |  |
| `modelvalidationclasses` | Model Validation Classes | character varying(255) |  |  | List of data model validation classes separated by ; |
| `autoarchive` | Auto Archive | character(1) | yes | `1` All (Reports, Documents), `2` Documents, `3` External Documents, [1 more](#codes) | Enable and level of automatic Archive of documents; default `'N'::bpchar` |
| `mmpolicy` | Material Policy | character(1) | yes | `F` FiFo, `L` LiFo | Material Movement Policy; default `'F'::bpchar` |
| `emailtest` | EMail Test | character(1) |  |  | Test EMail; ⚠️ may hold personal data (email) |
| `isserveremail` |  | character(1) |  |  | ⚠️ may hold personal data (email) |
| `documentdir` | Document Directory | character varying(60) |  |  | Directory for documents from the application server |
| `ispostimmediate` | Post Immediately (Deprecated) | character(1) | yes | `Y` yes, `N` no | Post the accounting immediately for testing (Deprecated); default `'N'::bpchar` |
| `iscostimmediate` |  | character(1) | yes |  | default `'N'::bpchar` |
| `storeattachmentsonfilesystem` |  | character(1) | yes |  | default `'N'::bpchar` |
| `windowsattachmentpath` |  | character varying(255) |  |  |  |
| `unixattachmentpath` |  | character varying(255) |  |  |  |
| `storearchiveonfilesystem` |  | character(1) | yes |  | default `'N'::bpchar` |
| `windowsarchivepath` |  | character varying(255) |  |  |  |
| `unixarchivepath` |  | character varying(255) |  |  |  |
| `isuseasp` | Is Use ASP | character(1) | yes | `Y` yes, `N` no | Is Use ASP; default `'N'::bpchar` |
| `ad_replicationstrategy_id` | Replication Strategy | numeric(10,0) |  |  | Data Replication Strategy |
| `ad_client_uu` | AD_Client_UU | character varying(36) |  |  | AD_Client_UU; default `NULL::character varying` |
| `ad_passwordrule_id` | Password Policies | numeric(10,0) |  |  | Password Policies; ⚠️ may hold personal data (credential); default `NULL::numeric` |
| `issecuresmtp` | SMTP SSL/TLS | character(1) | yes | `Y` yes, `N` no | Use SSL/TLS for SMTP; default `'N'::bpchar` |
| `smtpport` | SMTP Port | numeric(10,0) |  |  | SMTP Port Number; default `NULL::numeric` |
| `loginprefix` | Login Prefix | character varying(40) |  |  | Login Prefix; default `NULL::character varying` |
| `authenticationtype` | Authentication Type | character varying(10) | yes | `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only | Authentication Type; default `'AAS'::character varying` |

key is given for 4 of 42 rows only: `ad_client_id` (PK); `ad_language` (→ [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md)); `ad_replicationstrategy_id` (→ [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md)); `ad_passwordrule_id` (→ [AD_PASSWORDRULE](../../../source/data-model/ad/ad_passwordrule.md)).

## Check constraints

| name | expression |
|---|---|
| `ad_client.ad_client_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_client.ad_client_issecuresmtp_check` | `issecuresmtp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_client.ad_client_isuseasp_check` | `isuseasp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_client.ad_language → ad_language.ad_language | NO ACTION |
| [AD_PASSWORDRULE](../../../source/data-model/ad/ad_passwordrule.md) | ad_client.ad_passwordrule_id → ad_passwordrule.ad_passwordrule_id | NO ACTION |
| [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) | ad_client.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | ad_broadcastmessage.notification_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | ad_broadcastmessage_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_CHART_TRL](../../../source/data-model/ad/ad_chart_trl.md) | ad_chart_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.ad_client_id → ad_client.ad_client_id | CASCADE |
| [AD_CLIENTSHARE](../../../source/data-model/ad/ad_clientshare.md) | ad_clientshare.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLOR_TRL](../../../source/data-model/ad/ad_color_trl.md) | ad_color_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_CTXHELPSUGGESTION](../../../source/data-model/ad/ad_ctxhelpsuggestion.md) | ad_ctxhelpsuggestion.ad_userclient_id → ad_client.ad_client_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_FIELDSUGGESTION](../../../source/data-model/ad/ad_fieldsuggestion.md) | ad_fieldsuggestion.ad_userclient_id → ad_client.ad_client_id | NO ACTION |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplate.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | ad_importtemplateaccess.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_inforelated.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | ad_labelcategory_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | ad_label_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_language.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_message.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_MODELGENERATORTEMPLATE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | ad_modelgeneratortemplate.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_org.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_PASSWORD_HISTORY](../../../source/data-model/ad/ad_password_history.md) | ad_password_history.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_POSTIT](../../../source/data-model/ad/ad_postit.md) | ad_postit.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_PRINTCOLOR_TRL](../../../source/data-model/ad/ad_printcolor_trl.md) | ad_printcolor_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_PRINTFORM](../../../source/data-model/ad/ad_printform.md) | ad_printform.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_PROCESS_ACCESS](../../../source/data-model/ad/ad_process_access.md) | ad_process_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_reference.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | ad_ref_list.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_REPLICATION](../../../source/data-model/ad/ad_replication.md) | ad_replication.remote_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_REPORTVIEW_COLUMN](../../../source/data-model/ad/ad_reportview_column.md) | ad_reportview_column.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_role.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | ad_sequence.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_SEQUENCE_AUDIT](../../../source/data-model/ad/ad_sequence_audit.md) | ad_sequence_audit.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_SEQUENCE_NO](../../../source/data-model/ad/ad_sequence_no.md) | ad_sequence_no.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statusline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TABLEVALRULE](../../../source/data-model/ad/ad_tablevalrule.md) | ad_tablevalrule.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TABLE_ACCESS](../../../source/data-model/ad/ad_table_access.md) | ad_table_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_task.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TASKINSTANCE](../../../source/data-model/ad/ad_taskinstance.md) | ad_taskinstance.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_TASK_ACCESS](../../../source/data-model/ad/ad_task_access.md) | ad_task_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | ad_userdef_theme.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) | ad_userdef_theme_detail.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_USERPREFERENCE](../../../source/data-model/ad/ad_userpreference.md) | ad_userpreference.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_USER_ROLES](../../../source/data-model/ad/ad_user_roles.md) | ad_user_roles.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_val_rule.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | ad_wf_nodenext.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_window.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WINDOW_ACCESS](../../../source/data-model/ad/ad_window_access.md) | ad_window_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_WORKFLOW_ACCESS](../../../source/data-model/ad/ad_workflow_access.md) | ad_workflow_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) | a_asset_group_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ACTIVITY_TRL](../../../source/data-model/c/c_activity_trl.md) | c_activity_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | c_addresstransaction.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addressvalidation.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | c_addressvalidationcfg.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_bpartner_location.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | c_calendar.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_CAMPAIGN_TRL](../../../source/data-model/c/c_campaign_trl.md) | c_campaign_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_CITY](../../../source/data-model/c/c_city.md) | c_city.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_CONVERSION_RATE](../../../source/data-model/c/c_conversion_rate.md) | c_conversion_rate.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | c_countrygroup.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_COUNTRYGROUPCOUNTRY](../../../source/data-model/c/c_countrygroupcountry.md) | c_countrygroupcountry.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_COUNTRYGROUP_TRL](../../../source/data-model/c/c_countrygroup_trl.md) | c_countrygroup_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_currency.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroup.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) | c_docbasegroupline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ELEMENT](../../../source/data-model/c/c_element.md) | c_element.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_elementvalue.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_location.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_NONBUSINESSDAY](../../../source/data-model/c/c_nonbusinessday.md) | c_nonbusinessday.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) | c_ordersource.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | c_period.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) | c_recurringgroup.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_REGION](../../../source/data-model/c/c_region.md) | c_region.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_REGION_TRL](../../../source/data-model/c/c_region_trl.md) | c_region_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) | c_revenuerecog_service.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) | c_salesregion_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_SALESSTAGE_TRL](../../../source/data-model/c/c_salesstage_trl.md) | c_salesstage_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_taxprovider.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | c_taxprovidercfg.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | c_uom.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_UOM_CONVERSION](../../../source/data-model/c/c_uom_conversion.md) | c_uom_conversion.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [C_YEAR](../../../source/data-model/c/c_year.md) | c_year.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) | gl_category_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_ATTRIBUTEINSTANCELINE](../../../source/data-model/m/m_attributeinstanceline.md) | m_attributeinstanceline.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_COST](../../../source/data-model/m/m_cost.md) | m_cost.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_locator.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) | m_locatortype.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_PRICELIST_TRL](../../../source/data-model/m/m_pricelist_trl.md) | m_pricelist_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_PRICELIST_VERSION_TRL](../../../source/data-model/m/m_pricelist_version_trl.md) | m_pricelist_version_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_PRODUCT_CATEGORY_TRL](../../../source/data-model/m/m_product_category_trl.md) | m_product_category_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | m_product_po.ad_client_id → ad_client.ad_client_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_SUBSTITUTE](../../../source/data-model/m/m_substitute.md) | m_substitute.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_warehouse.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) | pa_dashboardcontent_access.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [TESTUU](../../../source/data-model/other/testuu.md) | testuu.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [TESTUUDET](../../../source/data-model/other/testuudet.md) | testuudet.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [TESTUU_TRL](../../../source/data-model/testuu/testuu_trl.md) | testuu_trl.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store.ad_client_id → ad_client.ad_client_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_BROADCASTMESSAGE : ""
  AD_CLIENT ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_CLIENT ||--o{ AD_CHART_TRL : ""
  AD_CLIENT ||--o{ AD_CLIENTINFO : ""
  AD_CLIENT ||--o{ AD_CLIENTSHARE : ""
  AD_CLIENT ||--o{ AD_COLOR_TRL : ""
  AD_CLIENT ||--o{ AD_COLUMN : ""
  AD_CLIENT ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_CLIENT ||--o{ AD_FIELD : ""
  AD_CLIENT ||--o{ AD_FIELDSUGGESTION : ""
  AD_CLIENT ||--o{ AD_IMPORTTEMPLATE : ""
  AD_CLIENT ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_CLIENT ||--o{ AD_INFORELATED : ""
  AD_CLIENT ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_CLIENT ||--o{ AD_LABEL_TRL : ""
  AD_CLIENT ||--o{ AD_LANGUAGE : ""
  AD_CLIENT ||--o{ AD_MENU : ""
  AD_CLIENT ||--o{ AD_MESSAGE : ""
  AD_CLIENT ||--o{ AD_MODELGENERATORTEMPLATE : ""
  AD_CLIENT ||--o{ AD_ORG : ""
  AD_CLIENT ||--o{ AD_PASSWORD_HISTORY : ""
  AD_CLIENT ||--o{ AD_POSTIT : ""
  AD_CLIENT ||--o{ AD_PREFERENCE : ""
  AD_CLIENT ||--o{ AD_PRINTCOLOR_TRL : ""
  AD_CLIENT ||--o{ AD_PRINTFORM : ""
  AD_CLIENT ||--o{ AD_PROCESS_ACCESS : ""
  AD_CLIENT ||--o{ AD_REFERENCE : ""
  AD_CLIENT ||--o{ AD_REF_LIST : ""
  AD_LANGUAGE ||--o{ AD_CLIENT : ""
  AD_PASSWORDRULE ||--o{ AD_CLIENT : ""
```

91 more neighbour(s) not drawn.

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AUTHENTICATIONTYPE` | `AAS` | Application and SSO |
| `AUTHENTICATIONTYPE` | `APO` | Application Only |
| `AUTHENTICATIONTYPE` | `SSO` | SSO Only |
| `AUTOARCHIVE` | `1` | All (Reports, Documents) |
| `AUTOARCHIVE` | `2` | Documents |
| `AUTOARCHIVE` | `3` | External Documents |
| `AUTOARCHIVE` | `N` | None |
| `MMPOLICY` | `F` | FiFo |
| `MMPOLICY` | `L` | LiFo |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 5 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.plugin.utils` | read |
| component | `org.adempiere.replication` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| component | `org.idempiere.webservices` | read |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |
| routine | `ad_allclients_v` | read |
| routine | `ad_sessioninfo_v` | read |
| routine | [nextBusinessDay](../../../source/logic/nextbusinessday.md) | read |
| routine | [nextbusinessday](../../../source/logic/nextbusinessday.md) | read |
| routine | `rv_fact_adaxa` | read |

## Schema history

77 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-08-07T15:38 | iD11 | `modify_column` | AuthenticationType | IDEMPIERE-5346 |
| 2023-08-07T15:38 | iD11 | `modify_column` | AuthenticationType | IDEMPIERE-5346 |
| 2023-08-07T15:38 | iD11 | `modify_column` | AuthenticationType | IDEMPIERE-5346 |
| 2023-08-07T15:38 | iD11 | `modify_column` | AuthenticationType | IDEMPIERE-5346 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-28T15:10 | iD11 | `add_column` | AuthenticationType | IDEMPIERE-5346 |
| 2023-03-28T15:10 | iD11 | `add_column` | AuthenticationType | IDEMPIERE-5346 |
| 2022-09-22T19:20 | i9 | `add_column` | LoginPrefix | IDEMPIERE-5408 |
| 2022-09-22T19:20 | i9 | `create_index` |  | IDEMPIERE-5408 |
| 2022-09-22T19:20 | i9 | `add_column` | LoginPrefix | IDEMPIERE-5408 |
| 2022-09-22T19:20 | i9 | `create_index` |  | IDEMPIERE-5408 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_client.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
