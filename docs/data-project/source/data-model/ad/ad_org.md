---
title: "AD_ORG"
order: 92
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.979b4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ORG

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Org`, access level 7 - System - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_org_id` | Organization | numeric(10,0) | PK | yes |  | Organizational entity within tenant |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `ad_replicationstrategy_id` | Replication Strategy | numeric | → [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) |  |  | Data Replication Strategy |
| `ad_org_uu` | AD_Org_UU | character varying(36) |  |  |  | AD_Org_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_org.ad_org_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_org.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) | ad_org.ad_replicationstrategy_id → ad_replicationstrategy.ad_replicationstrategy_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | ad_broadcastmessage_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_CHART_TRL](../../../source/data-model/ad/ad_chart_trl.md) | ad_chart_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_CLIENTSHARE](../../../source/data-model/ad/ad_clientshare.md) | ad_clientshare.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_COLOR_TRL](../../../source/data-model/ad/ad_color_trl.md) | ad_color_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_column.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | ad_field.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplate.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | ad_importtemplateaccess.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_inforelated.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | ad_labelcategory_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | ad_label_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_language.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | ad_message.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_MODELGENERATORTEMPLATE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | ad_modelgeneratortemplate.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.ad_org_id → ad_org.ad_org_id | CASCADE |
| [AD_PASSWORD_HISTORY](../../../source/data-model/ad/ad_password_history.md) | ad_password_history.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_POSTIT](../../../source/data-model/ad/ad_postit.md) | ad_postit.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PRINTCOLOR_TRL](../../../source/data-model/ad/ad_printcolor_trl.md) | ad_printcolor_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PROCESS_ACCESS](../../../source/data-model/ad/ad_process_access.md) | ad_process_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_reference.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | ad_ref_list.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | ad_ref_table.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REPLICATION](../../../source/data-model/ad/ad_replication.md) | ad_replication.remote_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REPORTVIEW_COLUMN](../../../source/data-model/ad/ad_reportview_column.md) | ad_reportview_column.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_role.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_ROLE_ORGACCESS](../../../source/data-model/ad/ad_role_orgaccess.md) | ad_role_orgaccess.ad_org_id → ad_org.ad_org_id | CASCADE |
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | ad_sequence.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_SEQUENCE_AUDIT](../../../source/data-model/ad/ad_sequence_audit.md) | ad_sequence_audit.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_SEQUENCE_NO](../../../source/data-model/ad/ad_sequence_no.md) | ad_sequence_no.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statusline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_table.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TABLEVALRULE](../../../source/data-model/ad/ad_tablevalrule.md) | ad_tablevalrule.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TABLE_ACCESS](../../../source/data-model/ad/ad_table_access.md) | ad_table_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | ad_task.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TASKINSTANCE](../../../source/data-model/ad/ad_taskinstance.md) | ad_taskinstance.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_TASK_ACCESS](../../../source/data-model/ad/ad_task_access.md) | ad_task_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | ad_userdef_theme.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) | ad_userdef_theme_detail.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USERPREFERENCE](../../../source/data-model/ad/ad_userpreference.md) | ad_userpreference.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER_ORGACCESS](../../../source/data-model/ad/ad_user_orgaccess.md) | ad_user_orgaccess.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER_ROLES](../../../source/data-model/ad/ad_user_roles.md) | ad_user_roles.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | ad_val_rule.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | ad_wf_nodenext.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_responsible.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_window.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WINDOW_ACCESS](../../../source/data-model/ad/ad_window_access.md) | ad_window_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | ad_workflow.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_WORKFLOW_ACCESS](../../../source/data-model/ad/ad_workflow_access.md) | ad_workflow_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) | a_asset_group_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY_TRL](../../../source/data-model/c/c_activity_trl.md) | c_activity_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | c_addresstransaction.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addressvalidation.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | c_addressvalidationcfg.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_banktransfer.from_ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_bpartner_location.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | c_calendar.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CAMPAIGN_TRL](../../../source/data-model/c/c_campaign_trl.md) | c_campaign_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CASH](../../../source/data-model/c/c_cash.md) | c_cash.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | c_cashplan.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [C_CITY](../../../source/data-model/c/c_city.md) | c_city.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.org_id → ad_org.ad_org_id | NO ACTION |
| [C_CONVERSION_RATE](../../../source/data-model/c/c_conversion_rate.md) | c_conversion_rate.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | c_countrygroup.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COUNTRYGROUPCOUNTRY](../../../source/data-model/c/c_countrygroupcountry.md) | c_countrygroupcountry.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COUNTRYGROUP_TRL](../../../source/data-model/c/c_countrygroup_trl.md) | c_countrygroup_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_currency.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroup.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) | c_docbasegroupline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ELEMENT](../../../source/data-model/c/c_element.md) | c_element.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_elementvalue.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_INTERORG_ACCT](../../../source/data-model/c/c_interorg_acct.md) | c_interorg_acct.ad_org_id → ad_org.ad_org_id | CASCADE |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_location.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_NONBUSINESSDAY](../../../source/data-model/c/c_nonbusinessday.md) | c_nonbusinessday.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) | c_ordersource.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ORGASSIGNMENT](../../../source/data-model/c/c_orgassignment.md) | c_orgassignment.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | c_period.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) | c_recurringgroup.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_REGION](../../../source/data-model/c/c_region.md) | c_region.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_REGION_TRL](../../../source/data-model/c/c_region_trl.md) | c_region_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) | c_revenuerecog_service.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) | c_salesregion_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_SALESSTAGE_TRL](../../../source/data-model/c/c_salesstage_trl.md) | c_salesstage_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_taxprovider.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | c_taxprovidercfg.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | c_uom.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_UOM_CONVERSION](../../../source/data-model/c/c_uom_conversion.md) | c_uom_conversion.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_YEAR](../../../source/data-model/c/c_year.md) | c_year.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) | gl_category_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.ad_orgdoc_id → ad_org.ad_org_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.ad_org_id → ad_org.ad_org_id | SET NULL |
| `I_INVOICE` | i_invoice.ad_org_id → ad_org.ad_org_id | SET NULL |
| `I_MOVEMENT` | i_movement.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| `I_ORDER` | i_order.ad_org_id → ad_org.ad_org_id | SET NULL |
| [M_ATTRIBUTEINSTANCELINE](../../../source/data-model/m/m_attributeinstanceline.md) | m_attributeinstanceline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_COST](../../../source/data-model/m/m_cost.md) | m_cost.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_locator.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) | m_locatortype.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_PRICELIST_TRL](../../../source/data-model/m/m_pricelist_trl.md) | m_pricelist_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_PRICELIST_VERSION_TRL](../../../source/data-model/m/m_pricelist_version_trl.md) | m_pricelist_version_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_PRODUCT_CATEGORY_TRL](../../../source/data-model/m/m_product_category_trl.md) | m_product_category_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | m_product_po.ad_org_id → ad_org.ad_org_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_SUBSTITUTE](../../../source/data-model/m/m_substitute.md) | m_substitute.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_warehouse.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) | pa_dashboardcontent_access.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | pa_goalrestriction.org_id → ad_org.ad_org_id | NO ACTION |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | pa_report.ad_org_id → ad_org.ad_org_id | CASCADE |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.org_id → ad_org.ad_org_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.org_id → ad_org.ad_org_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [TESTUU](../../../source/data-model/other/testuu.md) | testuu.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [TESTUUDET](../../../source/data-model/other/testuudet.md) | testuudet.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [TESTUU_TRL](../../../source/data-model/testuu/testuu_trl.md) | testuu_trl.ad_org_id → ad_org.ad_org_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_ORG : ""
  AD_ORG ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_ORG ||--o{ AD_CHART_TRL : ""
  AD_ORG ||--o{ AD_CLIENTSHARE : ""
  AD_ORG ||--o{ AD_COLOR_TRL : ""
  AD_ORG ||--o{ AD_COLUMN : ""
  AD_ORG ||--o{ AD_FIELD : ""
  AD_ORG ||--o{ AD_IMPORTTEMPLATE : ""
  AD_ORG ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_ORG ||--o{ AD_INFORELATED : ""
  AD_ORG ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_ORG ||--o{ AD_LABEL_TRL : ""
  AD_ORG ||--o{ AD_LANGUAGE : ""
  AD_ORG ||--o{ AD_MENU : ""
  AD_ORG ||--o{ AD_MESSAGE : ""
  AD_ORG ||--o{ AD_MODELGENERATORTEMPLATE : ""
  AD_ORG ||--o{ AD_ORGINFO : ""
  AD_ORG ||--o{ AD_PASSWORD_HISTORY : ""
  AD_ORG ||--o{ AD_POSTIT : ""
  AD_ORG ||--o{ AD_PREFERENCE : ""
  AD_ORG ||--o{ AD_PRINTCOLOR_TRL : ""
  AD_ORG ||--o{ AD_PROCESS_ACCESS : ""
  AD_ORG ||--o{ AD_REFERENCE : ""
  AD_ORG ||--o{ AD_REF_LIST : ""
  AD_ORG ||--o{ AD_REF_TABLE : ""
  AD_ORG ||--o{ AD_REPLICATION : ""
  AD_ORG ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_ORG ||--o{ AD_ROLE : ""
  AD_REPLICATIONSTRATEGY ||--o{ AD_ORG : ""
```

124 more neighbour(s) not drawn.

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 13 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.replication` |
| component | `org.adempiere.ui.zk` |
| component | `org.idempiere.webservices` |
| routine | [IsMemberOfAcctSchema](../../../source/logic/ismemberofacctschema.md) |
| routine | `ad_org_v` |
| routine | `ad_sessioninfo_v` |
| routine | [ismemberofacctschema](../../../source/logic/ismemberofacctschema.md) |
| routine | `m_inout_candidate_v` |
| routine | `m_product_substituterelated_v` |
| routine | `rv_fact_acct` |
| routine | `rv_fact_adaxa` |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_org.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
