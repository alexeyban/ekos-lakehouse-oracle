---
title: "ADEMPIERE.AD_ORG"
order: 183
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ee267f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ORG

<!-- ekos:manual id="source-adempiere.ad_org" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_REPLICATIONSTRATEGY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_ID](../../source/tables/adempiere.ad_replicationstrategy.md) |  |  |  |
| 13 | `AD_ORG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADORG |
| → references | [ADEMPIERE.AD_REPLICATIONSTRATEGY](../../source/tables/adempiere.ad_replicationstrategy.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | AD_ORG__AD_REPLI_AD_REPLICA |
| ← referenced by | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL](../../source/tables/adempiere.ad_broadcastmessage_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADBROADCASTMESSAGETRL |
| ← referenced by | [ADEMPIERE.AD_CHART_TRL](../../source/tables/adempiere.ad_chart_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADCHARTTRL |
| ← referenced by | [ADEMPIERE.AD_CLIENTSHARE](../../source/tables/adempiere.ad_clientshare.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADCLIENTSHARE |
| ← referenced by | [ADEMPIERE.AD_COLOR_TRL](../../source/tables/adempiere.ad_color_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_ORG_ID → AD_ORG_ID | COLUMNORG |
| ← referenced by | [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md) | AD_ORG_ID → AD_ORG_ID | FIELDORG |
| ← referenced by | [ADEMPIERE.AD_IMPORTTEMPLATE](../../source/tables/adempiere.ad_importtemplate.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADIMPORTTEMPLATE |
| ← referenced by | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS](../../source/tables/adempiere.ad_importtemplateaccess.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADIMPORTTEMPLATEACCESS |
| ← referenced by | [ADEMPIERE.AD_INFORELATED](../../source/tables/adempiere.ad_inforelated.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADINFORELATED |
| ← referenced by | [ADEMPIERE.AD_LABELCATEGORY_TRL](../../source/tables/adempiere.ad_labelcategory_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADLABELCATEGORYTRL |
| ← referenced by | [ADEMPIERE.AD_LABEL_TRL](../../source/tables/adempiere.ad_label_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADLABELTRL |
| ← referenced by | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_ORG_ID → AD_ORG_ID | LANGUAGEORG |
| ← referenced by | [ADEMPIERE.AD_MENU](../../source/tables/adempiere.ad_menu.md) | AD_ORG_ID → AD_ORG_ID | AD_MENU_ORG |
| ← referenced by | [ADEMPIERE.AD_MESSAGE](../../source/tables/adempiere.ad_message.md) | AD_ORG_ID → AD_ORG_ID | MESSAGEORG |
| ← referenced by | [ADEMPIERE.AD_MODELGENERATORTEMPLATE](../../source/tables/adempiere.ad_modelgeneratortemplate.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADMODELGENERATORTEMPLATE |
| ← referenced by | [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) | PARENT_ORG_ID → AD_ORG_ID | ADORGPARENT_ADORGINFO |
| ← referenced by | [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADORGINFO |
| ← referenced by | [ADEMPIERE.AD_PASSWORD_HISTORY](../../source/tables/adempiere.ad_password_history.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADPASSWORDHISTORY |
| ← referenced by | [ADEMPIERE.AD_POSTIT](../../source/tables/adempiere.ad_postit.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADPOSTIT |
| ← referenced by | [ADEMPIERE.AD_PREFERENCE](../../source/tables/adempiere.ad_preference.md) | AD_ORG_ID → AD_ORG_ID | AD_PREFERENCE_ORG |
| ← referenced by | [ADEMPIERE.AD_PRINTCOLOR_TRL](../../source/tables/adempiere.ad_printcolor_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADPRINTCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_PROCESS_ACCESS](../../source/tables/adempiere.ad_process_access.md) | AD_ORG_ID → AD_ORG_ID | AD_PROCESSTACCESS_ORG |
| ← referenced by | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_ORG_ID → AD_ORG_ID | REFERENCEORG |
| ← referenced by | [ADEMPIERE.AD_REF_LIST](../../source/tables/adempiere.ad_ref_list.md) | AD_ORG_ID → AD_ORG_ID | AD_REFLIST_ORG |
| ← referenced by | [ADEMPIERE.AD_REF_TABLE](../../source/tables/adempiere.ad_ref_table.md) | AD_ORG_ID → AD_ORG_ID | REF_TABLEORG |
| ← referenced by | [ADEMPIERE.AD_REPLICATION](../../source/tables/adempiere.ad_replication.md) | REMOTE_ORG_ID → AD_ORG_ID | REMOTEORG_ADREPLICATION |
| ← referenced by | [ADEMPIERE.AD_REPORTVIEW_COLUMN](../../source/tables/adempiere.ad_reportview_column.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADREPORTVIEWCOLUMN |
| ← referenced by | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ORG_ID → AD_ORG_ID | AD_ROLEORG |
| ← referenced by | [ADEMPIERE.AD_ROLE_ORGACCESS](../../source/tables/adempiere.ad_role_orgaccess.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADROLEORGACCESS |
| ← referenced by | [ADEMPIERE.AD_SEQUENCE](../../source/tables/adempiere.ad_sequence.md) | AD_ORG_ID → AD_ORG_ID | SEQUENCEORG |
| ← referenced by | [ADEMPIERE.AD_SEQUENCE_AUDIT](../../source/tables/adempiere.ad_sequence_audit.md) | AD_ORG_ID → AD_ORG_ID | SEQUENCE_AUDITORG |
| ← referenced by | [ADEMPIERE.AD_SEQUENCE_NO](../../source/tables/adempiere.ad_sequence_no.md) | AD_ORG_ID → AD_ORG_ID | SEQUENCE_NOORG |
| ← referenced by | [ADEMPIERE.AD_STATUSLINE](../../source/tables/adempiere.ad_statusline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADSTATUSLINE |
| ← referenced by | [ADEMPIERE.AD_STATUSLINEUSEDIN](../../source/tables/adempiere.ad_statuslineusedin.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADSTATUSLINEUSEDIN |
| ← referenced by | [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md) | AD_ORG_ID → AD_ORG_ID | TABORG |
| ← referenced by | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_ORG_ID → AD_ORG_ID | TABLEORG |
| ← referenced by | [ADEMPIERE.AD_TABLEVALRULE](../../source/tables/adempiere.ad_tablevalrule.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADTABLEVALRULE |
| ← referenced by | [ADEMPIERE.AD_TABLE_ACCESS](../../source/tables/adempiere.ad_table_access.md) | AD_ORG_ID → AD_ORG_ID | AD_DATAACCESSORG |
| ← referenced by | [ADEMPIERE.AD_TASK](../../source/tables/adempiere.ad_task.md) | AD_ORG_ID → AD_ORG_ID | TASKORG |
| ← referenced by | [ADEMPIERE.AD_TASKINSTANCE](../../source/tables/adempiere.ad_taskinstance.md) | AD_ORG_ID → AD_ORG_ID | TASKINSTANCEORG |
| ← referenced by | [ADEMPIERE.AD_TASK_ACCESS](../../source/tables/adempiere.ad_task_access.md) | AD_ORG_ID → AD_ORG_ID | AD_TASKACCESS_ORG |
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_ADUSER |
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_ORG_ID → AD_ORG_ID | AD_USER_ORG |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME](../../source/tables/adempiere.ad_userdef_theme.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERDEFTHEME |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../../source/tables/adempiere.ad_userdef_theme_detail.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERDEFTHEMEDETAIL |
| ← referenced by | [ADEMPIERE.AD_USERPREFERENCE](../../source/tables/adempiere.ad_userpreference.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERPREFERENCE |
| ← referenced by | [ADEMPIERE.AD_USER_ORGACCESS](../../source/tables/adempiere.ad_user_orgaccess.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADUSERORGACCESS |
| ← referenced by | [ADEMPIERE.AD_USER_ROLES](../../source/tables/adempiere.ad_user_roles.md) | AD_ORG_ID → AD_ORG_ID | AD_USERROLESORG |
| ← referenced by | [ADEMPIERE.AD_VAL_RULE](../../source/tables/adempiere.ad_val_rule.md) | AD_ORG_ID → AD_ORG_ID | VAL_RULEORG |
| ← referenced by | [ADEMPIERE.AD_VERIFYMIGRATION](../../source/tables/adempiere.ad_verifymigration.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADVERIFYMIGRATION |
| ← referenced by | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | AD_ORG_ID → AD_ORG_ID | WF_NODEORG |
| ← referenced by | [ADEMPIERE.AD_WF_NODENEXT](../../source/tables/adempiere.ad_wf_nodenext.md) | AD_ORG_ID → AD_ORG_ID | WF_NODENEXTORG |
| ← referenced by | [ADEMPIERE.AD_WF_PROCESS](../../source/tables/adempiere.ad_wf_process.md) | AD_ORG_ID → AD_ORG_ID | WF_INSTANCEORG |
| ← referenced by | [ADEMPIERE.AD_WF_RESPONSIBLE](../../source/tables/adempiere.ad_wf_responsible.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADWFRESPONSIBLE |
| ← referenced by | [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md) | AD_ORG_ID → AD_ORG_ID | WINDOWORG |
| ← referenced by | [ADEMPIERE.AD_WINDOW_ACCESS](../../source/tables/adempiere.ad_window_access.md) | AD_ORG_ID → AD_ORG_ID | AD_FUNCTACCESSORG |
| ← referenced by | [ADEMPIERE.AD_WORKFLOW](../../source/tables/adempiere.ad_workflow.md) | AD_ORG_ID → AD_ORG_ID | WORKFLOWORG |
| ← referenced by | [ADEMPIERE.AD_WORKFLOW_ACCESS](../../source/tables/adempiere.ad_workflow_access.md) | AD_ORG_ID → AD_ORG_ID | AD_WORKFLOWACCESS_ORG |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_TRL](../../source/tables/adempiere.a_asset_group_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_AASSETGROUPTRL |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | AD_ORGONLY_ID → AD_ORG_ID | ADORGONLY_CACCTSCHEMA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | AD_ORG_ID → AD_ORG_ID | AD_ORG_C_ACCTSCHEMA |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md) | AD_ORG_ID → AD_ORG_ID | ADORGID_C_ASCHEMAELEMENT |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md) | ORG_ID → AD_ORG_ID | ADORG_CASCHEMAELEMENT |
| ← referenced by | [ADEMPIERE.C_ACTIVITY_TRL](../../source/tables/adempiere.c_activity_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CACTIVITYTRL |
| ← referenced by | [ADEMPIERE.C_ADDRESSTRANSACTION](../../source/tables/adempiere.c_addresstransaction.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CADDRESSTRANSACTION |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATION](../../source/tables/adempiere.c_addressvalidation.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CADDRESSVALIDATION |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../../source/tables/adempiere.c_addressvalidationcfg.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CADDRESSVALIDATIONCFG |
| ← referenced by | [ADEMPIERE.C_BANKTRANSFER](../../source/tables/adempiere.c_banktransfer.md) | FROM_AD_ORG_ID → AD_ORG_ID | FROMADORG_CBANKTRANSFER |
| ← referenced by | [ADEMPIERE.C_BANKTRANSFER](../../source/tables/adempiere.c_banktransfer.md) | TO_AD_ORG_ID → AD_ORG_ID | TOADORG_CBANKTRANSFER |
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CBPARTNER |
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | AD_ORGBP_ID → AD_ORG_ID | ADORG_CBPARTNERORG |
| ← referenced by | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | AD_ORG_ID → AD_ORG_ID | C_BUSPARTNER_LOCATIONORG |
| ← referenced by | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | AD_ORG_ID → AD_ORG_ID | C_CALENDARORG |
| ← referenced by | [ADEMPIERE.C_CAMPAIGN_TRL](../../source/tables/adempiere.c_campaign_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCAMPAIGNTRL |
| ← referenced by | [ADEMPIERE.C_CASH](../../source/tables/adempiere.c_cash.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CCASH |
| ← referenced by | [ADEMPIERE.C_CASH](../../source/tables/adempiere.c_cash.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCASH |
| ← referenced by | [ADEMPIERE.C_CASHPLAN](../../source/tables/adempiere.c_cashplan.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CCASHPLAN |
| ← referenced by | [ADEMPIERE.C_CASHPLANLINE](../../source/tables/adempiere.c_cashplanline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CCASHPLANLINE |
| ← referenced by | [ADEMPIERE.C_CITY](../../source/tables/adempiere.c_city.md) | AD_ORG_ID → AD_ORG_ID | C_CITYORG |
| ← referenced by | [ADEMPIERE.C_COMMISSIONLINE](../../source/tables/adempiere.c_commissionline.md) | ORG_ID → AD_ORG_ID | ADORGTRX_CCOMMISSIONLINE |
| ← referenced by | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | AD_ORG_ID → AD_ORG_ID | C_COUNTRYORG |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP](../../source/tables/adempiere.c_countrygroup.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCOUNTRYGROUP |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../../source/tables/adempiere.c_countrygroupcountry.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCOUNTRYGROUPCOUNTRY |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP_TRL](../../source/tables/adempiere.c_countrygroup_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCOUNTRYGROUPTRL |
| ← referenced by | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | AD_ORG_ID → AD_ORG_ID | C_CURRENCYORG |
| ← referenced by | [ADEMPIERE.C_DOCBASEGROUP](../../source/tables/adempiere.c_docbasegroup.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CPERIODDOCGROUP |
| ← referenced by | [ADEMPIERE.C_DOCBASEGROUPLINE](../../source/tables/adempiere.c_docbasegroupline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CPERIODDOCGROUPLINE |
| ← referenced by | [ADEMPIERE.C_ELEMENT](../../source/tables/adempiere.c_element.md) | AD_ORG_ID → AD_ORG_ID | C_ELEMENTORG |
| ← referenced by | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CELEMENTVALUE |
| ← referenced by | [ADEMPIERE.C_INTERORG_ACCT](../../source/tables/adempiere.c_interorg_acct.md) | AD_ORGTO_ID → AD_ORG_ID | ADORGTO_CINTERORGACCT |
| ← referenced by | [ADEMPIERE.C_INTERORG_ACCT](../../source/tables/adempiere.c_interorg_acct.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CINTERORGACCT |
| ← referenced by | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CINVOICE |
| ← referenced by | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CINVOICE |
| ← referenced by | [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CINVOICEBATCHLINE |
| ← referenced by | [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CINVOICEBATCHLINE |
| ← referenced by | [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CINVOICELINE |
| ← referenced by | [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CINVOICELINE |
| ← referenced by | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CLOCATION |
| ← referenced by | [ADEMPIERE.C_NONBUSINESSDAY](../../source/tables/adempiere.c_nonbusinessday.md) | AD_ORG_ID → AD_ORG_ID | C_NONBUSINESDAYSORG |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CORDERLINE |
| ← referenced by | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CORDERLINE |
| ← referenced by | [ADEMPIERE.C_ORDERSOURCE](../../source/tables/adempiere.c_ordersource.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CORDERSOURCE |
| ← referenced by | [ADEMPIERE.C_ORGASSIGNMENT](../../source/tables/adempiere.c_orgassignment.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CORGASSIGNMENT |
| ← referenced by | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CPAYMENT |
| ← referenced by | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CPAYMENT |
| ← referenced by | [ADEMPIERE.C_PAYMENTTRANSACTION](../../source/tables/adempiere.c_paymenttransaction.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CPAYMENTTRANSACTION |
| ← referenced by | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | AD_ORG_ID → AD_ORG_ID | C_PERIODORG |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_CPROJECT |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CPROJECT |
| ← referenced by | [ADEMPIERE.C_RECURRINGGROUP](../../source/tables/adempiere.c_recurringgroup.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CRECURRINGGROUP |
| ← referenced by | [ADEMPIERE.C_REGION](../../source/tables/adempiere.c_region.md) | AD_ORG_ID → AD_ORG_ID | C_REGIONORG |
| ← referenced by | [ADEMPIERE.C_REGION_TRL](../../source/tables/adempiere.c_region_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CREGIONTRL |
| ← referenced by | [ADEMPIERE.C_REVENUERECOG_SERVICE](../../source/tables/adempiere.c_revenuerecog_service.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CREVENUERECOGSERVICE |
| ← referenced by | [ADEMPIERE.C_SALESREGION_TRL](../../source/tables/adempiere.c_salesregion_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CSALESREGIONTRL |
| ← referenced by | [ADEMPIERE.C_SALESSTAGE_TRL](../../source/tables/adempiere.c_salesstage_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CSALESSTAGETRL |
| ← referenced by | [ADEMPIERE.C_TAXPROVIDER](../../source/tables/adempiere.c_taxprovider.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_TAXPROVIDERCFG](../../source/tables/adempiere.c_taxprovidercfg.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md) | AD_ORG_ID → AD_ORG_ID | C_UOMORG |
| ← referenced by | [ADEMPIERE.C_UOM_CONVERSION](../../source/tables/adempiere.c_uom_conversion.md) | AD_ORG_ID → AD_ORG_ID | C_UOM_CONVERSIONORG |
| ← referenced by | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_VC |
| ← referenced by | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | AD_ORG_ID → AD_ORG_ID | ADORG_VC |
| ← referenced by | [ADEMPIERE.C_YEAR](../../source/tables/adempiere.c_year.md) | AD_ORG_ID → AD_ORG_ID | C_YEARORG |
| ← referenced by | [ADEMPIERE.DD_ORDER](../../source/tables/adempiere.dd_order.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_DDORDER |
| ← referenced by | [ADEMPIERE.DD_ORDERLINE](../../source/tables/adempiere.dd_orderline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_DDORDERLINE |
| ← referenced by | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | AD_ORGTRX_ID → AD_ORG_ID | AD_ORGTRX_FACT_ACCT |
| ← referenced by | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | AD_ORG_ID → AD_ORG_ID | AD_ORG_FACT_ACCT |
| ← referenced by | [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_FACTACCTSUMMARY |
| ← referenced by | [ADEMPIERE.GL_CATEGORY_TRL](../../source/tables/adempiere.gl_category_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_GLCATEGORYTRL |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTION](../../source/tables/adempiere.gl_distribution.md) | ORG_ID → AD_ORG_ID | ADORGORG_GLDIST |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTION](../../source/tables/adempiere.gl_distribution.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_GLDIST |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTION](../../source/tables/adempiere.gl_distribution.md) | AD_ORG_ID → AD_ORG_ID | ADORG_GLDIST |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/tables/adempiere.gl_distributionline.md) | ORG_ID → AD_ORG_ID | ADORGORG_GLDISTLINE |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/tables/adempiere.gl_distributionline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_GLDISTLINE |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/tables/adempiere.gl_distributionline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_GLDISTLINE |
| ← referenced by | [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_GLJOURNALLINE |
| ← referenced by | [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_GLJOURNALLINE |
| ← referenced by | [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_HRMOVEMENT |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/tables/adempiere.m_attributeinstanceline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MATTRIBUTEINSTANCELINE |
| ← referenced by | [ADEMPIERE.M_COST](../../source/tables/adempiere.m_cost.md) | AD_ORG_ID → AD_ORG_ID | ADORG_M_COST |
| ← referenced by | [ADEMPIERE.M_COSTDETAIL](../../source/tables/adempiere.m_costdetail.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MCOSTDETAIL |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_MINOUTLINE |
| ← referenced by | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MINOUTLINE |
| ← referenced by | [ADEMPIERE.M_INVENTORY](../../source/tables/adempiere.m_inventory.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_MINVENTORY |
| ← referenced by | [ADEMPIERE.M_INVENTORY](../../source/tables/adempiere.m_inventory.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MINVENTORY |
| ← referenced by | [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) | AD_ORG_ID → AD_ORG_ID | M_WH_LOCATOR_ORG |
| ← referenced by | [ADEMPIERE.M_LOCATORTYPE](../../source/tables/adempiere.m_locatortype.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MLOCATORTYPE |
| ← referenced by | [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_MMOVEMENT |
| ← referenced by | [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MMOVEMENT |
| ← referenced by | [ADEMPIERE.M_PRICELIST_TRL](../../source/tables/adempiere.m_pricelist_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MPRICELISTTRL |
| ← referenced by | [ADEMPIERE.M_PRICELIST_VERSION_TRL](../../source/tables/adempiere.m_pricelist_version_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MPRICELISTVERSIONTRL |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | AD_ORG_ID → AD_ORG_ID | AD_ORG_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCTION](../../source/tables/adempiere.m_production.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_MPRODUCTION |
| ← referenced by | [ADEMPIERE.M_PRODUCTION](../../source/tables/adempiere.m_production.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MPRODUCTION |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_TRL](../../source/tables/adempiere.m_product_category_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MPRODUCTCATEGORYTRL |
| ← referenced by | [ADEMPIERE.M_PRODUCT_PO](../../source/tables/adempiere.m_product_po.md) | AD_ORG_ID → AD_ORG_ID | M_PRODUCTPO_ORG |
| ← referenced by | [ADEMPIERE.M_SUBSTITUTE](../../source/tables/adempiere.m_substitute.md) | AD_ORG_ID → AD_ORG_ID | M_SUBSTITUTE_ORG |
| ← referenced by | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | AD_ORG_ID → AD_ORG_ID | M_WAREHOUSE_ORG |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../source/tables/adempiere.pa_dashboardcontent_access.md) | AD_ORG_ID → AD_ORG_ID | ADORG_PADASHBOARDCONTENTACCESS |
| ← referenced by | [ADEMPIERE.PA_GOALRESTRICTION](../../source/tables/adempiere.pa_goalrestriction.md) | ORG_ID → AD_ORG_ID | ADORG2_PAGOALRESTRICTION |
| ← referenced by | [ADEMPIERE.PA_GOALRESTRICTION](../../source/tables/adempiere.pa_goalrestriction.md) | AD_ORG_ID → AD_ORG_ID | ADORG_PAGOALRESTRICTION |
| ← referenced by | [ADEMPIERE.PA_REPORT](../../source/tables/adempiere.pa_report.md) | AD_ORG_ID → AD_ORG_ID | ADORG_PAREPORT |
| ← referenced by | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_PAREPORTCOLUMN |
| ← referenced by | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | ORG_ID → AD_ORG_ID | ADORG_PAREPORTCOLUMN |
| ← referenced by | [ADEMPIERE.PA_REPORTSOURCE](../../source/tables/adempiere.pa_reportsource.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_PAREPORTSOURCE |
| ← referenced by | [ADEMPIERE.PA_REPORTSOURCE](../../source/tables/adempiere.pa_reportsource.md) | ORG_ID → AD_ORG_ID | ADORG_PAREPORTSOURCE |
| ← referenced by | [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_PPCOSTCOLLECTOR |
| ← referenced by | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_PPORDER |
| ← referenced by | [ADEMPIERE.TESTUU](../../source/tables/adempiere.testuu.md) | AD_ORG_ID → AD_ORG_ID | ADORG_TESTUU |
| ← referenced by | [ADEMPIERE.TESTUUDET](../../source/tables/adempiere.testuudet.md) | AD_ORG_ID → AD_ORG_ID | ADORG_TESTUUDET |
| ← referenced by | [ADEMPIERE.TESTUU_TRL](../../source/tables/adempiere.testuu_trl.md) | AD_ORG_ID → AD_ORG_ID | ADORG_TESTUUTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISSUMMARY
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    VARCHAR2 AD_ORG_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_REPLICATIONSTRATEGY {
    NUMBER AD_REPLICATIONSTRATEGY_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER EXP_PROCESSOR_ID FK
  }
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL {
    NUMBER AD_BROADCASTMESSAGE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_CHART_TRL {
    NUMBER AD_CHART_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_CLIENTSHARE {
    NUMBER AD_CLIENTSHARE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_COLOR_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_COLOR_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_FIELD {
    NUMBER AD_FIELD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_CHART_ID FK
  }
  ADEMPIERE_AD_IMPORTTEMPLATE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_IMPORTTEMPLATE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_IMPORTTEMPLATEACCESS_ID PK
    NUMBER AD_IMPORTTEMPLATE_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_INFORELATED {
    NUMBER AD_INFORELATED_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER RELATEDINFO_ID FK
    NUMBER RELATEDCOLUMN_ID FK
    NUMBER PARENTRELATEDCOLUMN_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_LABELCATEGORY_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_LABELCATEGORY_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_LABEL_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_LABEL_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_MENU {
    NUMBER AD_MENU_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_WORKBENCH_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_MESSAGE {
    NUMBER AD_MESSAGE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_MODELGENERATORTEMPLATE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_MODELGENERATORTEMPLATE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_ORGINFO {
    NUMBER AD_ORG_ID PK,FK
    NUMBER C_LOCATION_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER PARENT_ORG_ID FK
    NUMBER AD_ORGTYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER TRANSFERBANK_ID FK
    NUMBER TRANSFERCASHBOOK_ID FK
    NUMBER DROPSHIP_WAREHOUSE_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER LOGO_ID FK
  }
  ADEMPIERE_AD_PASSWORD_HISTORY {
    NUMBER AD_PASSWORD_HISTORY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_POSTIT {
    NUMBER AD_POSTIT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_PREFERENCE {
    NUMBER AD_PREFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER AD_FORM_ID FK
  }
  ADEMPIERE_AD_PRINTCOLOR_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTCOLOR_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_PROCESS_ACCESS {
    NUMBER AD_PROCESS_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_AD_REF_LIST {
    NUMBER AD_REF_LIST_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_REF_TABLE {
    NUMBER AD_REFERENCE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_KEY FK
    NUMBER AD_DISPLAY FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_REPLICATION {
    NUMBER AD_REPLICATION_ID PK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER REMOTE_CLIENT_ID FK
    NUMBER REMOTE_ORG_ID FK
  }
  ADEMPIERE_AD_REPORTVIEW_COLUMN {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_COLUMN_ID PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_REPORTVIEW_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
  }
  ADEMPIERE_AD_ROLE_ORGACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
  }
  ADEMPIERE_AD_SEQUENCE {
    NUMBER AD_SEQUENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_SEQUENCE_AUDIT {
    NUMBER AD_SEQUENCE_ID PK,FK
    VARCHAR2 DOCUMENTNO PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_SEQUENCE_NO {
    NUMBER AD_SEQUENCE_ID PK,FK
    VARCHAR2 CALENDARYEARMONTH PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID PK,FK
  }
  ADEMPIERE_AD_STATUSLINE {
    NUMBER AD_STATUSLINE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER UPDATEDBY FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_STYLE_ID FK
  }
  ADEMPIERE_AD_STATUSLINEUSEDIN {
    NUMBER AD_STATUSLINEUSEDIN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_STATUSLINE_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_TAB {
    NUMBER AD_TAB_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMNSORTORDER_ID FK
    NUMBER AD_COLUMNSORTYESNO_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER PARENT_COLUMN_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_TABLEVALRULE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_TABLE_ACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_TABLE_ID PK,FK
    CHAR ACCESSTYPERULE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_TASK {
    NUMBER AD_TASK_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_TASKINSTANCE {
    NUMBER AD_TASKINSTANCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TASK_ID FK
  }
  ADEMPIERE_AD_TASK_ACCESS {
    NUMBER AD_TASK_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_USERDEF_THEME {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_USERDEF_THEME_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_USERDEF_THEME_DETAIL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USERDEF_THEME_DETAIL_ID PK
    NUMBER AD_USERDEF_THEME_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_USERPREFERENCE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_USERPREFERENCE_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_USER_ORGACCESS {
    NUMBER AD_USER_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
  }
  ADEMPIERE_AD_USER_ROLES {
    NUMBER AD_USER_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_VAL_RULE {
    NUMBER AD_VAL_RULE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_VERIFYMIGRATION {
    NUMBER AD_VERIFYMIGRATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_PINSTANCE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_AD_WF_NODE {
    NUMBER AD_WF_NODE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_AD_WF_NODENEXT {
    NUMBER AD_WF_NODENEXT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_NEXT_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_WF_PROCESS {
    NUMBER AD_WF_PROCESS_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_WF_RESPONSIBLE {
    NUMBER AD_WF_RESPONSIBLE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_WINDOW {
    NUMBER AD_WINDOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLOR_ID FK
  }
  ADEMPIERE_AD_WINDOW_ACCESS {
    NUMBER AD_WINDOW_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_AD_WORKFLOW {
    NUMBER AD_WORKFLOW_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WF_NODE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WORKFLOWPROCESSOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_WORKFLOW_ACCESS {
    NUMBER AD_WORKFLOW_ID PK,FK
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_A_ASSET_GROUP_TRL {
    NUMBER A_ASSET_GROUP_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT {
    NUMBER C_ACCTSCHEMA_ELEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER AD_CLIENT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_C_ACTIVITY_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACTIVITY_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ADDRESSTRANSACTION {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ADDRESSTRANSACTION_ID PK
    NUMBER C_ADDRESSVALIDATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ADDRESSVALIDATION {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ADDRESSVALIDATION_ID PK
    NUMBER C_ADDRESSVALIDATIONCFG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ADDRESSVALIDATIONCFG {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ADDRESSVALIDATIONCFG_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_BANKTRANSFER {
    NUMBER C_BANKTRANSFER_ID PK
    NUMBER FROM_C_BANKACCOUNT_ID FK
    NUMBER FROM_AD_ORG_ID FK
    NUMBER FROM_C_CHARGE_ID FK
    NUMBER FROM_C_CURRENCY_ID FK
    NUMBER TO_C_BANKACCOUNT_ID FK
    NUMBER TO_AD_ORG_ID FK
    NUMBER TO_C_CHARGE_ID FK
    NUMBER TO_C_CURRENCY_ID FK
    NUMBER TO_C_BPARTNER_ID FK
    NUMBER FROM_C_BPARTNER_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_C_BPARTNER_LOCATION {
    NUMBER C_BPARTNER_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
  }
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_CAMPAIGN_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CAMPAIGN_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_CASH {
    NUMBER C_CASH_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_CASHPLAN {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHPLAN_ID PK
    NUMBER C_PROJECT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_CASHPLANLINE {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHPLAN_ID FK
    NUMBER C_CASHPLANLINE_ID PK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_CITY {
    NUMBER C_CITY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
  }
  ADEMPIERE_C_COMMISSIONLINE {
    NUMBER C_COMMISSIONLINE_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER ORG_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_SALESREGION_ID FK
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_COUNTRYGROUP {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUP_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUPCOUNTRY_ID PK
    NUMBER C_COUNTRYGROUP_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_COUNTRYGROUP_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUP_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_DOCBASEGROUP {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCBASEGROUP_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_DOCBASEGROUPLINE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCBASEGROUPLINE_ID PK
    NUMBER C_DOCBASEGROUP_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ELEMENT {
    NUMBER C_ELEMENT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TREE_ID FK
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_INTERORG_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER AD_ORGTO_ID PK,FK
    NUMBER INTERCOMPANYDUETO_ACCT FK
    NUMBER INTERCOMPANYDUEFROM_ACCT FK
  }
  ADEMPIERE_C_INVOICE {
    NUMBER C_INVOICE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER REF_INVOICE_ID FK
    NUMBER M_RMA_ID FK
    NUMBER C_DUNNINGLEVEL_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER RELATEDINVOICE_ID FK
  }
  ADEMPIERE_C_INVOICEBATCHLINE {
    NUMBER C_INVOICEBATCHLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICEBATCH_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_INVOICELINE_ID FK
  }
  ADEMPIERE_C_INVOICELINE {
    NUMBER C_INVOICELINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INVOICELINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_1099BOX_ID FK
  }
  ADEMPIERE_C_LOCATION {
    NUMBER C_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER C_CITY_ID FK
    NUMBER C_ADDRESSVALIDATION_ID FK
  }
  ADEMPIERE_C_NONBUSINESSDAY {
    NUMBER C_NONBUSINESSDAY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_COUNTRY_ID FK
  }
  ADEMPIERE_C_ORDER {
    NUMBER C_ORDER_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER BILL_BPARTNER_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER BILL_USER_ID FK
    NUMBER PAY_BPARTNER_ID FK
    NUMBER PAY_LOCATION_ID FK
    NUMBER REF_ORDER_ID FK
    NUMBER C_POS_ID FK
    NUMBER LINK_ORDER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER DROPSHIP_BPARTNER_ID FK
    NUMBER DROPSHIP_LOCATION_ID FK
    NUMBER DROPSHIP_USER_ID FK
    NUMBER C_ORDERSOURCE_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER C_OPPORTUNITY_ID FK
    NUMBER QUOTATIONORDER_ID FK
  }
  ADEMPIERE_C_ORDERLINE {
    NUMBER C_ORDERLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER REF_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER LINK_ORDERLINE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_C_ORDERSOURCE {
    NUMBER C_ORDERSOURCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ORGASSIGNMENT {
    NUMBER C_ORGASSIGNMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_C_PAYMENT {
    NUMBER C_PAYMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
    NUMBER C_PAYMENTBATCH_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER REF_PAYMENT_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_POSTENDERTYPE_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
    NUMBER C_DEPOSITBATCH_ID FK
    NUMBER C_BANKTRANSFER_ID FK
  }
  ADEMPIERE_C_PAYMENTTRANSACTION {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_PAYMENTBATCH_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
    NUMBER C_PAYMENTTRANSACTION_ID PK
    NUMBER C_POSTENDERTYPE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER REF_PAYMENTTRANSACTION_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_RECURRINGGROUP {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_RECURRINGGROUP_ID PK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_REGION {
    NUMBER C_REGION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
  }
  ADEMPIERE_C_REGION_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_REGION_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_REVENUERECOG_SERVICE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER C_REVENUERECOG_SERVICE_ID PK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_SALESREGION_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_SALESSTAGE_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_SALESSTAGE_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_TAXPROVIDER {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_TAXPROVIDER_ID PK
    NUMBER C_TAXPROVIDERCFG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_TAXPROVIDERCFG {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_TAXPROVIDERCFG_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_UOM {
    NUMBER C_UOM_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_UOM_CONVERSION {
    NUMBER C_UOM_CONVERSION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_UOM_TO_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
  }
  ADEMPIERE_C_YEAR {
    NUMBER C_YEAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CALENDAR_ID FK
  }
  ADEMPIERE_DD_ORDER {
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER DD_ORDER_ID PK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER REF_ORDER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_DD_ORDERLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER DD_ORDERLINE_ID PK
    NUMBER M_ATTRIBUTESETINSTANCETO_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATORTO_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER M_SHIPPER_ID FK
  }
  ADEMPIERE_FACT_ACCT {
    NUMBER FACT_ACCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
  }
  ADEMPIERE_FACT_ACCT_SUMMARY {
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PA_REPORTCUBE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_CATEGORY_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER GL_CATEGORY_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_GL_DISTRIBUTION {
    NUMBER GL_DISTRIBUTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ORG_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_DISTRIBUTIONLINE {
    NUMBER GL_DISTRIBUTIONLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER GL_DISTRIBUTION_ID FK
    NUMBER ORG_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_JOURNALLINE {
    NUMBER GL_JOURNALLINE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER GL_JOURNAL_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER ALIAS_VALIDCOMBINATION_ID FK
  }
  ADEMPIERE_HR_MOVEMENT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_PROCESS_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_MOVEMENT_ID PK
    NUMBER AD_RULE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_ATTRIBUTEINSTANCELINE_ID PK
    VARCHAR2 M_ATTRIBUTEINSTANCE_UU FK
    NUMBER M_ATTRIBUTEVALUE_ID FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_COST {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_COSTTYPE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER M_COSTELEMENT_ID PK,FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
  }
  ADEMPIERE_M_COSTDETAIL {
    NUMBER M_COSTDETAIL_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER M_MOVEMENTLINE_ID FK
    NUMBER M_INVENTORYLINE_ID FK
    NUMBER M_PRODUCTIONLINE_ID FK
    NUMBER C_PROJECTISSUE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_MATCHINV_ID FK
  }
  ADEMPIERE_M_INOUT {
    NUMBER M_INOUT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER REF_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER DROPSHIP_BPARTNER_ID FK
    NUMBER DROPSHIP_LOCATION_ID FK
    NUMBER DROPSHIP_USER_ID FK
    NUMBER RETURNBPARTNER_ID FK
    NUMBER RETURNLOCATION_ID FK
    NUMBER RETURNUSER_ID FK
  }
  ADEMPIERE_M_INOUTLINE {
    NUMBER M_INOUTLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INOUTLINE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_INVENTORY {
    NUMBER M_INVENTORY_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PERPETUALINV_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_LOCATOR {
    NUMBER M_LOCATOR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_LOCATORTYPE_ID FK
  }
  ADEMPIERE_M_LOCATORTYPE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_LOCATORTYPE_ID PK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_MOVEMENT {
    NUMBER M_MOVEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_WAREHOUSETO_ID FK
  }
  ADEMPIERE_M_PRICELIST_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_PRICELIST_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_PRICELIST_VERSION_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_PRICELIST_VERSION_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
  }
  ADEMPIERE_M_PRODUCTION {
    NUMBER M_PRODUCTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_PRODUCT_CATEGORY_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_PRODUCT_PO {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_SUBSTITUTE {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER SUBSTITUTE_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER CREATEDBY FK
    NUMBER PA_DASHBOARDCONTENT_ACCESS_ID PK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_PA_GOALRESTRICTION {
    NUMBER PA_GOALRESTRICTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_GOAL_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
  }
  ADEMPIERE_PA_REPORT {
    NUMBER PA_REPORT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER PA_REPORTCUBE_ID FK
  }
  ADEMPIERE_PA_REPORTCOLUMN {
    NUMBER PA_REPORTCOLUMN_ID PK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_REPORTSOURCE {
    NUMBER PA_REPORTSOURCE_ID PK
    NUMBER PA_REPORTLINE_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PP_COST_COLLECTOR {
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_COST_COLLECTOR_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID FK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_PP_ORDER {
    NUMBER S_RESOURCE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER PP_ORDER_ID PK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PLANNER_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_WORKFLOW_ID FK
  }
  ADEMPIERE_TESTUU {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    VARCHAR2 TESTUU_UU PK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_TESTUUDET {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ALTTESTUU_UU FK
    NUMBER CREATEDBY FK
    VARCHAR2 TESTUUDET_UU PK
    VARCHAR2 TESTUU_UU FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_TESTUU_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    VARCHAR2 TESTUU_UU PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ORG }o--o| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_CLIENTSHARE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENTSHARE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_CLIENTSHARE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_LOOKUP_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_MESSAGE : "FKCONSTRAINTMSG_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_LOOKUP_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_FIELD }o--|| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_FIELD }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_FIELD }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_FIELD }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_IMPORTTEMPLATE : "AD_IMPORTTEMPLATE_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_IMPORTTEMPLATEACCESS }o--o| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MENU }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MENU }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_MENU }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_MENU }o--o| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_MENU }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MESSAGE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_ORG : "PARENT_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_M_WAREHOUSE : "DROPSHIP_WAREHOUSE_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_POSTIT }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_PREFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PREFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PROCESS_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REF_LIST }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REF_TABLE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_REF_TABLE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_REF_TABLE }o--|| ADEMPIERE_AD_COLUMN : "AD_DISPLAY"
  ADEMPIERE_AD_REF_TABLE }o--|| ADEMPIERE_AD_COLUMN : "AD_KEY"
  ADEMPIERE_AD_REF_TABLE }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_REF_TABLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REF_TABLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REPLICATION }o--|| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATION }o--o| ADEMPIERE_AD_CLIENT : "REMOTE_CLIENT_ID"
  ADEMPIERE_AD_REPLICATION }o--o| ADEMPIERE_AD_ORG : "REMOTE_ORG_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_AD_ROLE_ORGACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ROLE_ORGACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_SEQUENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE_AUDIT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_SEQUENCE : "AD_SEQUENCE_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_SEQUENCE_NO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_STATUSLINE : "AD_STATUSLINE_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--o| ADEMPIERE_AD_TAB : "AD_TAB_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMNSORTORDER_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMNSORTYESNO_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_TAB : "INCLUDED_TAB_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TAB }o--o| ADEMPIERE_AD_COLUMN : "PARENT_COLUMN_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TAB }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "PO_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_VAL_RULE : "AD_VAL_RULE_ID"
  ADEMPIERE_AD_TABLE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASK }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASKINSTANCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TASK_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "BP_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERDEF_THEME }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_USERDEF_THEME : "AD_USERDEF_THEME_ID"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERDEF_THEME_DETAIL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_USER_ORGACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER_ORGACCESS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_VAL_RULE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_VAL_RULE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_TASK : "AD_TASK_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_WORKFLOW : "WORKFLOW_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NEXT_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NODENEXT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_PROCESS }o--o| ADEMPIERE_AD_MESSAGE : "AD_MESSAGE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WINDOW }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WINDOW_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_WINDOW_ACCESS }o--|| ADEMPIERE_AD_WINDOW : "AD_WINDOW_ID"
  ADEMPIERE_AD_WINDOW_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WINDOW_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_AD_WORKFLOW }o--o| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WORKFLOW }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WORKFLOW }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WORKFLOW_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_WORKFLOW_ACCESS }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_AD_WORKFLOW_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WORKFLOW_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_AD_ORG : "AD_ORGONLY_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_ELEMENT : "C_ELEMENT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_ACTIVITY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACTIVITY_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_ACTIVITY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACTIVITY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ACTIVITY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_C_ADDRESSVALIDATION : "C_ADDRESSVALIDATION_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_C_ADDRESSVALIDATIONCFG : "C_ADDRESSVALIDATIONCFG_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_AD_ORG : "FROM_AD_ORG_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_BPARTNER : "FROM_C_BPARTNER_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_CURRENCY : "FROM_C_CURRENCY_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_AD_ORG : "TO_AD_ORG_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_BPARTNER : "TO_C_BPARTNER_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_CURRENCY : "TO_C_CURRENCY_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_ORG : "AD_ORGBP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CALENDAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASH }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_CASH }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_CASHPLANLINE }o--|| ADEMPIERE_C_CASHPLAN : "C_CASHPLAN_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_CITY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_CITY }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_CITY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CITY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_COUNTRY }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--o| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_CURRENCY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CURRENCY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_C_DOCBASEGROUP : "C_DOCBASEGROUP_ID"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ELEMENT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ELEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_ELEMENTVALUE }o--|| ADEMPIERE_C_ELEMENT : "C_ELEMENT_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORGTO_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUEFROM_ACCT"
  ADEMPIERE_C_INTERORG_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "INTERCOMPANYDUETO_ACCT"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_CASHPLANLINE : "C_CASHPLANLINE_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REF_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "RELATEDINVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REVERSAL_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICELINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_INVOICELINE }o--|| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_INVOICELINE : "REF_INVOICELINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_ADDRESSVALIDATION : "C_ADDRESSVALIDATION_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_CITY : "C_CITY_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--o| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_NONBUSINESSDAY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "BILL_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "BILL_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "PAY_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "BILL_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "PAY_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_CASHPLANLINE : "C_CASHPLANLINE_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDERSOURCE : "C_ORDERSOURCE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "DROPSHIP_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "REF_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "LINK_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ORGASSIGNMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORGASSIGNMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PAYMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_BANKTRANSFER : "C_BANKTRANSFER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PAYMENT }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REF_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REVERSAL_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENTTRANSACTION : "REF_PAYMENTTRANSACTION_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PERIOD }o--|| ADEMPIERE_C_YEAR : "C_YEAR_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REGION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_C_REGION : "C_REGION_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_C_TAXPROVIDERCFG : "C_TAXPROVIDERCFG_ID"
  ADEMPIERE_C_TAXPROVIDER }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_TAXPROVIDERCFG }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_C_UOM : "C_UOM_TO_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_UOM_CONVERSION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_YEAR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_DD_ORDER : "DD_ORDER_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATORTO_ID"
  ADEMPIERE_DD_ORDERLINE }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_DD_ORDERLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--|| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--|| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--|| ADEMPIERE_GL_DISTRIBUTION : "GL_DISTRIBUTION_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "ALIAS_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_LOCATION : "C_LOCFROM_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_LOCATION : "C_LOCTO_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_C_INVOICELINE : "C_INVOICELINE_ID"
  ADEMPIERE_M_COSTDETAIL }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_COSTDETAIL }o--o| ADEMPIERE_PP_COST_COLLECTOR : "PP_COST_COLLECTOR_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "DROPSHIP_LOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_INOUT : "REF_INOUT_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER : "RETURNBPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "RETURNLOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "RETURNUSER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_INOUT : "REVERSAL_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_INOUTLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_INOUTLINE }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REF_INOUTLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--|| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_INVENTORY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_M_INVENTORY : "REVERSAL_ID"
  ADEMPIERE_M_LOCATOR }o--o| ADEMPIERE_M_LOCATORTYPE : "M_LOCATORTYPE_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_MOVEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_DD_ORDER : "DD_ORDER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSETO_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_MOVEMENT : "REVERSAL_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_M_PRODUCTION : "REVERSAL_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_PRODUCT_PO }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PRODUCT_PO }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_M_PRODUCT : "SUBSTITUTE_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_SUBSTITUTE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_WAREHOUSE }o--|| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_LOCATOR : "M_RESERVELOCATOR_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_WAREHOUSE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_WAREHOUSE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_1_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_2_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_M_LOCATOR : "M_LOCATOR_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_PP_COST_COLLECTOR : "REVERSAL_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "USER1_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "USER2_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_AD_WORKFLOW : "AD_WORKFLOW_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_C_UOM : "C_UOM_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER1_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_ELEMENTVALUE : "USER2_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUUDET }o--o| ADEMPIERE_TESTUU : "ALTTESTUU_UU"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_TESTUU : "TESTUU_UU"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_TESTUU : "TESTUU_UU"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ORG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ORG](../../target/silver/tables/adempiere__ad_org.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ORG_ID` | `ADEMPIERE__AD_ORG.AD_ORG_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ORG.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ORG.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ORG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ORG.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ORG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ORG.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__AD_ORG.VALUE` |  |  |
| `NAME` | `ADEMPIERE__AD_ORG.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ORG.DESCRIPTION` |  |  |
| `ISSUMMARY` | `ADEMPIERE__AD_ORG.ISSUMMARY` |  |  |
| `AD_REPLICATIONSTRATEGY_ID` | `ADEMPIERE__AD_ORG.AD_REPLICATIONSTRATEGY_ID` |  |  |
| `AD_ORG_UU` | `ADEMPIERE__AD_ORG.AD_ORG_UU` |  |  |
