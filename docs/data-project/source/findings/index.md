---
title: "Findings"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-FIND
purpose: "Conflicts between sources and integrity findings in the source code and schema."
owner: "Data Architect"
status: generated
version: 2.0f50b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Findings

## Code ↔ database conflicts

Open conflicts about in-scope tables, by type:

| type | open | explained |
|---|---|---|
| `duplicate_definition` | 1 | 0 |
| `mandatory_but_nullable` | 109 | 0 |
| `model_column_missing` | 158 | 0 |
| `model_table_missing` | 9 | 0 |
| `table_without_model` | 145 | 0 |

explanation: unexplained (all 422 rows).

| table | type | attribute |
|---|---|---|
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `mandatory_but_nullable` | `columns.AD_AlertProcessor_ID.nullable` |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `mandatory_but_nullable` | `columns.BinaryData.nullable` |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `model_table_missing` | `database_table` |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `table_without_model` | `model_class` |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `table_without_model` | `model_class` |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `table_without_model` | `model_class` |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `table_without_model` | `model_class` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `mandatory_but_nullable` | `columns.AD_Element_ID.nullable` |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `table_without_model` | `model_class` |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `table_without_model` | `model_class` |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `table_without_model` | `model_class` |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `table_without_model` | `model_class` |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `table_without_model` | `model_class` |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `table_without_model` | `model_class` |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `table_without_model` | `model_class` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `mandatory_but_nullable` | `columns.AD_Column_ID.nullable` |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `table_without_model` | `model_class` |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `table_without_model` | `model_class` |
| [AD_INFOCOLUMN_TRL](../../source/data-model/ad/ad_infocolumn_trl.md) | `table_without_model` | `model_class` |
| [AD_INFOWINDOW_TRL](../../source/data-model/ad/ad_infowindow_trl.md) | `table_without_model` | `model_class` |
| [AD_LABELCATEGORY_TRL](../../source/data-model/ad/ad_labelcategory_trl.md) | `table_without_model` | `model_class` |
| [AD_LABEL_TRL](../../source/data-model/ad/ad_label_trl.md) | `table_without_model` | `model_class` |
| [AD_MENU_TRL](../../source/data-model/ad/ad_menu_trl.md) | `table_without_model` | `model_class` |
| [AD_MESSAGE_TRL](../../source/data-model/ad/ad_message_trl.md) | `table_without_model` | `model_class` |
| [AD_ORGINFO](../../source/data-model/ad/ad_orginfo.md) | `mandatory_but_nullable` | `columns.ReceiptFooterMsg.nullable` |
| [AD_PACKAGE_EXP](../../source/data-model/ad/ad_package_exp.md) | `model_column_missing` | `columns.IsIncludeOrganizationId` |
| [AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md) | `table_without_model` | `model_class` |
| [AD_PASSWORDRESETTOKEN](../../source/data-model/ad/ad_passwordresettoken.md) | `model_table_missing` | `database_table` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `mandatory_but_nullable` | `columns.IsDictMatchBackwards.nullable` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `mandatory_but_nullable` | `columns.IsUserNameRule.nullable` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `mandatory_but_nullable` | `columns.IsUsingDictionary.nullable` |
| [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) | `mandatory_but_nullable` | `columns.IsWhitespace.nullable` |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `mandatory_but_nullable` | `columns.IsRunAsJob.nullable` |
| [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) | `model_column_missing` | `columns.ExternalTraceId` |
| [AD_PRINTCOLOR_TRL](../../source/data-model/ad/ad_printcolor_trl.md) | `table_without_model` | `model_class` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `mandatory_but_nullable` | `columns.AD_PrintFormatChild_ID.nullable` |
| [AD_PRINTFORMATITEM](../../source/data-model/ad/ad_printformatitem.md) | `model_column_missing` | `columns.ScaleFactor` |
| [AD_PRINTFORMATITEM_TRL](../../source/data-model/ad/ad_printformatitem_trl.md) | `table_without_model` | `model_class` |
| [AD_PRINTFORMAT_TRL](../../source/data-model/ad/ad_printformat_trl.md) | `table_without_model` | `model_class` |
| [AD_PRINTLABELLINE_TRL](../../source/data-model/ad/ad_printlabelline_trl.md) | `table_without_model` | `model_class` |
| [AD_PROCESS_DRILLRULE_TRL](../../source/data-model/ad/ad_process_drillrule_trl.md) | `table_without_model` | `model_class` |
| [AD_PROCESS_PARA_TRL](../../source/data-model/ad/ad_process_para_trl.md) | `table_without_model` | `model_class` |
| [AD_PROCESS_TRL](../../source/data-model/ad/ad_process_trl.md) | `table_without_model` | `model_class` |
| [AD_REFERENCE_TRL](../../source/data-model/ad/ad_reference_trl.md) | `table_without_model` | `model_class` |
| [AD_REF_LIST_TRL](../../source/data-model/ad/ad_ref_list_trl.md) | `table_without_model` | `model_class` |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `model_column_missing` | `columns.DisplaySQL` |
| [AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md) | `model_column_missing` | `columns.IsDisplayIdentifier` |
| [AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md) | `mandatory_but_nullable` | `columns.EntityType.nullable` |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `mandatory_but_nullable` | `columns.Remote_Client_ID.nullable` |
| [AD_REPLICATION](../../source/data-model/ad/ad_replication.md) | `mandatory_but_nullable` | `columns.Remote_Org_ID.nullable` |
| [AD_REQUIREDPLUGIN](../../source/data-model/ad/ad_requiredplugin.md) | `model_table_missing` | `database_table` |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `mandatory_but_nullable` | `columns.EntityType.nullable` |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `mandatory_but_nullable` | `columns.EventType.nullable` |
| [AD_RULE](../../source/data-model/ad/ad_rule.md) | `mandatory_but_nullable` | `columns.RuleType.nullable` |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `model_column_missing` | `columns.SequenceKey` |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `mandatory_but_nullable` | `columns.EntityType.nullable` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `mandatory_but_nullable` | `columns.Info.nullable` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `mandatory_but_nullable` | `columns.Version.nullable` |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `model_table_missing` | `database_table` |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `model_table_missing` | `database_table` |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `table_without_model` | `model_class` |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `table_without_model` | `model_class` |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `table_without_model` | `model_class` |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `model_column_missing` | `columns.AD_Menu_ID` |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `mandatory_but_nullable` | `columns.SeqNo.nullable` |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `model_table_missing` | `database_table` |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `mandatory_but_nullable` | `columns.AD_Tab_ID.nullable` |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `mandatory_but_nullable` | `columns.AD_Window_ID.nullable` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `model_column_missing` | `columns.PasswordHashAlgorithm` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `model_column_missing` | `columns.SaltAlgorithm` |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `mandatory_but_nullable` | `columns.Type.nullable` |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `table_without_model` | `model_class` |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `mandatory_but_nullable` | `columns.AD_Role_ID.nullable` |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `model_column_missing` | `columns.Override_ID` |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `mandatory_but_nullable` | `columns.WindowType.nullable` |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `table_without_model` | `model_class` |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `table_without_model` | `model_class` |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `table_without_model` | `model_class` |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `table_without_model` | `model_class` |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `table_without_model` | `model_class` |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `mandatory_but_nullable` | `columns.AD_Window_ID.nullable` |
| [A_ASSET](../../source/data-model/a/a_asset.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [A_ASSET_ADDITION](../../source/data-model/a/a_asset_addition.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [A_ASSET_ADDITION](../../source/data-model/a/a_asset_addition.md) | `model_column_missing` | `columns.C_Department_ID` |
| [A_ASSET_CHANGE_AMT](../../source/data-model/a/a_asset_change_amt.md) | `table_without_model` | `model_class` |
| [A_ASSET_DISPOSED](../../source/data-model/a/a_asset_disposed.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [A_ASSET_DISPOSED](../../source/data-model/a/a_asset_disposed.md) | `model_column_missing` | `columns.C_Department_ID` |
| [A_ASSET_GROUP_ACCT](../../source/data-model/a/a_asset_group_acct.md) | `mandatory_but_nullable` | `columns.A_Disposal_Loss_Acct.nullable` |
| [A_ASSET_GROUP_ACCT](../../source/data-model/a/a_asset_group_acct.md) | `mandatory_but_nullable` | `columns.A_Disposal_Revenue_Acct.nullable` |
| [A_ASSET_GROUP_TRL](../../source/data-model/a/a_asset_group_trl.md) | `table_without_model` | `model_class` |
| [A_ASSET_REVAL](../../source/data-model/a/a_asset_reval.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [A_ASSET_REVAL](../../source/data-model/a/a_asset_reval.md) | `model_column_missing` | `columns.C_Department_ID` |
| [A_ASSET_SPREAD](../../source/data-model/a/a_asset_spread.md) | `table_without_model` | `model_class` |
| [A_ASSET_TRANSFER](../../source/data-model/a/a_asset_transfer.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [A_ASSET_TRANSFER](../../source/data-model/a/a_asset_transfer.md) | `model_column_missing` | `columns.C_Department_ID` |
| [A_DEPRECIATION_ENTRY](../../source/data-model/a/a_depreciation_entry.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [A_DEPRECIATION_ENTRY](../../source/data-model/a/a_depreciation_entry.md) | `model_column_missing` | `columns.C_Department_ID` |
| [A_REGISTRATION](../../source/data-model/a/a_registration.md) | `mandatory_but_nullable` | `columns.AssetServiceDate.nullable` |
| [CM_ACCESSCONTAINER](../../source/data-model/cm/cm_accesscontainer.md) | `table_without_model` | `model_class` |
| [CM_ACCESSLISTBPGROUP](../../source/data-model/cm/cm_accesslistbpgroup.md) | `table_without_model` | `model_class` |
| [CM_ACCESSLISTROLE](../../source/data-model/cm/cm_accesslistrole.md) | `table_without_model` | `model_class` |
| [CM_ACCESSMEDIA](../../source/data-model/cm/cm_accessmedia.md) | `table_without_model` | `model_class` |
| [CM_ACCESSNEWSCHANNEL](../../source/data-model/cm/cm_accessnewschannel.md) | `table_without_model` | `model_class` |
| [CM_ACCESSPROFILE](../../source/data-model/cm/cm_accessprofile.md) | `table_without_model` | `model_class` |
| [CM_ACCESSSTAGE](../../source/data-model/cm/cm_accessstage.md) | `table_without_model` | `model_class` |
| [CM_AD](../../source/data-model/cm/cm_ad.md) | `table_without_model` | `model_class` |
| [CM_AD_CAT](../../source/data-model/cm/cm_ad_cat.md) | `table_without_model` | `model_class` |
| [CM_BROADCASTSERVER](../../source/data-model/cm/cm_broadcastserver.md) | `table_without_model` | `model_class` |
| [CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md) | `mandatory_but_nullable` | `columns.CharacterData.nullable` |
| [CM_CONTAINERTTABLE](../../source/data-model/cm/cm_containerttable.md) | `table_without_model` | `model_class` |
| [CM_CONTAINER](../../source/data-model/cm/cm_container.md) | `table_without_model` | `model_class` |
| [CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md) | `table_without_model` | `model_class` |
| [CM_CONTAINER_ELEMENT_TRL](../../source/data-model/cm/cm_container_element_trl.md) | `table_without_model` | `model_class` |
| [CM_CONTAINER_TRL](../../source/data-model/cm/cm_container_trl.md) | `table_without_model` | `model_class` |
| [CM_CONTAINER_URL](../../source/data-model/cm/cm_container_url.md) | `table_without_model` | `model_class` |
| [CM_CSTAGETTABLE](../../source/data-model/cm/cm_cstagettable.md) | `table_without_model` | `model_class` |
| [CM_CSTAGE](../../source/data-model/cm/cm_cstage.md) | `table_without_model` | `model_class` |
| [CM_CSTAGE_ELEMENT](../../source/data-model/cm/cm_cstage_element.md) | `table_without_model` | `model_class` |
| [CM_CSTAGE_ELEMENT_TRL](../../source/data-model/cm/cm_cstage_element_trl.md) | `table_without_model` | `model_class` |
| [CM_CSTAGE_TRL](../../source/data-model/cm/cm_cstage_trl.md) | `table_without_model` | `model_class` |
| [CM_MEDIADEPLOY](../../source/data-model/cm/cm_mediadeploy.md) | `table_without_model` | `model_class` |
| [CM_MEDIA](../../source/data-model/cm/cm_media.md) | `table_without_model` | `model_class` |
| [CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md) | `table_without_model` | `model_class` |
| [CM_NEWSCHANNEL](../../source/data-model/cm/cm_newschannel.md) | `table_without_model` | `model_class` |
| [CM_NEWSITEM](../../source/data-model/cm/cm_newsitem.md) | `table_without_model` | `model_class` |
| [CM_TEMPLATETABLE](../../source/data-model/cm/cm_templatetable.md) | `table_without_model` | `model_class` |
| [CM_TEMPLATE](../../source/data-model/cm/cm_template.md) | `table_without_model` | `model_class` |
| [CM_TEMPLATE_AD_CAT](../../source/data-model/cm/cm_template_ad_cat.md) | `table_without_model` | `model_class` |
| [CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md) | `table_without_model` | `model_class` |
| [CM_WEBPROJECT_DOMAIN](../../source/data-model/cm/cm_webproject_domain.md) | `table_without_model` | `model_class` |
| [CM_WIKITOKEN](../../source/data-model/cm/cm_wikitoken.md) | `table_without_model` | `model_class` |
| [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) | `mandatory_but_nullable` | `columns.M_CostType_ID.nullable` |
| [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) | `mandatory_but_nullable` | `columns.TaxCorrectionType.nullable` |
| [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) | `model_column_missing` | `columns.BackDateDay` |
| [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) | `model_column_missing` | `columns.EndDate` |
| [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) | `model_column_missing` | `columns.StartDate` |
| [C_ACCTSCHEMA_DEFAULT](../../source/data-model/c/c_acctschema_default.md) | `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `mandatory_but_nullable` | `columns.C_Element_ID.nullable` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `mandatory_but_nullable` | `columns.Org_ID.nullable` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.AD_Column2_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.A_Asset_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.C_Charge_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| [C_ACCTSCHEMA_ELEMENT](../../source/data-model/c/c_acctschema_element.md) | `model_column_missing` | `columns.M_Warehouse_ID` |
| [C_ACTIVITY_TRL](../../source/data-model/c/c_activity_trl.md) | `table_without_model` | `model_class` |
| [C_BANKTRANSFER](../../source/data-model/c/c_banktransfer.md) | `model_column_missing` | `columns.From_DocType_ID` |
| [C_BANKTRANSFER](../../source/data-model/c/c_banktransfer.md) | `model_column_missing` | `columns.To_DocType_ID` |
| [C_BPARTNER](../../source/data-model/c/c_bpartner.md) | `mandatory_but_nullable` | `columns.SO_CreditLimit.nullable` |
| [C_BPARTNER](../../source/data-model/c/c_bpartner.md) | `mandatory_but_nullable` | `columns.SO_CreditUsed.nullable` |
| [C_BPARTNER_LOCATION](../../source/data-model/c/c_bpartner_location.md) | `mandatory_but_nullable` | `columns.C_Location_ID.nullable` |
| [C_BP_BANKACCOUNT](../../source/data-model/c/c_bp_bankaccount.md) | `mandatory_but_nullable` | `columns.A_Name.nullable` |
| [C_BP_CUSTOMER_ACCT](../../source/data-model/c/c_bp_customer_acct.md) | `mandatory_but_nullable` | `columns.C_Prepayment_Acct.nullable` |
| [C_BP_CUSTOMER_ACCT](../../source/data-model/c/c_bp_customer_acct.md) | `mandatory_but_nullable` | `columns.C_Receivable_Acct.nullable` |
| [C_BP_CUSTOMER_ACCT](../../source/data-model/c/c_bp_customer_acct.md) | `mandatory_but_nullable` | `columns.C_Receivable_Services_Acct.nullable` |
| [C_BP_GROUP_ACCT](../../source/data-model/c/c_bp_group_acct.md) | `mandatory_but_nullable` | `columns.C_Receivable_Services_Acct.nullable` |
| [C_BP_VENDOR_ACCT](../../source/data-model/c/c_bp_vendor_acct.md) | `mandatory_but_nullable` | `columns.V_Liability_Acct.nullable` |
| [C_BP_VENDOR_ACCT](../../source/data-model/c/c_bp_vendor_acct.md) | `mandatory_but_nullable` | `columns.V_Prepayment_Acct.nullable` |
| [C_CAMPAIGN_TRL](../../source/data-model/c/c_campaign_trl.md) | `table_without_model` | `model_class` |
| [C_CHARGE](../../source/data-model/c/c_charge.md) | `mandatory_but_nullable` | `columns.C_TaxCategory_ID.nullable` |
| [C_CHARGE](../../source/data-model/c/c_charge.md) | `model_column_missing` | `columns.IsExcludedFromDiscount` |
| [C_CHARGE_TRL](../../source/data-model/c/c_charge_trl.md) | `table_without_model` | `model_class` |
| [C_COSTCENTER](../../source/data-model/c/c_costcenter.md) | `model_table_missing` | `database_table` |
| [C_COUNTRYGROUP_TRL](../../source/data-model/c/c_countrygroup_trl.md) | `table_without_model` | `model_class` |
| [C_COUNTRY_TRL](../../source/data-model/c/c_country_trl.md) | `table_without_model` | `model_class` |
| [C_CURRENCY](../../source/data-model/c/c_currency.md) | `mandatory_but_nullable` | `columns.RoundOffFactor.nullable` |
| [C_CURRENCY_TRL](../../source/data-model/c/c_currency_trl.md) | `table_without_model` | `model_class` |
| [C_DEPARTMENT](../../source/data-model/c/c_department.md) | `model_table_missing` | `database_table` |
| [C_DOCTYPECOUNTER](../../source/data-model/c/c_doctypecounter.md) | `mandatory_but_nullable` | `columns.Counter_C_DocType_ID.nullable` |
| [C_DOCTYPE](../../source/data-model/c/c_doctype.md) | `model_column_missing` | `columns.IsAlwaysPosted` |
| [C_DOCTYPE](../../source/data-model/c/c_doctype.md) | `model_column_missing` | `columns.IsCanBeReactivated` |
| [C_DOCTYPE_TRL](../../source/data-model/c/c_doctype_trl.md) | `table_without_model` | `model_class` |
| [C_DUNNINGLEVEL_TRL](../../source/data-model/c/c_dunninglevel_trl.md) | `table_without_model` | `model_class` |
| [C_ELEMENTVALUE_TRL](../../source/data-model/c/c_elementvalue_trl.md) | `table_without_model` | `model_class` |
| [C_ELEMENT](../../source/data-model/c/c_element.md) | `mandatory_but_nullable` | `columns.AD_Tree_ID.nullable` |
| [C_GREETING_TRL](../../source/data-model/c/c_greeting_trl.md) | `table_without_model` | `model_class` |
| [C_INVOICEBATCHLINE](../../source/data-model/c/c_invoicebatchline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_INVOICEBATCHLINE](../../source/data-model/c/c_invoicebatchline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) | `mandatory_but_nullable` | `columns.C_Tax_ID.nullable` |
| [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [C_INVOICESCHEDULE](../../source/data-model/c/c_invoiceschedule.md) | `mandatory_but_nullable` | `columns.Amt.nullable` |
| [C_INVOICESCHEDULE](../../source/data-model/c/c_invoiceschedule.md) | `mandatory_but_nullable` | `columns.InvoiceDay.nullable` |
| [C_INVOICESCHEDULE](../../source/data-model/c/c_invoiceschedule.md) | `mandatory_but_nullable` | `columns.InvoiceWeekDay.nullable` |
| [C_INVOICE](../../source/data-model/c/c_invoice.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_INVOICE](../../source/data-model/c/c_invoice.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_INVOICE](../../source/data-model/c/c_invoice.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [C_LANDEDCOST](../../source/data-model/c/c_landedcost.md) | `model_column_missing` | `columns.Qty` |
| [C_ORDERLINE](../../source/data-model/c/c_orderline.md) | `mandatory_but_nullable` | `columns.C_BPartner_Location_ID.nullable` |
| [C_ORDERLINE](../../source/data-model/c/c_orderline.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [C_ORDERLINE](../../source/data-model/c/c_orderline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_ORDERLINE](../../source/data-model/c/c_orderline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_ORDER](../../source/data-model/c/c_order.md) | `mandatory_but_nullable` | `columns.DatePromised.nullable` |
| [C_ORDER](../../source/data-model/c/c_order.md) | `mandatory_but_nullable` | `columns.FreightAmt.nullable` |
| [C_ORDER](../../source/data-model/c/c_order.md) | `mandatory_but_nullable` | `columns.SalesRep_ID.nullable` |
| [C_ORDER](../../source/data-model/c/c_order.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_ORDER](../../source/data-model/c/c_order.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_PAYMENTBATCH](../../source/data-model/c/c_paymentbatch.md) | `mandatory_but_nullable` | `columns.C_PaymentProcessor_ID.nullable` |
| [C_PAYMENTPROCESSOR](../../source/data-model/c/c_paymentprocessor.md) | `mandatory_but_nullable` | `columns.HostAddress.nullable` |
| [C_PAYMENTPROCESSOR](../../source/data-model/c/c_paymentprocessor.md) | `mandatory_but_nullable` | `columns.HostPort.nullable` |
| [C_PAYMENTTERM_TRL](../../source/data-model/c/c_paymentterm_trl.md) | `table_without_model` | `model_class` |
| [C_PAYMENTTRANSACTION](../../source/data-model/c/c_paymenttransaction.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_PAYMENTTRANSACTION](../../source/data-model/c/c_paymenttransaction.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_PAYMENT](../../source/data-model/c/c_payment.md) | `mandatory_but_nullable` | `columns.C_BPartner_ID.nullable` |
| [C_PAYMENT](../../source/data-model/c/c_payment.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [C_PAYMENT](../../source/data-model/c/c_payment.md) | `model_column_missing` | `columns.C_Department_ID` |
| [C_PAYMENT](../../source/data-model/c/c_payment.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [C_PAYSELECTION](../../source/data-model/c/c_payselection.md) | `mandatory_but_nullable` | `columns.Processing.nullable` |
| [C_PROJECTISSUE](../../source/data-model/c/c_projectissue.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [C_PROJECTPHASE](../../source/data-model/c/c_projectphase.md) | `mandatory_but_nullable` | `columns.ProjInvoiceRule.nullable` |
| [C_PROJECTTASK](../../source/data-model/c/c_projecttask.md) | `mandatory_but_nullable` | `columns.ProjInvoiceRule.nullable` |
| [C_RECURRING](../../source/data-model/c/c_recurring.md) | `mandatory_but_nullable` | `columns.DateNextRun.nullable` |
| [C_REGION_TRL](../../source/data-model/c/c_region_trl.md) | `table_without_model` | `model_class` |
| [C_REVENUERECOGNITION](../../source/data-model/c/c_revenuerecognition.md) | `mandatory_but_nullable` | `columns.RecognitionFrequency.nullable` |
| [C_RFQLINE](../../source/data-model/c/c_rfqline.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [C_SALESREGION_TRL](../../source/data-model/c/c_salesregion_trl.md) | `table_without_model` | `model_class` |
| [C_SALESSTAGE_TRL](../../source/data-model/c/c_salesstage_trl.md) | `table_without_model` | `model_class` |
| [C_TAXCATEGORY_TRL](../../source/data-model/c/c_taxcategory_trl.md) | `table_without_model` | `model_class` |
| [C_TAX_TRL](../../source/data-model/c/c_tax_trl.md) | `table_without_model` | `model_class` |
| [C_UOM_TRL](../../source/data-model/c/c_uom_trl.md) | `table_without_model` | `model_class` |
| [C_WITHHOLDING](../../source/data-model/c/c_withholding.md) | `mandatory_but_nullable` | `columns.Beneficiary.nullable` |
| [DBREPLICASYNCVERIFIER](../../source/data-model/other/dbreplicasyncverifier.md) | `table_without_model` | `model_class` |
| [EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md) | `mandatory_but_nullable` | `columns.AD_Column_ID.nullable` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `mandatory_but_nullable` | `columns.C_Period_ID.nullable` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `mandatory_but_nullable` | `columns.GL_Category_ID.nullable` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.C_Charge_ID` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.C_Department_ID` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.CustomFieldText1` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.CustomFieldText2` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.CustomFieldText3` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.CustomFieldText4` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| [FACT_ACCT](../../source/data-model/fact/fact_acct.md) | `model_column_missing` | `columns.M_Warehouse_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.A_Asset_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.C_Charge_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.C_Department_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.CustomFieldText1` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.CustomFieldText2` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.CustomFieldText3` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.CustomFieldText4` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| [FACT_ACCT_SUMMARY](../../source/data-model/fact/fact_acct_summary.md) | `model_column_missing` | `columns.M_Warehouse_ID` |
| [GL_CATEGORY_TRL](../../source/data-model/gl/gl_category_trl.md) | `table_without_model` | `model_class` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.A_Asset_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.C_Charge_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.M_Warehouse_ID` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteAsset` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteAttributeSetInstance` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteCharge` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteCostCenter` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteDepartment` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteEmployee` |
| [GL_DISTRIBUTIONLINE](../../source/data-model/gl/gl_distributionline.md) | `model_column_missing` | `columns.OverwriteWarehouse` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.A_Asset_ID` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyAsset` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyAttributeSetInstance` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyCharge` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyCostCenter` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyDepartment` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyEmployee` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.AnyWarehouse` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.C_Charge_ID` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.C_Department_ID` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| [GL_DISTRIBUTION](../../source/data-model/gl/gl_distribution.md) | `model_column_missing` | `columns.M_Warehouse_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.C_Charge_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.C_Employee_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.C_Tax_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.M_AttributeSetInstance_ID` |
| [GL_JOURNALLINE](../../source/data-model/gl/gl_journalline.md) | `model_column_missing` | `columns.M_Warehouse_ID` |
| [GL_JOURNAL](../../source/data-model/gl/gl_journal.md) | `mandatory_but_nullable` | `columns.C_Currency_ID.nullable` |
| [K_CATEGORYVALUE](../../source/data-model/k/k_categoryvalue.md) | `table_without_model` | `model_class` |
| [K_CATEGORY](../../source/data-model/k/k_category.md) | `table_without_model` | `model_class` |
| [K_COMMENT](../../source/data-model/k/k_comment.md) | `table_without_model` | `model_class` |
| [K_ENTRYCATEGORY](../../source/data-model/k/k_entrycategory.md) | `table_without_model` | `model_class` |
| [K_ENTRYRELATED](../../source/data-model/k/k_entryrelated.md) | `table_without_model` | `model_class` |
| [K_ENTRY](../../source/data-model/k/k_entry.md) | `table_without_model` | `model_class` |
| [K_INDEXSTOP](../../source/data-model/k/k_indexstop.md) | `table_without_model` | `model_class` |
| [K_INDEX](../../source/data-model/k/k_index.md) | `table_without_model` | `model_class` |
| [K_SOURCE](../../source/data-model/k/k_source.md) | `table_without_model` | `model_class` |
| [K_SYNONYM](../../source/data-model/k/k_synonym.md) | `table_without_model` | `model_class` |
| [K_TOPIC](../../source/data-model/k/k_topic.md) | `table_without_model` | `model_class` |
| [K_TYPE](../../source/data-model/k/k_type.md) | `table_without_model` | `model_class` |
| [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md) | `mandatory_but_nullable` | `columns.M_AttributeSet_ID.nullable` |
| [M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md) | `mandatory_but_nullable` | `columns.M_AttributeSet_Type.nullable` |
| [M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md) | `model_column_missing` | `columns.EntityType` |
| [M_ATTRIBUTEUSE](../../source/data-model/m/m_attributeuse.md) | `model_column_missing` | `columns.DefaultValue` |
| [M_ATTRIBUTEUSE](../../source/data-model/m/m_attributeuse.md) | `model_column_missing` | `columns.EntityType` |
| [M_ATTRIBUTEVALUE](../../source/data-model/m/m_attributevalue.md) | `model_column_missing` | `columns.EntityType` |
| [M_ATTRIBUTE](../../source/data-model/m/m_attribute.md) | `model_column_missing` | `columns.DefaultValue` |
| [M_ATTRIBUTE](../../source/data-model/m/m_attribute.md) | `model_column_missing` | `columns.EntityType` |
| [M_BOMPRODUCT](../../source/data-model/m/m_bomproduct.md) | `table_without_model` | `model_class` |
| [M_BOM](../../source/data-model/m/m_bom.md) | `table_without_model` | `model_class` |
| [M_COSTDETAIL](../../source/data-model/m/m_costdetail.md) | `model_column_missing` | `columns.BackDateProcessedOn` |
| [M_COSTDETAIL](../../source/data-model/m/m_costdetail.md) | `model_column_missing` | `columns.DateAcct` |
| [M_COSTDETAIL](../../source/data-model/m/m_costdetail.md) | `model_column_missing` | `columns.IsBackDate` |
| [M_COSTDETAIL](../../source/data-model/m/m_costdetail.md) | `model_column_missing` | `columns.Ref_CostDetail_ID` |
| [M_COSTHISTORY](../../source/data-model/m/m_costhistory.md) | `model_column_missing` | `columns.BackDateProcessedOn` |
| [M_COSTHISTORY](../../source/data-model/m/m_costhistory.md) | `model_column_missing` | `columns.DateAcct` |
| [M_COSTHISTORY](../../source/data-model/m/m_costhistory.md) | `model_column_missing` | `columns.IsBackDate` |
| [M_COST](../../source/data-model/m/m_cost.md) | `mandatory_but_nullable` | `columns.CurrentCostPriceLL.nullable` |
| [M_COST](../../source/data-model/m/m_cost.md) | `mandatory_but_nullable` | `columns.FutureCostPrice.nullable` |
| [M_EDI](../../source/data-model/m/m_edi.md) | `table_without_model` | `model_class` |
| [M_EDI_INFO](../../source/data-model/m/m_edi_info.md) | `table_without_model` | `model_class` |
| [M_INOUTLINE](../../source/data-model/m/m_inoutline.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [M_INOUTLINE](../../source/data-model/m/m_inoutline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_INOUTLINE](../../source/data-model/m/m_inoutline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_INOUT](../../source/data-model/m/m_inout.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_INOUT](../../source/data-model/m/m_inout.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md) | `model_column_missing` | `columns.C_UOM_ID` |
| [M_INVENTORYLINE](../../source/data-model/m/m_inventoryline.md) | `model_column_missing` | `columns.QtyEntered` |
| [M_INVENTORY](../../source/data-model/m/m_inventory.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_INVENTORY](../../source/data-model/m/m_inventory.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_LOCATOR](../../source/data-model/m/m_locator.md) | `mandatory_but_nullable` | `columns.X.nullable` |
| [M_LOCATOR](../../source/data-model/m/m_locator.md) | `mandatory_but_nullable` | `columns.Y.nullable` |
| [M_LOCATOR](../../source/data-model/m/m_locator.md) | `mandatory_but_nullable` | `columns.Z.nullable` |
| [M_MATCHINV](../../source/data-model/m/m_matchinv.md) | `mandatory_but_nullable` | `columns.DateAcct.nullable` |
| [M_MATCHINV](../../source/data-model/m/m_matchinv.md) | `mandatory_but_nullable` | `columns.M_Product_ID.nullable` |
| [M_MATCHPO](../../source/data-model/m/m_matchpo.md) | `mandatory_but_nullable` | `columns.DateAcct.nullable` |
| [M_MATCHPO](../../source/data-model/m/m_matchpo.md) | `mandatory_but_nullable` | `columns.M_InOutLine_ID.nullable` |
| [M_MATCHPO](../../source/data-model/m/m_matchpo.md) | `mandatory_but_nullable` | `columns.M_Product_ID.nullable` |
| [M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | `mandatory_but_nullable` | `columns.Line.nullable` |
| [M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | `mandatory_but_nullable` | `columns.TargetQty.nullable` |
| [M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | `model_column_missing` | `columns.C_UOM_ID` |
| [M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md) | `model_column_missing` | `columns.QtyEntered` |
| [M_MOVEMENT](../../source/data-model/m/m_movement.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_MOVEMENT](../../source/data-model/m/m_movement.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_PRICELIST_TRL](../../source/data-model/m/m_pricelist_trl.md) | `table_without_model` | `model_class` |
| [M_PRICELIST_VERSION_TRL](../../source/data-model/m/m_pricelist_version_trl.md) | `table_without_model` | `model_class` |
| [M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_PRODUCTION](../../source/data-model/m/m_production.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_PRODUCTION](../../source/data-model/m/m_production.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_PRODUCT](../../source/data-model/m/m_product.md) | `mandatory_but_nullable` | `columns.IsPhantom.nullable` |
| [M_PRODUCT](../../source/data-model/m/m_product.md) | `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` |
| [M_PRODUCT](../../source/data-model/m/m_product.md) | `model_column_missing` | `columns.IsBOMPriceOverride` |
| [M_PRODUCT_ACCT](../../source/data-model/m/m_product_acct.md) | `mandatory_but_nullable` | `columns.P_CostAdjustment_Acct.nullable` |
| [M_PRODUCT_ACCT](../../source/data-model/m/m_product_acct.md) | `mandatory_but_nullable` | `columns.P_InventoryClearing_Acct.nullable` |
| [M_PRODUCT_ACCT](../../source/data-model/m/m_product_acct.md) | `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` |
| [M_PRODUCT_BOM_OLD](../../source/data-model/m/m_product_bom_old.md) | `table_without_model` | `model_class` |
| [M_PRODUCT_CATEGORY_ACCT](../../source/data-model/m/m_product_category_acct.md) | `mandatory_but_nullable` | `columns.P_CostAdjustment_Acct.nullable` |
| [M_PRODUCT_CATEGORY_ACCT](../../source/data-model/m/m_product_category_acct.md) | `mandatory_but_nullable` | `columns.P_InventoryClearing_Acct.nullable` |
| [M_PRODUCT_CATEGORY_ACCT](../../source/data-model/m/m_product_category_acct.md) | `mandatory_but_nullable` | `columns.P_RateVariance_Acct.nullable` |
| [M_PRODUCT_CATEGORY_TRL](../../source/data-model/m/m_product_category_trl.md) | `table_without_model` | `model_class` |
| [M_PRODUCT_TRL](../../source/data-model/m/m_product_trl.md) | `table_without_model` | `model_class` |
| [M_PROMOTIONDISTRIBUTION](../../source/data-model/m/m_promotiondistribution.md) | `table_without_model` | `model_class` |
| [M_PROMOTIONGROUPLINE](../../source/data-model/m/m_promotiongroupline.md) | `table_without_model` | `model_class` |
| [M_PROMOTIONGROUP](../../source/data-model/m/m_promotiongroup.md) | `table_without_model` | `model_class` |
| [M_PROMOTIONLINE](../../source/data-model/m/m_promotionline.md) | `table_without_model` | `model_class` |
| [M_PROMOTIONPRECONDITION](../../source/data-model/m/m_promotionprecondition.md) | `table_without_model` | `model_class` |
| [M_PROMOTIONREWARD](../../source/data-model/m/m_promotionreward.md) | `table_without_model` | `model_class` |
| [M_PROMOTION](../../source/data-model/m/m_promotion.md) | `table_without_model` | `model_class` |
| [M_RMALINE](../../source/data-model/m/m_rmaline.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [M_RMALINE](../../source/data-model/m/m_rmaline.md) | `model_column_missing` | `columns.C_Department_ID` |
| [M_RMA](../../source/data-model/m/m_rma.md) | `mandatory_but_nullable` | `columns.M_RMAType_ID.nullable` |
| [M_SUBSTITUTE](../../source/data-model/m/m_substitute.md) | `mandatory_but_nullable` | `columns.Name.nullable` |
| [M_WAREHOUSE](../../source/data-model/m/m_warehouse.md) | `model_column_missing` | `columns.IsDisableInventoryPopup` |
| [PA_DASHBOARDCONTENT_TRL](../../source/data-model/pa/pa_dashboardcontent_trl.md) | `table_without_model` | `model_class` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `model_column_missing` | `columns.AD_FieldGroup_ID` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `model_column_missing` | `columns.AD_InfoWindow_ID` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `model_column_missing` | `columns.AD_Process_ID` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `model_column_missing` | `columns.Help` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `model_column_missing` | `columns.IsHideWhenZero` |
| [PA_DOCUMENTSTATUS](../../source/data-model/pa/pa_documentstatus.md) | `model_column_missing` | `columns.Name_PrintColorZero_ID` |
| [PA_DOCUMENTSTATUS_TRL](../../source/data-model/pa/pa_documentstatus_trl.md) | `table_without_model` | `model_class` |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `mandatory_but_nullable` | `columns.GoalPerformance.nullable` |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `mandatory_but_nullable` | `columns.MeasureActual.nullable` |
| [PA_GOAL](../../source/data-model/pa/pa_goal.md) | `mandatory_but_nullable` | `columns.RelativeWeight.nullable` |
| [PA_REPORTCOLUMN_TRL](../../source/data-model/pa/pa_reportcolumn_trl.md) | `table_without_model` | `model_class` |
| [PA_REPORTLINE_TRL](../../source/data-model/pa/pa_reportline_trl.md) | `table_without_model` | `model_class` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [PP_ORDER](../../source/data-model/pp/pp_order.md) | `model_column_missing` | `columns.C_Department_ID` |
| [PP_ORDER_BOMLINE_TRL](../../source/data-model/pp/pp_order_bomline_trl.md) | `table_without_model` | `model_class` |
| [PP_ORDER_BOM_TRL](../../source/data-model/pp/pp_order_bom_trl.md) | `table_without_model` | `model_class` |
| [PP_ORDER_NODE_TRL](../../source/data-model/pp/pp_order_node_trl.md) | `table_without_model` | `model_class` |
| [PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md) | `mandatory_but_nullable` | `columns.Cost.nullable` |
| [PP_ORDER_WORKFLOW_TRL](../../source/data-model/pp/pp_order_workflow_trl.md) | `table_without_model` | `model_class` |
| [PP_PRODUCT_BOMLINE_TRL](../../source/data-model/pp/pp_product_bomline_trl.md) | `table_without_model` | `model_class` |
| [PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md) | `table_without_model` | `model_class` |
| [PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md) | `duplicate_definition` | `columns` |
| [R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md) | `table_without_model` | `model_class` |
| [R_MAILTEXT_TRL](../../source/data-model/r/r_mailtext_trl.md) | `table_without_model` | `model_class` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `model_column_missing` | `columns.C_CostCenter_ID` |
| [R_REQUEST](../../source/data-model/r/r_request.md) | `model_column_missing` | `columns.C_Department_ID` |
| [SSO_PRINCIPALCONFIG](../../source/data-model/sso/sso_principalconfig.md) | `model_column_missing` | `columns.SSO_LoginButtonImage_ID` |
| [S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md) | `mandatory_but_nullable` | `columns.DateExpense.nullable` |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `table_without_model` | `model_class` |
| [T_FACT_ACCT_HISTORY](../../source/data-model/t/t_fact_acct_history.md) | `model_table_missing` | `database_table` |
| [U_BLACKLISTCHEQUE](../../source/data-model/u/u_blacklistcheque.md) | `table_without_model` | `model_class` |
| [W_ADVERTISEMENT](../../source/data-model/w/w_advertisement.md) | `table_without_model` | `model_class` |
| [W_BASKETLINE](../../source/data-model/w/w_basketline.md) | `table_without_model` | `model_class` |
| [W_BASKET](../../source/data-model/w/w_basket.md) | `table_without_model` | `model_class` |
| [W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md) | `table_without_model` | `model_class` |
| [W_CLICK](../../source/data-model/w/w_click.md) | `table_without_model` | `model_class` |
| [W_COUNTERCOUNT](../../source/data-model/w/w_countercount.md) | `table_without_model` | `model_class` |
| [W_COUNTER](../../source/data-model/w/w_counter.md) | `table_without_model` | `model_class` |
| [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) | `table_without_model` | `model_class` |
| [W_MAILMSG_TRL](../../source/data-model/w/w_mailmsg_trl.md) | `table_without_model` | `model_class` |
| [W_STORE](../../source/data-model/w/w_store.md) | `table_without_model` | `model_class` |
| [W_STORE_TRL](../../source/data-model/w/w_store_trl.md) | `table_without_model` | `model_class` |

## Invalid database objects

_None._

## Write behaviour classes

| updates | deletes | tables |
|---|---|---|
| `no_updated_column` | deleted_by_cascade | 1 |
| `no_updated_column` | never_deleted_in_code | 1 |
| `po_only` | deleted_by_app | 27 |
| `po_only` | deleted_by_app, deleted_by_cascade | 22 |
| `po_only` | deleted_by_cascade | 181 |
| `po_only` | never_deleted_in_code | 483 |
| `po_only` | purged | 1 |
| `raw_sql_sets_updated` | deleted_by_app, deleted_by_cascade | 2 |
| `raw_sql_sets_updated` | deleted_by_cascade | 2 |
| `raw_sql_sets_updated` | never_deleted_in_code | 1 |
| `raw_sql_skips_updated` | deleted_by_app | 12 |
| `raw_sql_skips_updated` | deleted_by_app, deleted_by_cascade | 19 |
| `raw_sql_skips_updated` | deleted_by_app, purged | 2 |
| `raw_sql_skips_updated` | deleted_by_cascade | 51 |
| `raw_sql_skips_updated` | never_deleted_in_code | 40 |
| `raw_sql_skips_updated` | purged | 2 |

## Reference integrity

References resolved: **100.0%** (cross-system: —). Module cycles: 22. Unused tables and views: 39 Table. Checked at commit 2026-11-08 15:03 UTC.

| language | reachability |
|---|---|
| `java` | unsupported: no call graph is recovered; iDempiere-style dictionary entry points (`AD_Process`, callouts) need the dictionary rows |
| `javascript` | unsupported: no call graph is recovered, and `package.json` `main` / `exports` are not read |
| `sql` | 83 of 130 routines reachable (63.8%), 0 unreachable, 47 dynamic (36.2%) |

Errors and warnings (22); coverage gaps and other notes are in `ekos check refs`:

kind: `ReferenceCycle` (all 22 rows).

| severity | reference | where | why |
|---|---|---|---|
| warning | `ChartBuilder → MChart` | org.adempiere.base/src/org/adempiere/apps/graph/ChartBuilder.java:69 | 2 JavaTypes depend on each other in a cycle: ChartBuilder → MChart |
| warning | `AnnotationBasedEventManager → SimpleEventHandler` | org.adempiere.base/src/org/adempiere/base/AnnotationBasedEventManager.java:73 | 2 JavaTypes depend on each other in a cycle: AnnotationBasedEventManager → SimpleEventHandler |
| warning | `AbstractExcelExporter → AbstractXLSXExporter → Adempiere → AdempiereDatabase → AdempiereException → AfterLoginEventDelegate → ArchiveEngine → AutoCommitConnectionBroker and 280 more` | org.adempiere.base/src/org/adempiere/impexp/AbstractExcelExporter.java:53 | 288 JavaTypes depend on each other in a cycle: AbstractExcelExporter → AbstractXLSXExporter → Adempiere → AdempiereDatabase → AdempiereException → AfterLoginEventDelegate → ArchiveEngine → AutoCommitConnectionBroker and 280 more |
| warning | `DocActionDelegate → MProjectIssue` | org.adempiere.base/src/org/adempiere/model/DocActionDelegate.java:59 | 2 JavaTypes depend on each other in a cycle: DocActionDelegate → MProjectIssue |
| warning | `IInfoColumn → MInfoColumn` | org.adempiere.base/src/org/adempiere/model/IInfoColumn.java:25 | 2 JavaTypes depend on each other in a cycle: IInfoColumn → MInfoColumn |
| warning | `MRelationType → PORelationException` | org.adempiere.base/src/org/adempiere/model/MRelationType.java:55 | 2 JavaTypes depend on each other in a cycle: MRelationType → PORelationException |
| warning | `MSLACriteria → SLACriteria` | org.adempiere.base/src/org/compiere/model/MSLACriteria.java:40 | 2 JavaTypes depend on each other in a cycle: MSLACriteria → SLACriteria |
| warning | `ConfigurationData → IDatabaseConfig` | org.adempiere.install/src/org/compiere/install/ConfigurationData.java:72 | 2 JavaTypes depend on each other in a cycle: ConfigurationData → IDatabaseConfig |
| warning | `IImportProcessor → ReplicationProcessor` | org.adempiere.replication.server/src/org/adempiere/server/rpl/IImportProcessor.java:40 | 2 JavaTypes depend on each other in a cycle: IImportProcessor → ReplicationProcessor |
| warning | `AddSchedulerCallable → AdempiereServerMgr → ClusterServerMgr → GetAllCallable → GetServerCallable → GetServerCountCallable → GetStartTimeCallable → ReloadCallable and 6 more` | org.adempiere.server/src/main/server/org/idempiere/server/cluster/callable/AddSchedulerCallable.java:39 | 14 JavaTypes depend on each other in a cycle: AddSchedulerCallable → AdempiereServerMgr → ClusterServerMgr → GetAllCallable → GetServerCallable → GetServerCountCallable → GetStartTimeCallable → ReloadCallable and 6 more |
| warning | `GetSystemInfoCallable → SystemInfo` | org.adempiere.server/src/main/server/org/idempiere/server/cluster/callable/GetSystemInfoCallable.java:37 | 2 JavaTypes depend on each other in a cycle: GetSystemInfoCallable → SystemInfo |
| warning | `WProcessParameter → WProcessParameterForm` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/apps/form/WProcessParameter.java:38 | 2 JavaTypes depend on each other in a cycle: WProcessParameter → WProcessParameterForm |
| warning | `WTabEditor → WTabEditorForm` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/apps/form/WTabEditor.java:94 | 2 JavaTypes depend on each other in a cycle: WTabEditor → WTabEditorForm |
| warning | `ListModelTable → WTableModelEvent` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/component/ListModelTable.java:43 | 2 JavaTypes depend on each other in a cycle: ListModelTable → WTableModelEvent |
| warning | `WBinaryEditor → WMediaDialog` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WBinaryEditor.java:39 | 2 JavaTypes depend on each other in a cycle: WBinaryEditor → WMediaDialog |
| warning | `WRecordEditor → WRecordIDDialog` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/editor/WRecordEditor.java:63 | 2 JavaTypes depend on each other in a cycle: WRecordEditor → WRecordIDDialog |
| warning | `InfoProductWindow → InvoiceHistory` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/info/InfoProductWindow.java:79 | 2 JavaTypes depend on each other in a cycle: InfoProductWindow → InvoiceHistory |
| warning | `ADForm → ADTabpanel → ADTreePanel → ADWindow → ADWindowContent → ADWindowToolbar → AEnv → AboutWindow and 172 more` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/panel/ADForm.java:49 | 180 JavaTypes depend on each other in a cycle: ADForm → ADTabpanel → ADTreePanel → ADWindow → ADWindowContent → ADWindowToolbar → AEnv → AboutWindow and 172 more |
| warning | `ChangePasswordPanel → LoginPanel → LoginWindow → PasswordResetPanel → ResetPasswordPanel → RolePanel → ValidateMFAPanel` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/panel/ChangePasswordPanel.java:61 | 7 JavaTypes depend on each other in a cycle: ChangePasswordPanel → LoginPanel → LoginWindow → PasswordResetPanel → ResetPasswordPanel → RolePanel → ValidateMFAPanel |
| warning | `InfoSchedule → WSchedule` | org.adempiere.ui.zk/WEB-INF/src/org/adempiere/webui/window/InfoSchedule.java:76 | 2 JavaTypes depend on each other in a cycle: InfoSchedule → WSchedule |
| warning | `Convert_PostgreSQL → DB_PostgreSQL → TablePartitionService` | org.compiere.db.postgresql.provider/src/org/compiere/dbPort/Convert_PostgreSQL.java:39 | 3 JavaTypes depend on each other in a cycle: Convert_PostgreSQL → DB_PostgreSQL → TablePartitionService |
| warning | `EditorAction → WPrintFormatEditor` | org.idempiere.printformat.editor/src/org/idempiere/printformat/editor/action/EditorAction.java:38 | 2 JavaTypes depend on each other in a cycle: EditorAction → WPrintFormatEditor |
