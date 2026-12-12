---
title: "Source"
order: 30
ekos_generated: true
doc_id: DA-SRC
purpose: "Every source system with its technology, data, connection, refresh, volume and limitations."
owner: "Data Architect"
status: generated
version: 2.719981
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source

Source: **PostgreSQL**, read through Trino catalog `idempiere`. [ER diagram](../source/er-diagram.md) · [Source-to-target mapping](../lineage/source-to-target-mapping.md)

## Tables

| Table | Columns | Primary key | FKs out | Referenced by | Load |
|---|---|---|---|---|---|
| [ADEMPIERE.AD_ALERT](../source/data-model/ad/ad_alert.md) | 18 | AD_ALERT_ID | 1 | 2 | full |
| [ADEMPIERE.AD_ALERTPROCESSOR](../source/data-model/ad/ad_alertprocessor.md) | 19 | AD_ALERTPROCESSOR_ID | 2 | 1 | incremental |
| [ADEMPIERE.AD_ALERTRECIPIENT](../source/data-model/ad/ad_alertrecipient.md) | 12 | AD_ALERTRECIPIENT_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_ALERTRULE](../source/data-model/ad/ad_alertrule.md) | 20 | AD_ALERTRULE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_ARCHIVE](../source/data-model/ad/ad_archive.md) | 20 | AD_ARCHIVE_ID | 4 | 0 | incremental |
| [ADEMPIERE.AD_ATTACHMENT](../source/data-model/ad/ad_attachment.md) | 16 | AD_ATTACHMENT_ID | 2 | 1 | incremental |
| [ADEMPIERE.AD_ATTACHMENTNOTE](../source/data-model/ad/ad_attachmentnote.md) | 13 | AD_ATTACHMENTNOTE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_ATTRIBUTE](../source/data-model/ad/ad_attribute.md) | 32 | AD_ATTRIBUTE_ID | 4 | 1 | incremental |
| [ADEMPIERE.AD_ATTRIBUTE_VALUE](../source/data-model/ad/ad_attribute_value.md) | 6 | AD_ATTRIBUTE_ID, RECORD_ID | 1 | 0 | full |
| [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../source/data-model/ad/ad_authorizationaccount.md) | 22 | AD_AUTHORIZATIONACCOUNT_ID | 2 | 1 | full |
| [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL](../source/data-model/ad/ad_authorizationcredential.md) | 16 | AD_AUTHORIZATIONCREDENTIAL_ID | 1 | 1 | incremental |
| [ADEMPIERE.AD_AUTHORIZATIONPROVIDER](../source/data-model/ad/ad_authorizationprovider.md) | 16 | AD_AUTHORIZATIONPROVIDER_ID | 0 | 2 | incremental |
| [ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV](../source/data-model/ad/ad_authorizationscopeprov.md) | 12 | AD_AUTHORIZATIONSCOPEPROV_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_BROADCASTMESSAGE](../source/data-model/ad/ad_broadcastmessage.md) | 25 | AD_BROADCASTMESSAGE_ID | 3 | 2 | incremental |
| [ADEMPIERE.AD_BROADCASTMESSAGE_TRL](../source/data-model/ad/ad_broadcastmessage_trl.md) | 13 | AD_BROADCASTMESSAGE_ID, AD_LANGUAGE | 6 | 0 | incremental |
| [ADEMPIERE.AD_CHART](../source/data-model/ad/ad_chart.md) | 21 | AD_CHART_ID | 1 | 6 | incremental |
| [ADEMPIERE.AD_CHARTDATASOURCE](../source/data-model/ad/ad_chartdatasource.md) | 22 | AD_CHARTDATASOURCE_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_CHARTDATASOURCE_TRL](../source/data-model/ad/ad_chartdatasource_trl.md) | 12 | AD_CHARTDATASOURCE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_CHART_TRL](../source/data-model/ad/ad_chart_trl.md) | 15 | AD_CHART_ID, AD_LANGUAGE | 6 | 0 | incremental |
| [ADEMPIERE.AD_CLIENT](../source/data-model/ad/ad_client.md) | 42 | AD_CLIENT_ID | 3 | 116 | full |
| [ADEMPIERE.AD_CLIENTINFO](../source/data-model/ad/ad_clientinfo.md) | 37 | AD_CLIENT_ID | 24 | 0 | full |
| [ADEMPIERE.AD_CLIENTSHARE](../source/data-model/ad/ad_clientshare.md) | 13 | AD_CLIENTSHARE_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_COLOR](../source/data-model/ad/ad_color.md) | 26 | AD_COLOR_ID | 1 | 4 | incremental |
| [ADEMPIERE.AD_COLOR_TRL](../source/data-model/ad/ad_color_trl.md) | 12 | AD_COLOR_ID, AD_LANGUAGE | 6 | 0 | incremental |
| [ADEMPIERE.AD_COLUMN](../source/data-model/ad/ad_column.md) | 63 | AD_COLUMN_ID | 14 | 29 | full |
| [ADEMPIERE.AD_COLUMN_ACCESS](../source/data-model/ad/ad_column_access.md) | 13 | AD_ROLE_ID, AD_COLUMN_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_COLUMN_TRL](../source/data-model/ad/ad_column_trl.md) | 13 | AD_COLUMN_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_CTXHELP](../source/data-model/ad/ad_ctxhelp.md) | 19 | AD_CTXHELP_ID | 0 | 9 | incremental |
| [ADEMPIERE.AD_CTXHELPMSG](../source/data-model/ad/ad_ctxhelpmsg.md) | 12 | AD_CTXHELPMSG_ID | 1 | 2 | incremental |
| [ADEMPIERE.AD_CTXHELPMSG_TRL](../source/data-model/ad/ad_ctxhelpmsg_trl.md) | 12 | AD_CTXHELPMSG_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_CTXHELPSUGGESTION](../source/data-model/ad/ad_ctxhelpsuggestion.md) | 21 | AD_CTXHELPSUGGESTION_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_DESKTOP](../source/data-model/ad/ad_desktop.md) | 14 | AD_DESKTOP_ID | 2 | 2 | incremental |
| [ADEMPIERE.AD_DESKTOPWORKBENCH](../source/data-model/ad/ad_desktopworkbench.md) | 12 | AD_DESKTOPWORKBENCH_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_DESKTOP_TRL](../source/data-model/ad/ad_desktop_trl.md) | 14 | AD_DESKTOP_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS](../source/data-model/ad/ad_document_action_access.md) | 11 | AD_ROLE_ID, C_DOCTYPE_ID, AD_REF_LIST_ID | 3 | 0 | full |
| [ADEMPIERE.AD_ELEMENT](../source/data-model/ad/ad_element.md) | 20 | AD_ELEMENT_ID | 1 | 6 | incremental |
| [ADEMPIERE.AD_ELEMENT_TRL](../source/data-model/ad/ad_element_trl.md) | 20 | AD_ELEMENT_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_ENTITYTYPE](../source/data-model/ad/ad_entitytype.md) | 17 | ENTITYTYPE | 0 | 59 | incremental |
| [ADEMPIERE.AD_ERROR](../source/data-model/ad/ad_error.md) | 12 | AD_ERROR_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_FIELD](../source/data-model/ad/ad_field.md) | 60 | AD_FIELD_ID | 14 | 5 | full |
| [ADEMPIERE.AD_FIELDGROUP](../source/data-model/ad/ad_fieldgroup.md) | 13 | AD_FIELDGROUP_ID | 1 | 5 | incremental |
| [ADEMPIERE.AD_FIELDGROUP_TRL](../source/data-model/ad/ad_fieldgroup_trl.md) | 12 | AD_FIELDGROUP_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_FIELDSUGGESTION](../source/data-model/ad/ad_fieldsuggestion.md) | 23 | AD_FIELDSUGGESTION_ID | 4 | 0 | incremental |
| [ADEMPIERE.AD_FIELD_TRL](../source/data-model/ad/ad_field_trl.md) | 15 | AD_FIELD_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_FIND](../source/data-model/ad/ad_find.md) | 15 | AD_FIND_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_FORM](../source/data-model/ad/ad_form.md) | 19 | AD_FORM_ID | 2 | 14 | incremental |
| [ADEMPIERE.AD_FORM_ACCESS](../source/data-model/ad/ad_form_access.md) | 11 | AD_FORM_ID, AD_ROLE_ID | 2 | 0 | full |
| [ADEMPIERE.AD_FORM_TRL](../source/data-model/ad/ad_form_trl.md) | 14 | AD_FORM_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_HOUSEKEEPING](../source/data-model/ad/ad_housekeeping.md) | 22 | AD_HOUSEKEEPING_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_IMAGE](../source/data-model/ad/ad_image.md) | 15 | AD_IMAGE_ID | 2 | 16 | incremental |
| [ADEMPIERE.AD_IMPFORMAT](../source/data-model/ad/ad_impformat.md) | 15 | AD_IMPFORMAT_ID | 1 | 3 | incremental |
| [ADEMPIERE.AD_IMPFORMAT_ROW](../source/data-model/ad/ad_impformat_row.md) | 23 | AD_IMPFORMAT_ROW_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_IMPORTTEMPLATE](../source/data-model/ad/ad_importtemplate.md) | 19 | AD_IMPORTTEMPLATE_ID | 6 | 1 | incremental |
| [ADEMPIERE.AD_IMPORTTEMPLATEACCESS](../source/data-model/ad/ad_importtemplateaccess.md) | 14 | AD_IMPORTTEMPLATEACCESS_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_INDEXCOLUMN](../source/data-model/ad/ad_indexcolumn.md) | 14 | AD_INDEXCOLUMN_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_INFOCOLUMN](../source/data-model/ad/ad_infocolumn.md) | 41 | AD_INFOCOLUMN_ID | 7 | 5 | full |
| [ADEMPIERE.AD_INFOCOLUMN_TRL](../source/data-model/ad/ad_infocolumn_trl.md) | 16 | AD_INFOCOLUMN_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_INFOPROCESS](../source/data-model/ad/ad_infoprocess.md) | 17 | AD_INFOPROCESS_ID | 4 | 0 | incremental |
| [ADEMPIERE.AD_INFORELATED](../source/data-model/ad/ad_inforelated.md) | 19 | AD_INFORELATED_ID | 9 | 1 | incremental |
| [ADEMPIERE.AD_INFOWINDOW](../source/data-model/ad/ad_infowindow.md) | 32 | AD_INFOWINDOW_ID | 6 | 14 | incremental |
| [ADEMPIERE.AD_INFOWINDOW_ACCESS](../source/data-model/ad/ad_infowindow_access.md) | 10 | AD_ROLE_ID, AD_INFOWINDOW_ID | 2 | 0 | full |
| [ADEMPIERE.AD_INFOWINDOW_TRL](../source/data-model/ad/ad_infowindow_trl.md) | 14 | AD_INFOWINDOW_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_ISSUE](../source/data-model/ad/ad_issue.md) | 50 | AD_ISSUE_ID | 9 | 0 | incremental |
| [ADEMPIERE.AD_LABEL](../source/data-model/ad/ad_label.md) | 13 | AD_LABEL_ID | 2 | 2 | incremental |
| [ADEMPIERE.AD_LABELASSIGNMENT](../source/data-model/ad/ad_labelassignment.md) | 14 | AD_LABELASSIGNMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_LABELCATEGORY](../source/data-model/ad/ad_labelcategory.md) | 13 | AD_LABELCATEGORY_ID | 1 | 3 | incremental |
| [ADEMPIERE.AD_LABELCATEGORYTABLE](../source/data-model/ad/ad_labelcategorytable.md) | 12 | AD_LABELCATEGORYTABLE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_LABELCATEGORY_TRL](../source/data-model/ad/ad_labelcategory_trl.md) | 13 | AD_LANGUAGE, AD_LABELCATEGORY_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_LABELPRINTER](../source/data-model/ad/ad_labelprinter.md) | 11 | AD_LABELPRINTER_ID | 0 | 2 | incremental |
| [ADEMPIERE.AD_LABELPRINTERFUNCTION](../source/data-model/ad/ad_labelprinterfunction.md) | 16 | AD_LABELPRINTERFUNCTION_ID | 1 | 1 | incremental |
| [ADEMPIERE.AD_LABEL_TRL](../source/data-model/ad/ad_label_trl.md) | 13 | AD_LANGUAGE, AD_LABEL_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_LANGUAGE](../source/data-model/ad/ad_language.md) | 22 | AD_LANGUAGE | 3 | 86 | incremental |
| [ADEMPIERE.AD_LDAPACCESS](../source/data-model/ad/ad_ldapaccess.md) | 15 | AD_LDAPACCESS_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_LDAPPROCESSOR](../source/data-model/ad/ad_ldapprocessor.md) | 17 | AD_LDAPPROCESSOR_ID | 1 | 1 | incremental |
| [ADEMPIERE.AD_MENU](../source/data-model/ad/ad_menu.md) | 25 | AD_MENU_ID | 10 | 4 | full |
| [ADEMPIERE.AD_MENU_TRL](../source/data-model/ad/ad_menu_trl.md) | 13 | AD_MENU_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_MESSAGE](../source/data-model/ad/ad_message.md) | 14 | AD_MESSAGE_ID | 3 | 9 | full |
| [ADEMPIERE.AD_MESSAGE_TRL](../source/data-model/ad/ad_message_trl.md) | 13 | AD_MESSAGE_ID, AD_LANGUAGE, AD_CLIENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_MIGRATIONSCRIPT](../source/data-model/ad/ad_migrationscript.md) | 21 | AD_MIGRATIONSCRIPT_ID | 0 | 0 | full |
| [ADEMPIERE.AD_MODELGENERATORTEMPLATE](../source/data-model/ad/ad_modelgeneratortemplate.md) | 15 | AD_MODELGENERATORTEMPLATE_ID | 4 | 0 | incremental |
| [ADEMPIERE.AD_MODELVALIDATOR](../source/data-model/ad/ad_modelvalidator.md) | 15 | AD_MODELVALIDATOR_ID | 1 | 1 | incremental |
| [ADEMPIERE.AD_MODIFICATION](../source/data-model/ad/ad_modification.md) | 15 | AD_MODIFICATION_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_NOTE](../source/data-model/ad/ad_note.md) | 20 | AD_NOTE_ID | 5 | 0 | full |
| [ADEMPIERE.AD_ORG](../source/data-model/ad/ad_org.md) | 13 | AD_ORG_ID | 2 | 174 | incremental |
| [ADEMPIERE.AD_ORGINFO](../source/data-model/ad/ad_orginfo.md) | 27 | AD_ORG_ID | 11 | 0 | full |
| [ADEMPIERE.AD_ORGTYPE](../source/data-model/ad/ad_orgtype.md) | 12 | AD_ORGTYPE_ID | 1 | 2 | incremental |
| [ADEMPIERE.AD_PACKAGE_EXP](../source/data-model/ad/ad_package_exp.md) | 23 | AD_PACKAGE_EXP_ID | 0 | 1 | incremental |
| [ADEMPIERE.AD_PACKAGE_EXP_COMMON](../source/data-model/ad/ad_package_exp_common.md) | 32 | AD_PACKAGE_EXP_COMMON_ID | 10 | 0 | incremental |
| [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../source/data-model/ad/ad_package_exp_detail.md) | 44 | AD_PACKAGE_EXP_DETAIL_ID | 18 | 0 | incremental |
| [ADEMPIERE.AD_PACKAGE_IMP](../source/data-model/ad/ad_package_imp.md) | 24 | AD_PACKAGE_IMP_ID | 1 | 1 | full |
| [ADEMPIERE.AD_PACKAGE_IMP_BACKUP](../source/data-model/ad/ad_package_imp_backup.md) | 18 | AD_PACKAGE_IMP_BACKUP_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_PACKAGE_IMP_DETAIL](../source/data-model/ad/ad_package_imp_detail.md) | 22 | AD_PACKAGE_IMP_DETAIL_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_PACKAGE_IMP_INST](../source/data-model/ad/ad_package_imp_inst.md) | 23 | AD_PACKAGE_IMP_INST_ID | 0 | 0 | incremental |
| [ADEMPIERE.AD_PACKAGE_IMP_PROC](../source/data-model/ad/ad_package_imp_proc.md) | 17 | AD_PACKAGE_IMP_PROC_ID | 0 | 1 | incremental |
| [ADEMPIERE.AD_PACKAGE_UUID_MAP](../source/data-model/ad/ad_package_uuid_map.md) | 12 | AD_PACKAGE_UUID_MAP_ID | 1 | 0 | full |
| [ADEMPIERE.AD_PASSWORDRULE](../source/data-model/ad/ad_passwordrule.md) | 27 | AD_PASSWORDRULE_ID | 0 | 1 | incremental |
| [ADEMPIERE.AD_PASSWORD_HISTORY](../source/data-model/ad/ad_password_history.md) | 13 | AD_PASSWORD_HISTORY_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_PINSTANCE](../source/data-model/ad/ad_pinstance.md) | 26 | AD_PINSTANCE_ID | 6 | 3 | full |
| [ADEMPIERE.AD_PINSTANCE_PARA](../source/data-model/ad/ad_pinstance_para.md) | 20 | AD_PINSTANCE_ID, SEQNO | 1 | 0 | incremental |
| [ADEMPIERE.AD_POSTIT](../source/data-model/ad/ad_postit.md) | 13 | AD_POSTIT_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_PREFERENCE](../source/data-model/ad/ad_preference.md) | 17 | AD_PREFERENCE_ID | 7 | 0 | full |
| [ADEMPIERE.AD_PRINTCOLOR](../source/data-model/ad/ad_printcolor.md) | 12 | AD_PRINTCOLOR_ID | 0 | 21 | incremental |
| [ADEMPIERE.AD_PRINTCOLOR_TRL](../source/data-model/ad/ad_printcolor_trl.md) | 12 | AD_LANGUAGE, AD_PRINTCOLOR_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_PRINTFONT](../source/data-model/ad/ad_printfont.md) | 12 | AD_PRINTFONT_ID | 0 | 8 | incremental |
| [ADEMPIERE.AD_PRINTFORM](../source/data-model/ad/ad_printform.md) | 25 | AD_PRINTFORM_ID | 15 | 0 | incremental |
| [ADEMPIERE.AD_PRINTFORMAT](../source/data-model/ad/ad_printformat.md) | 32 | AD_PRINTFORMAT_ID | 9 | 25 | full |
| [ADEMPIERE.AD_PRINTFORMATITEM](../source/data-model/ad/ad_printformatitem.md) | 68 | AD_PRINTFORMATITEM_ID | 7 | 7 | full |
| [ADEMPIERE.AD_PRINTFORMATITEM_TRL](../source/data-model/ad/ad_printformatitem_trl.md) | 14 | AD_PRINTFORMATITEM_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_PRINTFORMAT_TRL](../source/data-model/ad/ad_printformat_trl.md) | 14 | AD_PRINTFORMAT_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_PRINTGRAPH](../source/data-model/ad/ad_printgraph.md) | 19 | AD_PRINTGRAPH_ID | 7 | 1 | incremental |
| [ADEMPIERE.AD_PRINTHEADERFOOTER](../source/data-model/ad/ad_printheaderfooter.md) | 11 | AD_PRINTHEADERFOOTER_ID | 0 | 1 | incremental |
| [ADEMPIERE.AD_PRINTLABEL](../source/data-model/ad/ad_printlabel.md) | 17 | AD_PRINTLABEL_ID | 2 | 1 | incremental |
| [ADEMPIERE.AD_PRINTLABELLINE](../source/data-model/ad/ad_printlabelline.md) | 18 | AD_PRINTLABELLINE_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_PRINTLABELLINE_TRL](../source/data-model/ad/ad_printlabelline_trl.md) | 12 | AD_PRINTLABELLINE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_PRINTPAPER](../source/data-model/ad/ad_printpaper.md) | 22 | AD_PRINTPAPER_ID | 0 | 2 | incremental |
| [ADEMPIERE.AD_PRINTTABLEFORMAT](../source/data-model/ad/ad_printtableformat.md) | 39 | AD_PRINTTABLEFORMAT_ID | 9 | 1 | incremental |
| [ADEMPIERE.AD_PRIVATE_ACCESS](../source/data-model/ad/ad_private_access.md) | 11 | AD_USER_ID, AD_TABLE_ID, RECORD_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_PROCESS](../source/data-model/ad/ad_process.md) | 35 | AD_PROCESS_ID | 6 | 28 | full |
| [ADEMPIERE.AD_PROCESS_ACCESS](../source/data-model/ad/ad_process_access.md) | 11 | AD_PROCESS_ID, AD_ROLE_ID | 4 | 0 | full |
| [ADEMPIERE.AD_PROCESS_DRILLRULE](../source/data-model/ad/ad_process_drillrule.md) | 18 | AD_PROCESS_DRILLRULE_ID | 5 | 2 | incremental |
| [ADEMPIERE.AD_PROCESS_DRILLRULE_PARA](../source/data-model/ad/ad_process_drillrule_para.md) | 13 | AD_PROCESS_DRILLRULE_ID, AD_PROCESS_PARA_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_PROCESS_DRILLRULE_TRL](../source/data-model/ad/ad_process_drillrule_trl.md) | 13 | AD_PROCESS_DRILLRULE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_PROCESS_PARA](../source/data-model/ad/ad_process_para.md) | 40 | AD_PROCESS_PARA_ID | 7 | 8 | full |
| [ADEMPIERE.AD_PROCESS_PARA_TRL](../source/data-model/ad/ad_process_para_trl.md) | 16 | AD_PROCESS_PARA_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_PROCESS_TRL](../source/data-model/ad/ad_process_trl.md) | 14 | AD_PROCESS_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_RECENTITEM](../source/data-model/ad/ad_recentitem.md) | 16 | AD_RECENTITEM_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_RECORD_ACCESS](../source/data-model/ad/ad_record_access.md) | 14 | AD_ROLE_ID, AD_TABLE_ID, RECORD_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_REFERENCE](../source/data-model/ad/ad_reference.md) | 18 | AD_REFERENCE_ID | 4 | 31 | incremental |
| [ADEMPIERE.AD_REFERENCE_TRL](../source/data-model/ad/ad_reference_trl.md) | 14 | AD_REFERENCE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_REF_LIST](../source/data-model/ad/ad_ref_list.md) | 16 | AD_REF_LIST_ID | 4 | 3 | incremental |
| [ADEMPIERE.AD_REF_LIST_TRL](../source/data-model/ad/ad_ref_list_trl.md) | 13 | AD_REF_LIST_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_REF_TABLE](../source/data-model/ad/ad_ref_table.md) | 18 | AD_REFERENCE_ID | 9 | 0 | incremental |
| [ADEMPIERE.AD_REGISTRATION](../source/data-model/ad/ad_registration.md) | 26 | AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_RELATIONTYPE](../source/data-model/ad/ad_relationtype.md) | 18 | AD_RELATIONTYPE_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_REPLICATION](../source/data-model/ad/ad_replication.md) | 24 | AD_REPLICATION_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_REPLICATIONDOCUMENT](../source/data-model/ad/ad_replicationdocument.md) | 14 | AD_REPLICATIONDOCUMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_REPLICATIONSTRATEGY](../source/data-model/ad/ad_replicationstrategy.md) | 15 | AD_REPLICATIONSTRATEGY_ID | 2 | 4 | incremental |
| [ADEMPIERE.AD_REPLICATIONTABLE](../source/data-model/ad/ad_replicationtable.md) | 14 | AD_REPLICATIONTABLE_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_REPLICATION_RUN](../source/data-model/ad/ad_replication_run.md) | 13 | AD_REPLICATION_RUN_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_REPORTVIEW](../source/data-model/ad/ad_reportview.md) | 15 | AD_REPORTVIEW_ID | 2 | 7 | incremental |
| [ADEMPIERE.AD_REPORTVIEW_COL](../source/data-model/ad/ad_reportview_col.md) | 13 | AD_REPORTVIEW_COL_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_REPORTVIEW_COLUMN](../source/data-model/ad/ad_reportview_column.md) | 10 | AD_COLUMN_ID, AD_REPORTVIEW_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_ROLE](../source/data-model/ad/ad_role.md) | 56 | AD_ROLE_ID | 6 | 41 | incremental |
| [ADEMPIERE.AD_ROLE_INCLUDED](../source/data-model/ad/ad_role_included.md) | 11 | AD_ROLE_ID, INCLUDED_ROLE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_ROLE_ORGACCESS](../source/data-model/ad/ad_role_orgaccess.md) | 10 | AD_ROLE_ID, AD_ORG_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_RULE](../source/data-model/ad/ad_rule.md) | 18 | AD_RULE_ID | 1 | 5 | incremental |
| [ADEMPIERE.AD_SCHEDULE](../source/data-model/ad/ad_schedule.md) | 20 | AD_SCHEDULE_ID | 0 | 5 | incremental |
| [ADEMPIERE.AD_SCHEDULER](../source/data-model/ad/ad_scheduler.md) | 30 | AD_SCHEDULER_ID | 6 | 2 | incremental |
| [ADEMPIERE.AD_SCHEDULERRECIPIENT](../source/data-model/ad/ad_schedulerrecipient.md) | 15 | AD_SCHEDULERRECIPIENT_ID | 4 | 0 | incremental |
| [ADEMPIERE.AD_SCHEDULER_PARA](../source/data-model/ad/ad_scheduler_para.md) | 13 | AD_SCHEDULER_ID, AD_PROCESS_PARA_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_SEARCHDEFINITION](../source/data-model/ad/ad_searchdefinition.md) | 23 | AD_SEARCHDEFINITION_ID | 7 | 0 | incremental |
| [ADEMPIERE.AD_SEQUENCE](../source/data-model/ad/ad_sequence.md) | 27 | AD_SEQUENCE_ID | 2 | 6 | full |
| [ADEMPIERE.AD_SEQUENCE_AUDIT](../source/data-model/ad/ad_sequence_audit.md) | 12 | AD_SEQUENCE_ID, DOCUMENTNO | 4 | 0 | incremental |
| [ADEMPIERE.AD_SEQUENCE_NO](../source/data-model/ad/ad_sequence_no.md) | 11 | AD_SEQUENCE_ID, CALENDARYEARMONTH, AD_ORG_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_SESSION](../source/data-model/ad/ad_session.md) | 17 | AD_SESSION_ID | 1 | 3 | full |
| [ADEMPIERE.AD_SMTP](../source/data-model/ad/ad_smtp.md) | 18 | AD_SMTP_ID | 0 | 0 | incremental |
| [ADEMPIERE.AD_STATUSLINE](../source/data-model/ad/ad_statusline.md) | 14 | AD_STATUSLINE_ID | 7 | 2 | incremental |
| [ADEMPIERE.AD_STATUSLINEUSEDIN](../source/data-model/ad/ad_statuslineusedin.md) | 17 | AD_STATUSLINEUSEDIN_ID | 10 | 0 | incremental |
| [ADEMPIERE.AD_STORAGEPROVIDER](../source/data-model/ad/ad_storageprovider.md) | 16 | AD_STORAGEPROVIDER_ID | 0 | 6 | incremental |
| [ADEMPIERE.AD_STYLE](../source/data-model/ad/ad_style.md) | 13 | AD_STYLE_ID | 1 | 12 | incremental |
| [ADEMPIERE.AD_STYLELINE](../source/data-model/ad/ad_styleline.md) | 15 | AD_STYLELINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_SYSCONFIG](../source/data-model/ad/ad_sysconfig.md) | 14 | AD_SYSCONFIG_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_SYSTEM](../source/data-model/ad/ad_system.md) | 43 | AD_SYSTEM_ID, AD_CLIENT_ID | 0 | 1 | full |
| [ADEMPIERE.AD_TAB](../source/data-model/ad/ad_tab.md) | 47 | AD_TAB_ID | 13 | 14 | incremental |
| [ADEMPIERE.AD_TABLE](../source/data-model/ad/ad_table.md) | 35 | AD_TABLE_ID | 6 | 70 | full |
| [ADEMPIERE.AD_TABLEINDEX](../source/data-model/ad/ad_tableindex.md) | 20 | AD_TABLEINDEX_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_TABLEPARTITION](../source/data-model/ad/ad_tablepartition.md) | 16 | AD_TABLEPARTITION_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_TABLEVALRULE](../source/data-model/ad/ad_tablevalrule.md) | 13 | ⚠️ none | 7 | 0 | full |
| [ADEMPIERE.AD_TABLE_ACCESS](../source/data-model/ad/ad_table_access.md) | 15 | AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE | 4 | 0 | incremental |
| [ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR](../source/data-model/ad/ad_table_scriptvalidator.md) | 13 | AD_TABLE_SCRIPTVALIDATOR_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_TABLE_TRL](../source/data-model/ad/ad_table_trl.md) | 12 | AD_TABLE_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_TAB_CUSTOMIZATION](../source/data-model/ad/ad_tab_customization.md) | 15 | AD_TAB_CUSTOMIZATION_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_TAB_TRL](../source/data-model/ad/ad_tab_trl.md) | 15 | AD_TAB_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_TASK](../source/data-model/ad/ad_task.md) | 17 | AD_TASK_ID | 4 | 9 | incremental |
| [ADEMPIERE.AD_TASKINSTANCE](../source/data-model/ad/ad_taskinstance.md) | 10 | AD_TASKINSTANCE_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_TASK_ACCESS](../source/data-model/ad/ad_task_access.md) | 11 | AD_TASK_ID, AD_ROLE_ID | 4 | 0 | incremental |
| [ADEMPIERE.AD_TASK_TRL](../source/data-model/ad/ad_task_trl.md) | 14 | AD_TASK_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_TOOLBARBUTTON](../source/data-model/ad/ad_toolbarbutton.md) | 28 | AD_TOOLBARBUTTON_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT](../source/data-model/ad/ad_toolbarbuttonrestrict.md) | 16 | AD_TOOLBARBUTTONRESTRICT_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_TREE](../source/data-model/ad/ad_tree.md) | 20 | AD_TREE_ID | 2 | 36 | incremental |
| [ADEMPIERE.AD_TREEBAR](../source/data-model/ad/ad_treebar.md) | 13 | AD_TREE_ID, AD_USER_ID, NODE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_TREENODE](../source/data-model/ad/ad_treenode.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | full |
| [ADEMPIERE.AD_TREENODEBP](../source/data-model/ad/ad_treenodebp.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODECMC](../source/data-model/ad/ad_treenodecmc.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODECMM](../source/data-model/ad/ad_treenodecmm.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODECMS](../source/data-model/ad/ad_treenodecms.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODECMT](../source/data-model/ad/ad_treenodecmt.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODEMM](../source/data-model/ad/ad_treenodemm.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | full |
| [ADEMPIERE.AD_TREENODEPR](../source/data-model/ad/ad_treenodepr.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODEU1](../source/data-model/ad/ad_treenodeu1.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODEU2](../source/data-model/ad/ad_treenodeu2.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODEU3](../source/data-model/ad/ad_treenodeu3.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREENODEU4](../source/data-model/ad/ad_treenodeu4.md) | 12 | AD_TREE_ID, NODE_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_TREE_FAVORITE](../source/data-model/ad/ad_tree_favorite.md) | 10 | AD_TREE_FAVORITE_ID | 1 | 1 | incremental |
| [ADEMPIERE.AD_TREE_FAVORITE_NODE](../source/data-model/ad/ad_tree_favorite_node.md) | 18 | AD_TREE_FAVORITE_NODE_ID | 3 | 1 | full |
| [ADEMPIERE.AD_USER](../source/data-model/ad/ad_user.md) | 69 | AD_USER_ID | 14 | 235 | full |
| [ADEMPIERE.AD_USERBPACCESS](../source/data-model/ad/ad_userbpaccess.md) | 13 | AD_USERBPACCESS_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_USERDEF_FIELD](../source/data-model/ad/ad_userdef_field.md) | 47 | AD_USERDEF_FIELD_ID | 11 | 0 | incremental |
| [ADEMPIERE.AD_USERDEF_INFO](../source/data-model/ad/ad_userdef_info.md) | 21 | AD_USERDEF_INFO_ID | 6 | 2 | incremental |
| [ADEMPIERE.AD_USERDEF_INFO_COLUMN](../source/data-model/ad/ad_userdef_info_column.md) | 32 | AD_USERDEF_INFO_COLUMN_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_USERDEF_INFO_RELATED](../source/data-model/ad/ad_userdef_info_related.md) | 16 | AD_USERDEF_INFO_RELATED_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_USERDEF_PROC](../source/data-model/ad/ad_userdef_proc.md) | 17 | AD_USERDEF_PROC_ID | 4 | 1 | incremental |
| [ADEMPIERE.AD_USERDEF_PROC_PARAMETER](../source/data-model/ad/ad_userdef_proc_parameter.md) | 32 | AD_USERDEF_PROC_PARAMETER_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_USERDEF_TAB](../source/data-model/ad/ad_userdef_tab.md) | 27 | AD_USERDEF_TAB_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_USERDEF_THEME](../source/data-model/ad/ad_userdef_theme.md) | 15 | AD_USERDEF_THEME_ID | 6 | 1 | incremental |
| [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../source/data-model/ad/ad_userdef_theme_detail.md) | 12 | AD_USERDEF_THEME_DETAIL_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_USERDEF_WIN](../source/data-model/ad/ad_userdef_win.md) | 19 | AD_USERDEF_WIN_ID | 4 | 1 | incremental |
| [ADEMPIERE.AD_USERMAIL](../source/data-model/ad/ad_usermail.md) | 21 | AD_USERMAIL_ID | 3 | 0 | incremental |
| [ADEMPIERE.AD_USERPREFERENCE](../source/data-model/ad/ad_userpreference.md) | 21 | AD_USERPREFERENCE_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_USERQUERY](../source/data-model/ad/ad_userquery.md) | 18 | AD_USERQUERY_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_USER_ORGACCESS](../source/data-model/ad/ad_user_orgaccess.md) | 10 | AD_USER_ID, AD_ORG_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_USER_ROLES](../source/data-model/ad/ad_user_roles.md) | 10 | AD_ROLE_ID, AD_USER_ID | 4 | 0 | full |
| [ADEMPIERE.AD_USER_SUBSTITUTE](../source/data-model/ad/ad_user_substitute.md) | 15 | AD_USER_SUBSTITUTE_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_VAL_RULE](../source/data-model/ad/ad_val_rule.md) | 14 | AD_VAL_RULE_ID | 3 | 14 | incremental |
| [ADEMPIERE.AD_VERIFYMIGRATION](../source/data-model/ad/ad_verifymigration.md) | 21 | AD_VERIFYMIGRATION_ID | 7 | 0 | incremental |
| [ADEMPIERE.AD_VIEWCOLUMN](../source/data-model/ad/ad_viewcolumn.md) | 17 | AD_VIEWCOLUMN_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_VIEWCOMPONENT](../source/data-model/ad/ad_viewcomponent.md) | 21 | AD_VIEWCOMPONENT_ID | 3 | 1 | incremental |
| [ADEMPIERE.AD_WF_ACTIVITY](../source/data-model/ad/ad_wf_activity.md) | 25 | AD_WF_ACTIVITY_ID | 7 | 3 | incremental |
| [ADEMPIERE.AD_WF_ACTIVITYAPPROVER](../source/data-model/ad/ad_wf_activityapprover.md) | 11 | AD_WF_ACTIVITYAPPROVER_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_WF_ACTIVITYRESULT](../source/data-model/ad/ad_wf_activityresult.md) | 14 | AD_WF_ACTIVITYRESULT_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_WF_BLOCK](../source/data-model/ad/ad_wf_block.md) | 12 | AD_WF_BLOCK_ID | 1 | 2 | incremental |
| [ADEMPIERE.AD_WF_EVENTAUDIT](../source/data-model/ad/ad_wf_eventaudit.md) | 23 | AD_WF_EVENTAUDIT_ID | 5 | 0 | incremental |
| [ADEMPIERE.AD_WF_NEXTCONDITION](../source/data-model/ad/ad_wf_nextcondition.md) | 18 | AD_WF_NEXTCONDITION_ID | 3 | 0 | full |
| [ADEMPIERE.AD_WF_NODE](../source/data-model/ad/ad_wf_node.md) | 63 | AD_WF_NODE_ID | 18 | 15 | full |
| [ADEMPIERE.AD_WF_NODENEXT](../source/data-model/ad/ad_wf_nodenext.md) | 16 | AD_WF_NODENEXT_ID | 5 | 1 | full |
| [ADEMPIERE.AD_WF_NODE_PARA](../source/data-model/ad/ad_wf_node_para.md) | 15 | AD_WF_NODE_PARA_ID | 3 | 0 | full |
| [ADEMPIERE.AD_WF_NODE_TRL](../source/data-model/ad/ad_wf_node_trl.md) | 14 | AD_LANGUAGE, AD_WF_NODE_ID | 2 | 0 | full |
| [ADEMPIERE.AD_WF_PROCESS](../source/data-model/ad/ad_wf_process.md) | 20 | AD_WF_PROCESS_ID | 8 | 4 | incremental |
| [ADEMPIERE.AD_WF_PROCESSDATA](../source/data-model/ad/ad_wf_processdata.md) | 12 | AD_WF_PROCESSDATA_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_WF_RESPONSIBLE](../source/data-model/ad/ad_wf_responsible.md) | 15 | AD_WF_RESPONSIBLE_ID | 4 | 7 | incremental |
| [ADEMPIERE.AD_WINDOW](../source/data-model/ad/ad_window.md) | 24 | AD_WINDOW_ID | 5 | 32 | incremental |
| [ADEMPIERE.AD_WINDOW_ACCESS](../source/data-model/ad/ad_window_access.md) | 11 | AD_WINDOW_ID, AD_ROLE_ID | 4 | 0 | full |
| [ADEMPIERE.AD_WINDOW_TRL](../source/data-model/ad/ad_window_trl.md) | 14 | AD_WINDOW_ID, AD_LANGUAGE | 2 | 0 | full |
| [ADEMPIERE.AD_WIZARDPROCESS](../source/data-model/ad/ad_wizardprocess.md) | 13 | AD_WIZARDPROCESS_ID | 2 | 0 | incremental |
| [ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION](../source/data-model/ad/ad_wlistbox_customization.md) | 12 | AD_WLISTBOX_CUSTOMIZATION_ID | 1 | 0 | incremental |
| [ADEMPIERE.AD_WORKBENCH](../source/data-model/ad/ad_workbench.md) | 16 | AD_WORKBENCH_ID | 4 | 6 | incremental |
| [ADEMPIERE.AD_WORKBENCHWINDOW](../source/data-model/ad/ad_workbenchwindow.md) | 17 | AD_WORKBENCHWINDOW_ID | 6 | 0 | incremental |
| [ADEMPIERE.AD_WORKBENCH_TRL](../source/data-model/ad/ad_workbench_trl.md) | 14 | AD_WORKBENCH_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_WORKFLOW](../source/data-model/ad/ad_workflow.md) | 48 | AD_WORKFLOW_ID | 9 | 21 | full |
| [ADEMPIERE.AD_WORKFLOWPROCESSOR](../source/data-model/ad/ad_workflowprocessor.md) | 22 | AD_WORKFLOWPROCESSOR_ID | 2 | 2 | incremental |
| [ADEMPIERE.AD_WORKFLOW_ACCESS](../source/data-model/ad/ad_workflow_access.md) | 11 | AD_WORKFLOW_ID, AD_ROLE_ID | 4 | 0 | full |
| [ADEMPIERE.AD_WORKFLOW_TRL](../source/data-model/ad/ad_workflow_trl.md) | 14 | AD_WORKFLOW_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.AD_ZOOMCONDITION](../source/data-model/ad/ad_zoomcondition.md) | 17 | AD_ZOOMCONDITION_ID | 3 | 0 | incremental |
| [ADEMPIERE.ASP_CLIENTEXCEPTION](../source/data-model/asp/asp_clientexception.md) | 19 | ASP_CLIENTEXCEPTION_ID | 9 | 0 | incremental |
| [ADEMPIERE.ASP_CLIENTLEVEL](../source/data-model/asp/asp_clientlevel.md) | 12 | ASP_CLIENTLEVEL_ID | 2 | 0 | incremental |
| [ADEMPIERE.ASP_FIELD](../source/data-model/asp/asp_field.md) | 12 | ASP_FIELD_ID | 2 | 0 | incremental |
| [ADEMPIERE.ASP_FORM](../source/data-model/asp/asp_form.md) | 12 | ASP_FORM_ID | 2 | 0 | incremental |
| [ADEMPIERE.ASP_LEVEL](../source/data-model/asp/asp_level.md) | 15 | ASP_LEVEL_ID | 1 | 7 | incremental |
| [ADEMPIERE.ASP_MODULE](../source/data-model/asp/asp_module.md) | 13 | ASP_MODULE_ID | 0 | 2 | incremental |
| [ADEMPIERE.ASP_PROCESS](../source/data-model/asp/asp_process.md) | 12 | ASP_PROCESS_ID | 2 | 1 | incremental |
| [ADEMPIERE.ASP_PROCESS_PARA](../source/data-model/asp/asp_process_para.md) | 12 | ASP_PROCESS_PARA_ID | 2 | 0 | incremental |
| [ADEMPIERE.ASP_REF_LIST](../source/data-model/asp/asp_ref_list.md) | 13 | ASP_REF_LIST_ID | 3 | 0 | incremental |
| [ADEMPIERE.ASP_TAB](../source/data-model/asp/asp_tab.md) | 14 | ASP_TAB_ID | 2 | 1 | incremental |
| [ADEMPIERE.ASP_TASK](../source/data-model/asp/asp_task.md) | 12 | ASP_TASK_ID | 2 | 0 | incremental |
| [ADEMPIERE.ASP_WINDOW](../source/data-model/asp/asp_window.md) | 12 | ASP_WINDOW_ID | 2 | 1 | incremental |
| [ADEMPIERE.ASP_WORKFLOW](../source/data-model/asp/asp_workflow.md) | 12 | ASP_WORKFLOW_ID | 2 | 0 | incremental |
| [ADEMPIERE.A_ASSET](../source/data-model/a/a_asset.md) | 69 | A_ASSET_ID | 16 | 34 | incremental |
| [ADEMPIERE.A_ASSET_ACCT](../source/data-model/a/a_asset_acct.md) | 50 | A_ASSET_ACCT_ID | 21 | 0 | incremental |
| [ADEMPIERE.A_ASSET_ADDITION](../source/data-model/a/a_asset_addition.md) | 52 | A_ASSET_ADDITION_ID | 15 | 2 | incremental |
| [ADEMPIERE.A_ASSET_CHANGE](../source/data-model/a/a_asset_change.md) | 79 | A_ASSET_CHANGE_ID | 16 | 1 | incremental |
| [ADEMPIERE.A_ASSET_CHANGE_AMT](../source/data-model/a/a_asset_change_amt.md) | 13 | A_ASSET_CHANGE_ID, C_ACCTSCHEMA_ID | 2 | 0 | incremental |
| [ADEMPIERE.A_ASSET_CLASS](../source/data-model/a/a_asset_class.md) | 20 | A_ASSET_CLASS_ID | 0 | 2 | incremental |
| [ADEMPIERE.A_ASSET_DELIVERY](../source/data-model/a/a_asset_delivery.md) | 25 | A_ASSET_DELIVERY_ID | 4 | 0 | incremental |
| [ADEMPIERE.A_ASSET_DISPOSED](../source/data-model/a/a_asset_disposed.md) | 39 | A_ASSET_DISPOSED_ID | 6 | 1 | incremental |
| [ADEMPIERE.A_ASSET_GROUP](../source/data-model/a/a_asset_group.md) | 21 | A_ASSET_GROUP_ID | 2 | 6 | incremental |
| [ADEMPIERE.A_ASSET_GROUP_ACCT](../source/data-model/a/a_asset_group_acct.md) | 53 | A_ASSET_GROUP_ACCT_ID | 20 | 0 | incremental |
| [ADEMPIERE.A_ASSET_GROUP_TRL](../source/data-model/a/a_asset_group_trl.md) | 14 | A_ASSET_GROUP_ID, AD_LANGUAGE | 6 | 0 | incremental |
| [ADEMPIERE.A_ASSET_INFO_FIN](../source/data-model/a/a_asset_info_fin.md) | 22 | A_ASSET_INFO_FIN_ID | 2 | 0 | incremental |
| [ADEMPIERE.A_ASSET_INFO_INS](../source/data-model/a/a_asset_info_ins.md) | 17 | A_ASSET_INFO_INS_ID | 0 | 0 | incremental |
| [ADEMPIERE.A_ASSET_INFO_LIC](../source/data-model/a/a_asset_info_lic.md) | 17 | A_ASSET_INFO_LIC_ID | 1 | 0 | incremental |
| [ADEMPIERE.A_ASSET_INFO_OTH](../source/data-model/a/a_asset_info_oth.md) | 26 | AD_CLIENT_ID | 0 | 0 | incremental |
| [ADEMPIERE.A_ASSET_INFO_TAX](../source/data-model/a/a_asset_info_tax.md) | 16 | A_ASSET_INFO_TAX_ID | 0 | 0 | incremental |
| [ADEMPIERE.A_ASSET_PRODUCT](../source/data-model/a/a_asset_product.md) | 15 | A_ASSET_PRODUCT_ID | 4 | 0 | incremental |
| [ADEMPIERE.A_ASSET_RETIREMENT](../source/data-model/a/a_asset_retirement.md) | 13 | A_ASSET_RETIREMENT_ID | 2 | 1 | incremental |
| [ADEMPIERE.A_ASSET_REVAL](../source/data-model/a/a_asset_reval.md) | 24 | A_ASSET_REVAL_ID | 1 | 0 | incremental |
| [ADEMPIERE.A_ASSET_REVAL_ENTRY](../source/data-model/a/a_asset_reval_entry.md) | 26 | A_ASSET_REVAL_ENTRY_ID | 5 | 0 | incremental |
| [ADEMPIERE.A_ASSET_REVAL_INDEX](../source/data-model/a/a_asset_reval_index.md) | 13 | A_ASSET_REVAL_INDEX_ID | 0 | 0 | incremental |
| [ADEMPIERE.A_ASSET_SPLIT](../source/data-model/a/a_asset_split.md) | 26 | A_ASSET_SPLIT_ID | 2 | 0 | incremental |
| [ADEMPIERE.A_ASSET_SPREAD](../source/data-model/a/a_asset_spread.md) | 25 | A_ASSET_SPREAD_ID | 0 | 1 | incremental |
| [ADEMPIERE.A_ASSET_TRANSFER](../source/data-model/a/a_asset_transfer.md) | 52 | A_ASSET_TRANSFER_ID | 13 | 0 | incremental |
| [ADEMPIERE.A_ASSET_TYPE](../source/data-model/a/a_asset_type.md) | 15 | A_ASSET_TYPE_ID | 0 | 2 | incremental |
| [ADEMPIERE.A_ASSET_USE](../source/data-model/a/a_asset_use.md) | 13 | A_ASSET_USE_ID | 1 | 0 | incremental |
| [ADEMPIERE.A_DEPRECIATION](../source/data-model/a/a_depreciation.md) | 15 | A_DEPRECIATION_ID | 0 | 4 | incremental |
| [ADEMPIERE.A_DEPRECIATION_BUILD](../source/data-model/a/a_depreciation_build.md) | 18 | A_DEPRECIATION_BUILD_ID | 3 | 0 | incremental |
| [ADEMPIERE.A_DEPRECIATION_CONVENTION](../source/data-model/a/a_depreciation_convention.md) | 15 | A_DEPRECIATION_CONVENTION_ID | 0 | 4 | incremental |
| [ADEMPIERE.A_DEPRECIATION_ENTRY](../source/data-model/a/a_depreciation_entry.md) | 27 | A_DEPRECIATION_ENTRY_ID | 5 | 1 | incremental |
| [ADEMPIERE.A_DEPRECIATION_EXP](../source/data-model/a/a_depreciation_exp.md) | 38 | A_DEPRECIATION_EXP_ID | 8 | 0 | full |
| [ADEMPIERE.A_DEPRECIATION_FORECAST](../source/data-model/a/a_depreciation_forecast.md) | 15 | A_DEPRECIATION_FORECAST_ID | 2 | 0 | incremental |
| [ADEMPIERE.A_DEPRECIATION_METHOD](../source/data-model/a/a_depreciation_method.md) | 14 | A_DEPRECIATION_METHOD_ID | 0 | 4 | incremental |
| [ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL](../source/data-model/a/a_depreciation_table_detail.md) | 14 | A_DEPRECIATION_TABLE_DETAIL_ID | 0 | 0 | incremental |
| [ADEMPIERE.A_DEPRECIATION_TABLE_HEADER](../source/data-model/a/a_depreciation_table_header.md) | 14 | A_DEPRECIATION_TABLE_HEADER_ID | 0 | 3 | incremental |
| [ADEMPIERE.A_DEPRECIATION_WORKFILE](../source/data-model/a/a_depreciation_workfile.md) | 45 | A_DEPRECIATION_WORKFILE_ID | 3 | 0 | full |
| [ADEMPIERE.A_FUNDINGMODE](../source/data-model/a/a_fundingmode.md) | 12 | A_FUNDINGMODE_ID | 0 | 2 | incremental |
| [ADEMPIERE.A_FUNDINGMODE_ACCT](../source/data-model/a/a_fundingmode_acct.md) | 11 | ⚠️ none | 3 | 0 | full |
| [ADEMPIERE.A_REGISTRATION](../source/data-model/a/a_registration.md) | 24 | A_REGISTRATION_ID | 4 | 1 | incremental |
| [ADEMPIERE.A_REGISTRATIONATTRIBUTE](../source/data-model/a/a_registrationattribute.md) | 16 | A_REGISTRATIONATTRIBUTE_ID | 2 | 2 | incremental |
| [ADEMPIERE.A_REGISTRATIONPRODUCT](../source/data-model/a/a_registrationproduct.md) | 11 | A_REGISTRATIONATTRIBUTE_ID, M_PRODUCT_ID | 2 | 0 | incremental |
| [ADEMPIERE.A_REGISTRATIONVALUE](../source/data-model/a/a_registrationvalue.md) | 12 | A_REGISTRATION_ID, A_REGISTRATIONATTRIBUTE_ID | 2 | 0 | incremental |
| [ADEMPIERE.B_BID](../source/data-model/b/b_bid.md) | 16 | B_BID_ID | 4 | 0 | incremental |
| [ADEMPIERE.B_BIDCOMMENT](../source/data-model/b/b_bidcomment.md) | 12 | B_TOPIC_ID, B_BIDCOMMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.B_BUYER](../source/data-model/b/b_buyer.md) | 12 | AD_USER_ID | 1 | 2 | incremental |
| [ADEMPIERE.B_BUYERFUNDS](../source/data-model/b/b_buyerfunds.md) | 14 | B_BUYERFUNDS_ID | 4 | 1 | incremental |
| [ADEMPIERE.B_OFFER](../source/data-model/b/b_offer.md) | 16 | B_OFFER_ID | 4 | 0 | incremental |
| [ADEMPIERE.B_SELLER](../source/data-model/b/b_seller.md) | 13 | AD_USER_ID | 1 | 2 | incremental |
| [ADEMPIERE.B_SELLERFUNDS](../source/data-model/b/b_sellerfunds.md) | 14 | B_SELLERFUNDS_ID | 4 | 1 | incremental |
| [ADEMPIERE.B_TOPIC](../source/data-model/b/b_topic.md) | 22 | B_TOPIC_ID | 2 | 3 | incremental |
| [ADEMPIERE.B_TOPICCATEGORY](../source/data-model/b/b_topiccategory.md) | 12 | B_TOPICCATEGORY_ID | 1 | 1 | incremental |
| [ADEMPIERE.B_TOPICTYPE](../source/data-model/b/b_topictype.md) | 16 | B_TOPICTYPE_ID | 3 | 2 | incremental |
| [ADEMPIERE.CM_ACCESSCONTAINER](../source/data-model/cm/cm_accesscontainer.md) | 10 | CM_ACCESSPROFILE_ID, CM_CONTAINER_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_ACCESSLISTBPGROUP](../source/data-model/cm/cm_accesslistbpgroup.md) | 10 | CM_ACCESSPROFILE_ID, C_BP_GROUP_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_ACCESSLISTROLE](../source/data-model/cm/cm_accesslistrole.md) | 10 | CM_ACCESSPROFILE_ID, AD_ROLE_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_ACCESSMEDIA](../source/data-model/cm/cm_accessmedia.md) | 10 | CM_MEDIA_ID, CM_ACCESSPROFILE_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_ACCESSNEWSCHANNEL](../source/data-model/cm/cm_accessnewschannel.md) | 10 | CM_ACCESSPROFILE_ID, CM_NEWSCHANNEL_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_ACCESSPROFILE](../source/data-model/cm/cm_accessprofile.md) | 13 | CM_ACCESSPROFILE_ID | 0 | 6 | incremental |
| [ADEMPIERE.CM_ACCESSSTAGE](../source/data-model/cm/cm_accessstage.md) | 10 | CM_ACCESSPROFILE_ID, CM_CSTAGE_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_AD](../source/data-model/cm/cm_ad.md) | 26 | CM_AD_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_AD_CAT](../source/data-model/cm/cm_ad_cat.md) | 13 | CM_AD_CAT_ID | 1 | 2 | incremental |
| [ADEMPIERE.CM_BROADCASTSERVER](../source/data-model/cm/cm_broadcastserver.md) | 15 | CM_BROADCASTSERVER_ID | 1 | 0 | incremental |
| [ADEMPIERE.CM_CHAT](../source/data-model/cm/cm_chat.md) | 16 | CM_CHAT_ID | 2 | 2 | incremental |
| [ADEMPIERE.CM_CHATENTRY](../source/data-model/cm/cm_chatentry.md) | 18 | CM_CHATENTRY_ID | 4 | 2 | incremental |
| [ADEMPIERE.CM_CHATTYPE](../source/data-model/cm/cm_chattype.md) | 13 | CM_CHATTYPE_ID | 1 | 2 | incremental |
| [ADEMPIERE.CM_CHATTYPEUPDATE](../source/data-model/cm/cm_chattypeupdate.md) | 11 | CM_CHATTYPE_ID, AD_USER_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_CHATUPDATE](../source/data-model/cm/cm_chatupdate.md) | 11 | CM_CHAT_ID, AD_USER_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_CONTAINER](../source/data-model/cm/cm_container.md) | 35 | CM_CONTAINER_ID | 3 | 7 | incremental |
| [ADEMPIERE.CM_CONTAINERTTABLE](../source/data-model/cm/cm_containerttable.md) | 16 | CM_CONTAINERTTABLE_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_CONTAINER_ELEMENT](../source/data-model/cm/cm_container_element.md) | 15 | CM_CONTAINER_ELEMENT_ID | 1 | 1 | incremental |
| [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL](../source/data-model/cm/cm_container_element_trl.md) | 15 | CM_CONTAINER_ELEMENT_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.CM_CONTAINER_TRL](../source/data-model/cm/cm_container_trl.md) | 17 | CM_CONTAINER_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.CM_CONTAINER_URL](../source/data-model/cm/cm_container_url.md) | 13 | CM_CONTAINER_URL_ID | 1 | 0 | incremental |
| [ADEMPIERE.CM_CSTAGE](../source/data-model/cm/cm_cstage.md) | 37 | CM_CSTAGE_ID | 3 | 5 | incremental |
| [ADEMPIERE.CM_CSTAGETTABLE](../source/data-model/cm/cm_cstagettable.md) | 16 | CM_CSTAGETTABLE_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_CSTAGE_ELEMENT](../source/data-model/cm/cm_cstage_element.md) | 15 | CM_CSTAGE_ELEMENT_ID | 1 | 1 | incremental |
| [ADEMPIERE.CM_CSTAGE_ELEMENT_TRL](../source/data-model/cm/cm_cstage_element_trl.md) | 15 | CM_CSTAGE_ELEMENT_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.CM_CSTAGE_TRL](../source/data-model/cm/cm_cstage_trl.md) | 17 | CM_CSTAGE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.CM_MEDIA](../source/data-model/cm/cm_media.md) | 18 | CM_MEDIA_ID | 2 | 3 | incremental |
| [ADEMPIERE.CM_MEDIADEPLOY](../source/data-model/cm/cm_mediadeploy.md) | 14 | CM_MEDIADEPLOY_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_MEDIA_SERVER](../source/data-model/cm/cm_media_server.md) | 19 | CM_MEDIA_SERVER_ID | 1 | 1 | incremental |
| [ADEMPIERE.CM_NEWSCHANNEL](../source/data-model/cm/cm_newschannel.md) | 15 | CM_NEWSCHANNEL_ID | 2 | 2 | incremental |
| [ADEMPIERE.CM_NEWSITEM](../source/data-model/cm/cm_newsitem.md) | 16 | CM_NEWSITEM_ID | 1 | 0 | incremental |
| [ADEMPIERE.CM_TEMPLATE](../source/data-model/cm/cm_template.md) | 22 | CM_TEMPLATE_ID | 1 | 4 | incremental |
| [ADEMPIERE.CM_TEMPLATETABLE](../source/data-model/cm/cm_templatetable.md) | 15 | CM_TEMPLATETABLE_ID | 2 | 2 | incremental |
| [ADEMPIERE.CM_TEMPLATE_AD_CAT](../source/data-model/cm/cm_template_ad_cat.md) | 12 | CM_AD_CAT_ID, CM_TEMPLATE_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_WEBPROJECT](../source/data-model/cm/cm_webproject.md) | 21 | CM_WEBPROJECT_ID | 4 | 11 | incremental |
| [ADEMPIERE.CM_WEBPROJECT_DOMAIN](../source/data-model/cm/cm_webproject_domain.md) | 15 | CM_WEBPROJECT_DOMAIN_ID | 2 | 0 | incremental |
| [ADEMPIERE.CM_WIKITOKEN](../source/data-model/cm/cm_wikitoken.md) | 16 | CM_WIKITOKEN_ID | 1 | 0 | incremental |
| [ADEMPIERE.CREATE$JAVA$LOB$TABLE](../source/tables/adempiere.create-java-lob-table.md) | 3 | ⚠️ none | 0 | 0 | full |
| [ADEMPIERE.C_1099BOX](../source/data-model/c/c_1099box.md) | 14 | C_1099BOX_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_ACCTPROCESSOR](../source/data-model/c/c_acctprocessor.md) | 21 | C_ACCTPROCESSOR_ID | 4 | 0 | incremental |
| [ADEMPIERE.C_ACCTSCHEMA](../source/data-model/c/c_acctschema.md) | 35 | C_ACCTSCHEMA_ID | 6 | 47 | full |
| [ADEMPIERE.C_ACCTSCHEMA_DEFAULT](../source/data-model/c/c_acctschema_default.md) | 84 | C_ACCTSCHEMA_ID | 75 | 0 | incremental |
| [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../source/data-model/c/c_acctschema_element.md) | 26 | C_ACCTSCHEMA_ELEMENT_ID | 14 | 0 | full |
| [ADEMPIERE.C_ACCTSCHEMA_GL](../source/data-model/c/c_acctschema_gl.md) | 22 | C_ACCTSCHEMA_ID | 11 | 0 | incremental |
| [ADEMPIERE.C_ACTIVITY](../source/data-model/c/c_activity.md) | 14 | C_ACTIVITY_ID | 0 | 38 | incremental |
| [ADEMPIERE.C_ACTIVITY_TRL](../source/data-model/c/c_activity_trl.md) | 14 | AD_LANGUAGE, C_ACTIVITY_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_ADDRESSTRANSACTION](../source/data-model/c/c_addresstransaction.md) | 24 | C_ADDRESSTRANSACTION_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_ADDRESSVALIDATION](../source/data-model/c/c_addressvalidation.md) | 17 | C_ADDRESSVALIDATION_ID | 5 | 2 | incremental |
| [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../source/data-model/c/c_addressvalidationcfg.md) | 19 | C_ADDRESSVALIDATIONCFG_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_ALLOCATIONHDR](../source/data-model/c/c_allocationhdr.md) | 25 | C_ALLOCATIONHDR_ID | 3 | 2 | full |
| [ADEMPIERE.C_ALLOCATIONLINE](../source/data-model/c/c_allocationline.md) | 24 | C_ALLOCATIONLINE_ID | 8 | 2 | incremental |
| [ADEMPIERE.C_BANK](../source/data-model/c/c_bank.md) | 15 | C_BANK_ID | 1 | 3 | incremental |
| [ADEMPIERE.C_BANKACCOUNT](../source/data-model/c/c_bankaccount.md) | 22 | C_BANKACCOUNT_ID | 2 | 20 | incremental |
| [ADEMPIERE.C_BANKACCOUNTDOC](../source/data-model/c/c_bankaccountdoc.md) | 15 | C_BANKACCOUNTDOC_ID | 2 | 0 | full |
| [ADEMPIERE.C_BANKACCOUNT_ACCT](../source/data-model/c/c_bankaccount_acct.md) | 22 | C_BANKACCOUNT_ID, C_ACCTSCHEMA_ID | 14 | 0 | full |
| [ADEMPIERE.C_BANKACCOUNT_PROCESSOR](../source/data-model/c/c_bankaccount_processor.md) | 27 | C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_BANKSTATEMENT](../source/data-model/c/c_bankstatement.md) | 33 | C_BANKSTATEMENT_ID | 2 | 1 | full |
| [ADEMPIERE.C_BANKSTATEMENTLINE](../source/data-model/c/c_bankstatementline.md) | 43 | C_BANKSTATEMENTLINE_ID | 7 | 0 | full |
| [ADEMPIERE.C_BANKSTATEMENTLOADER](../source/data-model/c/c_bankstatementloader.md) | 28 | C_BANKSTATEMENTLOADER_ID | 1 | 0 | incremental |
| [ADEMPIERE.C_BANKSTATEMENTMATCHER](../source/data-model/c/c_bankstatementmatcher.md) | 13 | C_BANKSTATEMENTMATCHER_ID | 0 | 0 | incremental |
| [ADEMPIERE.C_BANKTRANSFER](../source/data-model/c/c_banktransfer.md) | 34 | C_BANKTRANSFER_ID | 11 | 2 | incremental |
| [ADEMPIERE.C_BPARTNER](../source/data-model/c/c_bpartner.md) | 74 | C_BPARTNER_ID | 20 | 100 | incremental |
| [ADEMPIERE.C_BPARTNER_LOCATION](../source/data-model/c/c_bpartner_location.md) | 23 | C_BPARTNER_LOCATION_ID | 5 | 31 | incremental |
| [ADEMPIERE.C_BPARTNER_PRODUCT](../source/data-model/c/c_bpartner_product.md) | 18 | C_BPARTNER_ID, M_PRODUCT_ID | 2 | 0 | full |
| [ADEMPIERE.C_BP_BANKACCOUNT](../source/data-model/c/c_bp_bankaccount.md) | 36 | C_BP_BANKACCOUNT_ID | 4 | 4 | incremental |
| [ADEMPIERE.C_BP_CUSTOMER_ACCT](../source/data-model/c/c_bp_customer_acct.md) | 13 | C_BPARTNER_ID, C_ACCTSCHEMA_ID | 5 | 0 | full |
| [ADEMPIERE.C_BP_EDI](../source/data-model/c/c_bp_edi.md) | 28 | C_BP_EDI_ID | 3 | 1 | incremental |
| [ADEMPIERE.C_BP_EMPLOYEE_ACCT](../source/data-model/c/c_bp_employee_acct.md) | 12 | C_BPARTNER_ID, C_ACCTSCHEMA_ID | 4 | 0 | incremental |
| [ADEMPIERE.C_BP_GROUP](../source/data-model/c/c_bp_group.md) | 23 | C_BP_GROUP_ID | 6 | 9 | incremental |
| [ADEMPIERE.C_BP_GROUP_ACCT](../source/data-model/c/c_bp_group_acct.md) | 24 | C_ACCTSCHEMA_ID, C_BP_GROUP_ID | 15 | 0 | full |
| [ADEMPIERE.C_BP_RELATION](../source/data-model/c/c_bp_relation.md) | 19 | C_BP_RELATION_ID | 4 | 0 | incremental |
| [ADEMPIERE.C_BP_SHIPPINGACCT](../source/data-model/c/c_bp_shippingacct.md) | 15 | C_BP_SHIPPINGACCT_ID | 3 | 2 | incremental |
| [ADEMPIERE.C_BP_VENDOR_ACCT](../source/data-model/c/c_bp_vendor_acct.md) | 13 | C_ACCTSCHEMA_ID, C_BPARTNER_ID | 5 | 0 | full |
| [ADEMPIERE.C_BP_WITHHOLDING](../source/data-model/c/c_bp_withholding.md) | 13 | C_BPARTNER_ID, C_WITHHOLDING_ID | 2 | 0 | full |
| [ADEMPIERE.C_CALENDAR](../source/data-model/c/c_calendar.md) | 11 | C_CALENDAR_ID | 2 | 8 | incremental |
| [ADEMPIERE.C_CAMPAIGN](../source/data-model/c/c_campaign.md) | 17 | C_CAMPAIGN_ID | 1 | 36 | incremental |
| [ADEMPIERE.C_CAMPAIGN_TRL](../source/data-model/c/c_campaign_trl.md) | 13 | AD_LANGUAGE, C_CAMPAIGN_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_CASH](../source/data-model/c/c_cash.md) | 30 | C_CASH_ID | 8 | 1 | full |
| [ADEMPIERE.C_CASHBOOK](../source/data-model/c/c_cashbook.md) | 13 | C_CASHBOOK_ID | 1 | 10 | incremental |
| [ADEMPIERE.C_CASHBOOK_ACCT](../source/data-model/c/c_cashbook_acct.md) | 15 | C_CASHBOOK_ID, C_ACCTSCHEMA_ID | 7 | 0 | full |
| [ADEMPIERE.C_CASHLINE](../source/data-model/c/c_cashline.md) | 23 | C_CASHLINE_ID | 6 | 3 | full |
| [ADEMPIERE.C_CASHPLAN](../source/data-model/c/c_cashplan.md) | 26 | C_CASHPLAN_ID | 7 | 1 | full |
| [ADEMPIERE.C_CASHPLANLINE](../source/data-model/c/c_cashplanline.md) | 29 | C_CASHPLANLINE_ID | 12 | 2 | incremental |
| [ADEMPIERE.C_CHANNEL](../source/data-model/c/c_channel.md) | 12 | C_CHANNEL_ID | 1 | 1 | incremental |
| [ADEMPIERE.C_CHARGE](../source/data-model/c/c_charge.md) | 18 | C_CHARGE_ID | 3 | 29 | incremental |
| [ADEMPIERE.C_CHARGETYPE](../source/data-model/c/c_chargetype.md) | 13 | C_CHARGETYPE_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_CHARGETYPE_DOCTYPE](../source/data-model/c/c_chargetype_doctype.md) | 12 | C_CHARGETYPE_ID, C_DOCTYPE_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_CHARGE_ACCT](../source/data-model/c/c_charge_acct.md) | 12 | C_CHARGE_ID, C_ACCTSCHEMA_ID | 4 | 0 | full |
| [ADEMPIERE.C_CHARGE_TRL](../source/data-model/c/c_charge_trl.md) | 13 | AD_LANGUAGE, C_CHARGE_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_CITY](../source/data-model/c/c_city.md) | 16 | C_CITY_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_COMMISSION](../source/data-model/c/c_commission.md) | 21 | C_COMMISSION_ID | 4 | 2 | incremental |
| [ADEMPIERE.C_COMMISSIONAMT](../source/data-model/c/c_commissionamt.md) | 14 | C_COMMISSIONAMT_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_COMMISSIONDETAIL](../source/data-model/c/c_commissiondetail.md) | 18 | C_COMMISSIONDETAIL_ID | 4 | 0 | incremental |
| [ADEMPIERE.C_COMMISSIONLINE](../source/data-model/c/c_commissionline.md) | 25 | C_COMMISSIONLINE_ID | 7 | 1 | incremental |
| [ADEMPIERE.C_COMMISSIONRUN](../source/data-model/c/c_commissionrun.md) | 17 | C_COMMISSIONRUN_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_CONTACTACTIVITY](../source/data-model/c/c_contactactivity.md) | 18 | C_CONTACTACTIVITY_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_CONVERSIONTYPE](../source/data-model/c/c_conversiontype.md) | 13 | C_CONVERSIONTYPE_ID | 0 | 11 | incremental |
| [ADEMPIERE.C_COUNTRY](../source/data-model/c/c_country.md) | 43 | C_COUNTRY_ID | 5 | 12 | incremental |
| [ADEMPIERE.C_COUNTRYGROUP](../source/data-model/c/c_countrygroup.md) | 15 | C_COUNTRYGROUP_ID | 4 | 4 | incremental |
| [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../source/data-model/c/c_countrygroupcountry.md) | 13 | C_COUNTRYGROUPCOUNTRY_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_COUNTRYGROUP_TRL](../source/data-model/c/c_countrygroup_trl.md) | 13 | AD_LANGUAGE, C_COUNTRYGROUP_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_COUNTRY_TRL](../source/data-model/c/c_country_trl.md) | 23 | C_COUNTRY_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_CURRENCY](../source/data-model/c/c_currency.md) | 19 | C_CURRENCY_ID | 2 | 50 | incremental |
| [ADEMPIERE.C_CURRENCY_ACCT](../source/data-model/c/c_currency_acct.md) | 14 | C_ACCTSCHEMA_ID, C_CURRENCY_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_CURRENCY_TRL](../source/data-model/c/c_currency_trl.md) | 13 | C_CURRENCY_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_CYCLE](../source/data-model/c/c_cycle.md) | 12 | C_CYCLE_ID | 1 | 1 | incremental |
| [ADEMPIERE.C_CYCLEPHASE](../source/data-model/c/c_cyclephase.md) | 10 | C_CYCLESTEP_ID, C_PHASE_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_CYCLESTEP](../source/data-model/c/c_cyclestep.md) | 13 | C_CYCLESTEP_ID | 1 | 1 | incremental |
| [ADEMPIERE.C_DEPOSITBATCH](../source/data-model/c/c_depositbatch.md) | 22 | C_DEPOSITBATCH_ID | 3 | 3 | full |
| [ADEMPIERE.C_DEPOSITBATCHLINE](../source/data-model/c/c_depositbatchline.md) | 15 | C_DEPOSITBATCHLINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_DOCBASEGROUP](../source/data-model/c/c_docbasegroup.md) | 12 | C_DOCBASEGROUP_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_DOCBASEGROUPLINE](../source/data-model/c/c_docbasegroupline.md) | 11 | C_DOCBASEGROUPLINE_ID | 5 | 0 | incremental |
| [ADEMPIERE.C_DOCTYPE](../source/data-model/c/c_doctype.md) | 44 | C_DOCTYPE_ID | 8 | 43 | incremental |
| [ADEMPIERE.C_DOCTYPECOUNTER](../source/data-model/c/c_doctypecounter.md) | 17 | C_DOCTYPECOUNTER_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_DOCTYPE_TRL](../source/data-model/c/c_doctype_trl.md) | 14 | C_DOCTYPE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_DUNNING](../source/data-model/c/c_dunning.md) | 14 | C_DUNNING_ID | 0 | 4 | incremental |
| [ADEMPIERE.C_DUNNINGLEVEL](../source/data-model/c/c_dunninglevel.md) | 28 | C_DUNNINGLEVEL_ID | 3 | 4 | incremental |
| [ADEMPIERE.C_DUNNINGLEVEL_TRL](../source/data-model/c/c_dunninglevel_trl.md) | 13 | AD_LANGUAGE, C_DUNNINGLEVEL_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_DUNNINGRUN](../source/data-model/c/c_dunningrun.md) | 16 | C_DUNNINGRUN_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_DUNNINGRUNENTRY](../source/data-model/c/c_dunningrunentry.md) | 20 | C_DUNNINGRUNENTRY_ID | 7 | 1 | full |
| [ADEMPIERE.C_DUNNINGRUNLINE](../source/data-model/c/c_dunningrunline.md) | 23 | C_DUNNINGRUNLINE_ID | 4 | 0 | incremental |
| [ADEMPIERE.C_ELEMENT](../source/data-model/c/c_element.md) | 16 | C_ELEMENT_ID | 3 | 2 | incremental |
| [ADEMPIERE.C_ELEMENTVALUE](../source/data-model/c/c_elementvalue.md) | 30 | C_ELEMENTVALUE_ID | 5 | 69 | incremental |
| [ADEMPIERE.C_ELEMENTVALUE_TRL](../source/data-model/c/c_elementvalue_trl.md) | 13 | C_ELEMENTVALUE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_GREETING](../source/data-model/c/c_greeting.md) | 13 | C_GREETING_ID | 0 | 3 | incremental |
| [ADEMPIERE.C_GREETING_TRL](../source/data-model/c/c_greeting_trl.md) | 13 | AD_LANGUAGE, C_GREETING_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_INTERORG_ACCT](../source/data-model/c/c_interorg_acct.md) | 12 | C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID | 5 | 0 | incremental |
| [ADEMPIERE.C_INVOICE](../source/data-model/c/c_invoice.md) | 72 | C_INVOICE_ID | 27 | 28 | full |
| [ADEMPIERE.C_INVOICEBATCH](../source/data-model/c/c_invoicebatch.md) | 20 | C_INVOICEBATCH_ID | 3 | 1 | full |
| [ADEMPIERE.C_INVOICEBATCHLINE](../source/data-model/c/c_invoicebatchline.md) | 35 | C_INVOICEBATCHLINE_ID | 15 | 0 | full |
| [ADEMPIERE.C_INVOICELINE](../source/data-model/c/c_invoiceline.md) | 51 | C_INVOICELINE_ID | 23 | 15 | full |
| [ADEMPIERE.C_INVOICEPAYSCHEDULE](../source/data-model/c/c_invoicepayschedule.md) | 18 | C_INVOICEPAYSCHEDULE_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_INVOICESCHEDULE](../source/data-model/c/c_invoiceschedule.md) | 20 | C_INVOICESCHEDULE_ID | 0 | 1 | incremental |
| [ADEMPIERE.C_INVOICETAX](../source/data-model/c/c_invoicetax.md) | 15 | C_TAX_ID, C_INVOICE_ID | 3 | 0 | full |
| [ADEMPIERE.C_JOB](../source/data-model/c/c_job.md) | 14 | C_JOB_ID | 1 | 4 | incremental |
| [ADEMPIERE.C_JOBASSIGNMENT](../source/data-model/c/c_jobassignment.md) | 14 | C_JOBASSIGNMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_JOBCATEGORY](../source/data-model/c/c_jobcategory.md) | 12 | C_JOBCATEGORY_ID | 0 | 1 | incremental |
| [ADEMPIERE.C_JOBREMUNERATION](../source/data-model/c/c_jobremuneration.md) | 14 | C_JOBREMUNERATION_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_LANDEDCOST](../source/data-model/c/c_landedcost.md) | 16 | C_LANDEDCOST_ID | 5 | 0 | incremental |
| [ADEMPIERE.C_LANDEDCOSTALLOCATION](../source/data-model/c/c_landedcostallocation.md) | 16 | C_LANDEDCOSTALLOCATION_ID | 5 | 0 | incremental |
| [ADEMPIERE.C_LOCATION](../source/data-model/c/c_location.md) | 26 | C_LOCATION_ID | 6 | 25 | incremental |
| [ADEMPIERE.C_NONBUSINESSDAY](../source/data-model/c/c_nonbusinessday.md) | 13 | C_NONBUSINESSDAY_ID | 4 | 0 | incremental |
| [ADEMPIERE.C_ONLINETRXHISTORY](../source/data-model/c/c_onlinetrxhistory.md) | 14 | C_ONLINETRXHISTORY_ID | 1 | 0 | incremental |
| [ADEMPIERE.C_OPPORTUNITY](../source/data-model/c/c_opportunity.md) | 24 | C_OPPORTUNITY_ID | 7 | 2 | incremental |
| [ADEMPIERE.C_ORDER](../source/data-model/c/c_order.md) | 92 | C_ORDER_ID | 38 | 30 | full |
| [ADEMPIERE.C_ORDERLANDEDCOST](../source/data-model/c/c_orderlandedcost.md) | 15 | C_ORDERLANDEDCOST_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION](../source/data-model/c/c_orderlandedcostallocation.md) | 15 | C_ORDERLANDEDCOSTALLOCATION_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_ORDERLINE](../source/data-model/c/c_orderline.md) | 59 | C_ORDERLINE_ID | 25 | 14 | full |
| [ADEMPIERE.C_ORDERPAYSCHEDULE](../source/data-model/c/c_orderpayschedule.md) | 18 | C_ORDERPAYSCHEDULE_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_ORDERSOURCE](../source/data-model/c/c_ordersource.md) | 13 | C_ORDERSOURCE_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_ORDERTAX](../source/data-model/c/c_ordertax.md) | 15 | C_ORDER_ID, C_TAX_ID | 3 | 0 | full |
| [ADEMPIERE.C_ORGASSIGNMENT](../source/data-model/c/c_orgassignment.md) | 13 | C_ORGASSIGNMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_PAYMENT](../source/data-model/c/c_payment.md) | 102 | C_PAYMENT_ID | 24 | 19 | full |
| [ADEMPIERE.C_PAYMENTALLOCATE](../source/data-model/c/c_paymentallocate.md) | 17 | C_PAYMENTALLOCATE_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_PAYMENTBATCH](../source/data-model/c/c_paymentbatch.md) | 15 | C_PAYMENTBATCH_ID | 1 | 2 | incremental |
| [ADEMPIERE.C_PAYMENTPROCESSOR](../source/data-model/c/c_paymentprocessor.md) | 36 | C_PAYMENTPROCESSOR_ID | 3 | 5 | incremental |
| [ADEMPIERE.C_PAYMENTTERM](../source/data-model/c/c_paymentterm.md) | 30 | C_PAYMENTTERM_ID | 0 | 10 | incremental |
| [ADEMPIERE.C_PAYMENTTERM_TRL](../source/data-model/c/c_paymentterm_trl.md) | 14 | C_PAYMENTTERM_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_PAYMENTTRANSACTION](../source/data-model/c/c_paymenttransaction.md) | 79 | C_PAYMENTTRANSACTION_ID | 20 | 1 | incremental |
| [ADEMPIERE.C_PAYSCHEDULE](../source/data-model/c/c_payschedule.md) | 17 | C_PAYSCHEDULE_ID | 1 | 2 | incremental |
| [ADEMPIERE.C_PAYSELECTION](../source/data-model/c/c_payselection.md) | 20 | C_PAYSELECTION_ID | 1 | 3 | full |
| [ADEMPIERE.C_PAYSELECTIONCHECK](../source/data-model/c/c_payselectioncheck.md) | 23 | C_PAYSELECTIONCHECK_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_PAYSELECTIONLINE](../source/data-model/c/c_payselectionline.md) | 23 | C_PAYSELECTIONLINE_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_PERIOD](../source/data-model/c/c_period.md) | 16 | C_PERIOD_ID | 3 | 15 | incremental |
| [ADEMPIERE.C_PERIODCONTROL](../source/data-model/c/c_periodcontrol.md) | 14 | C_PERIODCONTROL_ID | 1 | 0 | incremental |
| [ADEMPIERE.C_PHASE](../source/data-model/c/c_phase.md) | 16 | C_PHASE_ID | 2 | 4 | incremental |
| [ADEMPIERE.C_POS](../source/data-model/c/c_pos.md) | 26 | C_POS_ID | 10 | 1 | incremental |
| [ADEMPIERE.C_POSKEY](../source/data-model/c/c_poskey.md) | 22 | C_POSKEY_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_POSKEYLAYOUT](../source/data-model/c/c_poskeylayout.md) | 16 | C_POSKEYLAYOUT_ID | 2 | 5 | incremental |
| [ADEMPIERE.C_POSPAYMENT](../source/data-model/c/c_pospayment.md) | 30 | C_POSPAYMENT_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_POSTENDERTYPE](../source/data-model/c/c_postendertype.md) | 16 | C_POSTENDERTYPE_ID | 0 | 3 | incremental |
| [ADEMPIERE.C_PROJECT](../source/data-model/c/c_project.md) | 48 | C_PROJECT_ID | 16 | 43 | full |
| [ADEMPIERE.C_PROJECTISSUE](../source/data-model/c/c_projectissue.md) | 27 | C_PROJECTISSUE_ID | 7 | 5 | incremental |
| [ADEMPIERE.C_PROJECTISSUEMA](../source/data-model/c/c_projectissuema.md) | 11 | C_PROJECTISSUE_ID, M_ATTRIBUTESETINSTANCE_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_PROJECTLINE](../source/data-model/c/c_projectline.md) | 31 | C_PROJECTLINE_ID | 9 | 0 | incremental |
| [ADEMPIERE.C_PROJECTPHASE](../source/data-model/c/c_projectphase.md) | 27 | C_PROJECTPHASE_ID | 4 | 11 | full |
| [ADEMPIERE.C_PROJECTTASK](../source/data-model/c/c_projecttask.md) | 20 | C_PROJECTTASK_ID | 3 | 10 | full |
| [ADEMPIERE.C_PROJECTTYPE](../source/data-model/c/c_projecttype.md) | 13 | C_PROJECTTYPE_ID | 0 | 3 | incremental |
| [ADEMPIERE.C_PROJECT_ACCT](../source/data-model/c/c_project_acct.md) | 12 | C_PROJECT_ID, C_ACCTSCHEMA_ID | 4 | 0 | full |
| [ADEMPIERE.C_RECURRING](../source/data-model/c/c_recurring.md) | 26 | C_RECURRING_ID | 6 | 1 | incremental |
| [ADEMPIERE.C_RECURRINGGROUP](../source/data-model/c/c_recurringgroup.md) | 13 | C_RECURRINGGROUP_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_RECURRING_RUN](../source/data-model/c/c_recurring_run.md) | 16 | C_RECURRING_RUN_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_REGION](../source/data-model/c/c_region.md) | 13 | C_REGION_ID | 3 | 7 | incremental |
| [ADEMPIERE.C_REGION_TRL](../source/data-model/c/c_region_trl.md) | 12 | AD_LANGUAGE, C_REGION_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_REMUNERATION](../source/data-model/c/c_remuneration.md) | 18 | C_REMUNERATION_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_REVENUERECOGNITION](../source/data-model/c/c_revenuerecognition.md) | 15 | C_REVENUERECOGNITION_ID | 0 | 3 | incremental |
| [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../source/data-model/c/c_revenuerecognition_plan.md) | 17 | C_REVENUERECOGNITION_PLAN_ID | 6 | 2 | incremental |
| [ADEMPIERE.C_REVENUERECOGNITION_RUN](../source/data-model/c/c_revenuerecognition_run.md) | 14 | C_REVENUERECOGNITION_RUN_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_REVENUERECOG_SERVICE](../source/data-model/c/c_revenuerecog_service.md) | 13 | C_REVENUERECOG_SERVICE_ID | 5 | 1 | incremental |
| [ADEMPIERE.C_RFQ](../source/data-model/c/c_rfq.md) | 38 | C_RFQ_ID | 7 | 2 | incremental |
| [ADEMPIERE.C_RFQLINE](../source/data-model/c/c_rfqline.md) | 18 | C_RFQLINE_ID | 3 | 2 | incremental |
| [ADEMPIERE.C_RFQLINEQTY](../source/data-model/c/c_rfqlineqty.md) | 19 | C_RFQLINEQTY_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_RFQRESPONSE](../source/data-model/c/c_rfqresponse.md) | 31 | C_RFQRESPONSE_ID | 6 | 1 | incremental |
| [ADEMPIERE.C_RFQRESPONSELINE](../source/data-model/c/c_rfqresponseline.md) | 18 | C_RFQRESPONSELINE_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_RFQRESPONSELINEQTY](../source/data-model/c/c_rfqresponselineqty.md) | 14 | C_RFQRESPONSELINEQTY_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_RFQ_TOPIC](../source/data-model/c/c_rfq_topic.md) | 13 | C_RFQ_TOPIC_ID | 1 | 2 | incremental |
| [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../source/data-model/c/c_rfq_topicsubscriber.md) | 15 | C_RFQ_TOPICSUBSCRIBER_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY](../source/data-model/c/c_rfq_topicsubscriberonly.md) | 13 | C_RFQ_TOPICSUBSCRIBERONLY_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_SALESREGION](../source/data-model/c/c_salesregion.md) | 15 | C_SALESREGION_ID | 1 | 12 | incremental |
| [ADEMPIERE.C_SALESREGION_TRL](../source/data-model/c/c_salesregion_trl.md) | 13 | AD_LANGUAGE, C_SALESREGION_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_SALESSTAGE](../source/data-model/c/c_salesstage.md) | 15 | C_SALESSTAGE_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_SALESSTAGE_TRL](../source/data-model/c/c_salesstage_trl.md) | 13 | AD_LANGUAGE, C_SALESSTAGE_ID | 6 | 0 | incremental |
| [ADEMPIERE.C_SERVICELEVEL](../source/data-model/c/c_servicelevel.md) | 16 | C_SERVICELEVEL_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_SERVICELEVELLINE](../source/data-model/c/c_servicelevelline.md) | 14 | C_SERVICELEVELLINE_ID | 1 | 0 | incremental |
| [ADEMPIERE.C_SUBACCT](../source/data-model/c/c_subacct.md) | 14 | C_SUBACCT_ID | 1 | 4 | incremental |
| [ADEMPIERE.C_SUBSCRIPTION](../source/data-model/c/c_subscription.md) | 17 | C_SUBSCRIPTION_ID | 3 | 1 | incremental |
| [ADEMPIERE.C_SUBSCRIPTIONTYPE](../source/data-model/c/c_subscriptiontype.md) | 13 | C_SUBSCRIPTIONTYPE_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_SUBSCRIPTION_DELIVERY](../source/data-model/c/c_subscription_delivery.md) | 10 | C_SUBSCRIPTION_DELIVERY_ID | 1 | 0 | incremental |
| [ADEMPIERE.C_TASK](../source/data-model/c/c_task.md) | 16 | C_TASK_ID | 2 | 1 | incremental |
| [ADEMPIERE.C_TAX](../source/data-model/c/c_tax.md) | 32 | C_TAX_ID | 10 | 14 | incremental |
| [ADEMPIERE.C_TAXBASE](../source/data-model/c/c_taxbase.md) | 15 | C_TAXBASE_ID | 0 | 1 | incremental |
| [ADEMPIERE.C_TAXCATEGORY](../source/data-model/c/c_taxcategory.md) | 13 | C_TAXCATEGORY_ID | 0 | 8 | incremental |
| [ADEMPIERE.C_TAXCATEGORY_TRL](../source/data-model/c/c_taxcategory_trl.md) | 13 | C_TAXCATEGORY_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_TAXDECLARATION](../source/data-model/c/c_taxdeclaration.md) | 16 | C_TAXDECLARATION_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_TAXDECLARATIONACCT](../source/data-model/c/c_taxdeclarationacct.md) | 14 | C_TAXDECLARATIONACCT_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_TAXDECLARATIONLINE](../source/data-model/c/c_taxdeclarationline.md) | 22 | C_TAXDECLARATIONLINE_ID | 7 | 0 | incremental |
| [ADEMPIERE.C_TAXDEFINITION](../source/data-model/c/c_taxdefinition.md) | 29 | C_TAXDEFINITION_ID | 10 | 0 | incremental |
| [ADEMPIERE.C_TAXGROUP](../source/data-model/c/c_taxgroup.md) | 13 | C_TAXGROUP_ID | 0 | 2 | incremental |
| [ADEMPIERE.C_TAXPOSTAL](../source/data-model/c/c_taxpostal.md) | 12 | C_TAXPOSTAL_ID | 1 | 0 | incremental |
| [ADEMPIERE.C_TAXPROVIDER](../source/data-model/c/c_taxprovider.md) | 16 | C_TAXPROVIDER_ID | 5 | 4 | incremental |
| [ADEMPIERE.C_TAXPROVIDERCFG](../source/data-model/c/c_taxprovidercfg.md) | 13 | C_TAXPROVIDERCFG_ID | 4 | 1 | incremental |
| [ADEMPIERE.C_TAXTYPE](../source/data-model/c/c_taxtype.md) | 13 | C_TAXTYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.C_TAX_ACCT](../source/data-model/c/c_tax_acct.md) | 15 | C_TAX_ID, C_ACCTSCHEMA_ID | 7 | 0 | full |
| [ADEMPIERE.C_TAX_TRL](../source/data-model/c/c_tax_trl.md) | 14 | C_TAX_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_UOM](../source/data-model/c/c_uom.md) | 18 | C_UOM_ID | 2 | 35 | incremental |
| [ADEMPIERE.C_UOM_CONVERSION](../source/data-model/c/c_uom_conversion.md) | 14 | C_UOM_CONVERSION_ID | 5 | 0 | incremental |
| [ADEMPIERE.C_UOM_TRL](../source/data-model/c/c_uom_trl.md) | 14 | C_UOM_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.C_USERREMUNERATION](../source/data-model/c/c_userremuneration.md) | 18 | C_USERREMUNERATION_ID | 2 | 0 | incremental |
| [ADEMPIERE.C_VALIDCOMBINATION](../source/data-model/c/c_validcombination.md) | 29 | C_VALIDCOMBINATION_ID | 16 | 242 | full |
| [ADEMPIERE.C_WITHHOLDING](../source/data-model/c/c_withholding.md) | 23 | C_WITHHOLDING_ID | 2 | 2 | incremental |
| [ADEMPIERE.C_WITHHOLDING_ACCT](../source/data-model/c/c_withholding_acct.md) | 11 | C_WITHHOLDING_ID, C_ACCTSCHEMA_ID | 3 | 0 | incremental |
| [ADEMPIERE.C_YEAR](../source/data-model/c/c_year.md) | 13 | C_YEAR_ID | 3 | 5 | incremental |
| [ADEMPIERE.DBREPLICASYNCVERIFIER](../source/data-model/other/dbreplicasyncverifier.md) | 1 | ⚠️ none | 0 | 0 | full |
| [ADEMPIERE.DD_NETWORKDISTRIBUTION](../source/data-model/dd/dd_networkdistribution.md) | 20 | DD_NETWORKDISTRIBUTION_ID | 1 | 2 | incremental |
| [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE](../source/data-model/dd/dd_networkdistributionline.md) | 18 | DD_NETWORKDISTRIBUTIONLINE_ID | 4 | 0 | incremental |
| [ADEMPIERE.DD_ORDER](../source/data-model/dd/dd_order.md) | 64 | DD_ORDER_ID | 17 | 3 | incremental |
| [ADEMPIERE.DD_ORDERLINE](../source/data-model/dd/dd_orderline.md) | 43 | DD_ORDERLINE_ID | 15 | 2 | full |
| [ADEMPIERE.EXP_FORMAT](../source/data-model/exp/exp_format.md) | 19 | EXP_FORMAT_ID | 1 | 2 | incremental |
| [ADEMPIERE.EXP_FORMATLINE](../source/data-model/exp/exp_formatline.md) | 21 | EXP_FORMATLINE_ID | 3 | 0 | incremental |
| [ADEMPIERE.EXP_PROCESSOR](../source/data-model/exp/exp_processor.md) | 18 | EXP_PROCESSOR_ID | 1 | 2 | incremental |
| [ADEMPIERE.EXP_PROCESSORPARAMETER](../source/data-model/exp/exp_processorparameter.md) | 15 | EXP_PROCESSORPARAMETER_ID | 1 | 0 | incremental |
| [ADEMPIERE.EXP_PROCESSOR_TYPE](../source/data-model/exp/exp_processor_type.md) | 14 | EXP_PROCESSOR_TYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.FACT_ACCT](../source/data-model/fact/fact_acct.md) | 47 | FACT_ACCT_ID | 27 | 2 | full |
| [ADEMPIERE.FACT_ACCT_SUMMARY](../source/data-model/fact/fact_acct_summary.md) | 34 | ⚠️ none | 19 | 0 | full |
| [ADEMPIERE.FACT_RECONCILIATION](../source/data-model/fact/fact_reconciliation.md) | 11 | FACT_RECONCILIATION_ID | 1 | 0 | full |
| [ADEMPIERE.GL_BUDGET](../source/data-model/gl/gl_budget.md) | 13 | GL_BUDGET_ID | 0 | 6 | incremental |
| [ADEMPIERE.GL_BUDGETCONTROL](../source/data-model/gl/gl_budgetcontrol.md) | 17 | GL_BUDGETCONTROL_ID | 2 | 0 | incremental |
| [ADEMPIERE.GL_CATEGORY](../source/data-model/gl/gl_category.md) | 16 | GL_CATEGORY_ID | 0 | 9 | incremental |
| [ADEMPIERE.GL_CATEGORY_TRL](../source/data-model/gl/gl_category_trl.md) | 13 | AD_LANGUAGE, GL_CATEGORY_ID | 6 | 0 | incremental |
| [ADEMPIERE.GL_DISTRIBUTION](../source/data-model/gl/gl_distribution.md) | 48 | GL_DISTRIBUTION_ID | 16 | 1 | incremental |
| [ADEMPIERE.GL_DISTRIBUTIONLINE](../source/data-model/gl/gl_distributionline.md) | 39 | GL_DISTRIBUTIONLINE_ID | 15 | 0 | incremental |
| [ADEMPIERE.GL_FUND](../source/data-model/gl/gl_fund.md) | 16 | GL_FUND_ID | 1 | 1 | incremental |
| [ADEMPIERE.GL_FUNDRESTRICTION](../source/data-model/gl/gl_fundrestriction.md) | 13 | GL_FUNDRESTRICTION_ID | 2 | 0 | incremental |
| [ADEMPIERE.GL_JOURNAL](../source/data-model/gl/gl_journal.md) | 36 | GL_JOURNAL_ID | 9 | 3 | full |
| [ADEMPIERE.GL_JOURNALBATCH](../source/data-model/gl/gl_journalbatch.md) | 28 | GL_JOURNALBATCH_ID | 5 | 5 | full |
| [ADEMPIERE.GL_JOURNALGENERATOR](../source/data-model/gl/gl_journalgenerator.md) | 19 | GL_JOURNALGENERATOR_ID | 5 | 1 | incremental |
| [ADEMPIERE.GL_JOURNALGENERATORLINE](../source/data-model/gl/gl_journalgeneratorline.md) | 22 | GL_JOURNALGENERATORLINE_ID | 4 | 1 | incremental |
| [ADEMPIERE.GL_JOURNALGENERATORSOURCE](../source/data-model/gl/gl_journalgeneratorsource.md) | 15 | GL_JOURNALGENERATORSOURCE_ID | 3 | 0 | incremental |
| [ADEMPIERE.GL_JOURNALLINE](../source/data-model/gl/gl_journalline.md) | 43 | GL_JOURNALLINE_ID | 23 | 0 | full |
| [ADEMPIERE.HR_ATTRIBUTE](../source/data-model/hr/hr_attribute.md) | 28 | HR_ATTRIBUTE_ID | 8 | 0 | incremental |
| [ADEMPIERE.HR_CONCEPT](../source/data-model/hr/hr_concept.md) | 30 | HR_CONCEPT_ID | 5 | 4 | incremental |
| [ADEMPIERE.HR_CONCEPT_ACCT](../source/data-model/hr/hr_concept_acct.md) | 17 | HR_CONCEPT_ACCT_ID | 7 | 0 | incremental |
| [ADEMPIERE.HR_CONCEPT_CATEGORY](../source/data-model/hr/hr_concept_category.md) | 14 | HR_CONCEPT_CATEGORY_ID | 1 | 2 | incremental |
| [ADEMPIERE.HR_CONTRACT](../source/data-model/hr/hr_contract.md) | 18 | HR_CONTRACT_ID | 3 | 1 | incremental |
| [ADEMPIERE.HR_DEPARTMENT](../source/data-model/hr/hr_department.md) | 13 | HR_DEPARTMENT_ID | 1 | 7 | incremental |
| [ADEMPIERE.HR_EMPLOYEE](../source/data-model/hr/hr_employee.md) | 22 | HR_EMPLOYEE_ID | 5 | 3 | incremental |
| [ADEMPIERE.HR_JOB](../source/data-model/hr/hr_job.md) | 17 | HR_JOB_ID | 3 | 6 | incremental |
| [ADEMPIERE.HR_LIST](../source/data-model/hr/hr_list.md) | 18 | HR_LIST_ID | 4 | 2 | incremental |
| [ADEMPIERE.HR_LISTLINE](../source/data-model/hr/hr_listline.md) | 21 | HR_LISTLINE_ID | 1 | 0 | incremental |
| [ADEMPIERE.HR_LISTTYPE](../source/data-model/hr/hr_listtype.md) | 12 | HR_LISTTYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.HR_LISTVERSION](../source/data-model/hr/hr_listversion.md) | 15 | HR_LISTVERSION_ID | 2 | 1 | incremental |
| [ADEMPIERE.HR_MOVEMENT](../source/data-model/hr/hr_movement.md) | 39 | HR_MOVEMENT_ID | 18 | 0 | incremental |
| [ADEMPIERE.HR_PAYROLL](../source/data-model/hr/hr_payroll.md) | 18 | HR_PAYROLL_ID | 3 | 8 | incremental |
| [ADEMPIERE.HR_PAYROLLCONCEPT](../source/data-model/hr/hr_payrollconcept.md) | 17 | HR_PAYROLLCONCEPT_ID | 3 | 0 | incremental |
| [ADEMPIERE.HR_PERIOD](../source/data-model/hr/hr_period.md) | 23 | HR_PERIOD_ID | 4 | 1 | incremental |
| [ADEMPIERE.HR_PROCESS](../source/data-model/hr/hr_process.md) | 32 | HR_PROCESS_ID | 13 | 2 | incremental |
| [ADEMPIERE.HR_YEAR](../source/data-model/hr/hr_year.md) | 16 | HR_YEAR_ID | 2 | 1 | incremental |
| [ADEMPIERE.IMP_PROCESSOR](../source/data-model/imp/imp_processor.md) | 24 | IMP_PROCESSOR_ID | 1 | 1 | incremental |
| [ADEMPIERE.IMP_PROCESSORPARAMETER](../source/data-model/imp/imp_processorparameter.md) | 15 | IMP_PROCESSORPARAMETER_ID | 1 | 0 | incremental |
| [ADEMPIERE.IMP_PROCESSOR_TYPE](../source/data-model/imp/imp_processor_type.md) | 14 | IMP_PROCESSOR_TYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.JAVA$CLASS$MD5$TABLE](../source/tables/adempiere.java-class-md5-table.md) | 2 | ⚠️ none | 0 | 0 | full |
| [ADEMPIERE.K_CATEGORY](../source/data-model/k/k_category.md) | 12 | K_CATEGORY_ID | 0 | 2 | incremental |
| [ADEMPIERE.K_CATEGORYVALUE](../source/data-model/k/k_categoryvalue.md) | 12 | K_CATEGORYVALUE_ID | 1 | 1 | incremental |
| [ADEMPIERE.K_COMMENT](../source/data-model/k/k_comment.md) | 14 | K_COMMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.K_ENTRY](../source/data-model/k/k_entry.md) | 19 | K_ENTRY_ID | 3 | 4 | incremental |
| [ADEMPIERE.K_ENTRYCATEGORY](../source/data-model/k/k_entrycategory.md) | 11 | K_CATEGORY_ID, K_ENTRY_ID | 3 | 0 | incremental |
| [ADEMPIERE.K_ENTRYRELATED](../source/data-model/k/k_entryrelated.md) | 11 | K_ENTRY_ID, K_ENTRYRELATED_ID | 2 | 0 | incremental |
| [ADEMPIERE.K_INDEX](../source/data-model/k/k_index.md) | 17 | K_INDEX_ID | 4 | 0 | incremental |
| [ADEMPIERE.K_INDEXSTOP](../source/data-model/k/k_indexstop.md) | 14 | K_INDEXSTOP_ID | 3 | 0 | incremental |
| [ADEMPIERE.K_SOURCE](../source/data-model/k/k_source.md) | 11 | K_SOURCE_ID | 0 | 1 | incremental |
| [ADEMPIERE.K_SYNONYM](../source/data-model/k/k_synonym.md) | 12 | K_SYNONYM_ID | 1 | 0 | incremental |
| [ADEMPIERE.K_TOPIC](../source/data-model/k/k_topic.md) | 15 | K_TOPIC_ID | 1 | 1 | incremental |
| [ADEMPIERE.K_TYPE](../source/data-model/k/k_type.md) | 14 | K_TYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.MFA_METHOD](../source/data-model/mfa/mfa_method.md) | 21 | MFA_METHOD_ID | 2 | 2 | incremental |
| [ADEMPIERE.MFA_REGISTEREDDEVICE](../source/data-model/mfa/mfa_registereddevice.md) | 13 | MFA_REGISTEREDDEVICE_ID | 1 | 0 | incremental |
| [ADEMPIERE.MFA_REGISTRATION](../source/data-model/mfa/mfa_registration.md) | 24 | MFA_REGISTRATION_ID | 2 | 0 | full |
| [ADEMPIERE.MFA_RULE](../source/data-model/mfa/mfa_rule.md) | 11 | MFA_RULE_ID | 1 | 0 | incremental |
| [ADEMPIERE.M_ATTRIBUTE](../source/data-model/m/m_attribute.md) | 19 | M_ATTRIBUTE_ID | 4 | 4 | incremental |
| [ADEMPIERE.M_ATTRIBUTEINSTANCE](../source/data-model/m/m_attributeinstance.md) | 15 | M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID | 3 | 1 | incremental |
| [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../source/data-model/m/m_attributeinstanceline.md) | 12 | M_ATTRIBUTEINSTANCELINE_ID | 6 | 0 | incremental |
| [ADEMPIERE.M_ATTRIBUTESEARCH](../source/data-model/m/m_attributesearch.md) | 11 | M_ATTRIBUTESEARCH_ID | 0 | 1 | incremental |
| [ADEMPIERE.M_ATTRIBUTESET](../source/data-model/m/m_attributeset.md) | 29 | M_ATTRIBUTESET_ID | 2 | 5 | full |
| [ADEMPIERE.M_ATTRIBUTESETEXCLUDE](../source/data-model/m/m_attributesetexclude.md) | 12 | M_ATTRIBUTESETEXCLUDE_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../source/data-model/m/m_attributesetinstance.md) | 15 | M_ATTRIBUTESETINSTANCE_ID | 2 | 43 | full |
| [ADEMPIERE.M_ATTRIBUTEUSE](../source/data-model/m/m_attributeuse.md) | 11 | M_ATTRIBUTE_ID, M_ATTRIBUTESET_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_ATTRIBUTEVALUE](../source/data-model/m/m_attributevalue.md) | 13 | M_ATTRIBUTEVALUE_ID | 1 | 2 | incremental |
| [ADEMPIERE.M_BOM](../source/data-model/m/m_bom.md) | 17 | M_BOM_ID | 2 | 2 | incremental |
| [ADEMPIERE.M_BOMALTERNATIVE](../source/data-model/m/m_bomalternative.md) | 12 | M_BOMALTERNATIVE_ID | 1 | 1 | incremental |
| [ADEMPIERE.M_BOMPRODUCT](../source/data-model/m/m_bomproduct.md) | 23 | M_BOMPRODUCT_ID | 6 | 0 | incremental |
| [ADEMPIERE.M_BP_PRICE](../source/data-model/m/m_bp_price.md) | 22 | M_BP_PRICE_ID | 3 | 0 | incremental |
| [ADEMPIERE.M_CHANGENOTICE](../source/data-model/m/m_changenotice.md) | 16 | M_CHANGENOTICE_ID | 0 | 11 | incremental |
| [ADEMPIERE.M_CHANGEREQUEST](../source/data-model/m/m_changerequest.md) | 19 | M_CHANGEREQUEST_ID | 3 | 1 | incremental |
| [ADEMPIERE.M_COMMODITYSHIPMENT](../source/data-model/m/m_commodityshipment.md) | 14 | M_COMMODITYSHIPMENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_COST](../source/data-model/m/m_cost.md) | 23 | AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID | 7 | 0 | incremental |
| [ADEMPIERE.M_COSTDETAIL](../source/data-model/m/m_costdetail.md) | 33 | M_COSTDETAIL_ID | 15 | 1 | incremental |
| [ADEMPIERE.M_COSTELEMENT](../source/data-model/m/m_costelement.md) | 14 | M_COSTELEMENT_ID | 0 | 8 | full |
| [ADEMPIERE.M_COSTHISTORY](../source/data-model/m/m_costhistory.md) | 22 | M_COSTHISTORY_ID | 5 | 0 | incremental |
| [ADEMPIERE.M_COSTQUEUE](../source/data-model/m/m_costqueue.md) | 16 | M_COSTQUEUE_ID | 5 | 0 | incremental |
| [ADEMPIERE.M_COSTTYPE](../source/data-model/m/m_costtype.md) | 12 | M_COSTTYPE_ID | 0 | 5 | incremental |
| [ADEMPIERE.M_DEMAND](../source/data-model/m/m_demand.md) | 16 | M_DEMAND_ID | 2 | 1 | incremental |
| [ADEMPIERE.M_DEMANDDETAIL](../source/data-model/m/m_demanddetail.md) | 13 | M_DEMANDDETAIL_ID | 4 | 0 | incremental |
| [ADEMPIERE.M_DEMANDLINE](../source/data-model/m/m_demandline.md) | 14 | M_DEMANDLINE_ID | 3 | 1 | incremental |
| [ADEMPIERE.M_DISCOUNTSCHEMA](../source/data-model/m/m_discountschema.md) | 19 | M_DISCOUNTSCHEMA_ID | 0 | 7 | incremental |
| [ADEMPIERE.M_DISCOUNTSCHEMABREAK](../source/data-model/m/m_discountschemabreak.md) | 17 | M_DISCOUNTSCHEMABREAK_ID | 3 | 0 | incremental |
| [ADEMPIERE.M_DISCOUNTSCHEMALINE](../source/data-model/m/m_discountschemaline.md) | 43 | M_DISCOUNTSCHEMALINE_ID | 5 | 0 | incremental |
| [ADEMPIERE.M_DISTRIBUTIONLIST](../source/data-model/m/m_distributionlist.md) | 14 | M_DISTRIBUTIONLIST_ID | 0 | 2 | full |
| [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../source/data-model/m/m_distributionlistline.md) | 15 | M_DISTRIBUTIONLISTLINE_ID | 3 | 0 | full |
| [ADEMPIERE.M_DISTRIBUTIONRUN](../source/data-model/m/m_distributionrun.md) | 15 | M_DISTRIBUTIONRUN_ID | 2 | 1 | incremental |
| [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../source/data-model/m/m_distributionrunline.md) | 16 | M_DISTRIBUTIONRUNLINE_ID | 3 | 0 | full |
| [ADEMPIERE.M_EDI](../source/data-model/m/m_edi.md) | 27 | M_EDI_ID | 3 | 1 | incremental |
| [ADEMPIERE.M_EDI_INFO](../source/data-model/m/m_edi_info.md) | 10 | M_EDI_INFO_ID | 1 | 0 | incremental |
| [ADEMPIERE.M_FORECAST](../source/data-model/m/m_forecast.md) | 17 | M_FORECAST_ID | 3 | 2 | incremental |
| [ADEMPIERE.M_FORECASTLINE](../source/data-model/m/m_forecastline.md) | 17 | M_FORECASTLINE_ID | 5 | 2 | incremental |
| [ADEMPIERE.M_FREIGHT](../source/data-model/m/m_freight.md) | 20 | M_FREIGHT_ID | 7 | 0 | incremental |
| [ADEMPIERE.M_FREIGHTCATEGORY](../source/data-model/m/m_freightcategory.md) | 13 | M_FREIGHTCATEGORY_ID | 0 | 3 | incremental |
| [ADEMPIERE.M_INOUT](../source/data-model/m/m_inout.md) | 78 | M_INOUT_ID | 26 | 10 | incremental |
| [ADEMPIERE.M_INOUTCONFIRM](../source/data-model/m/m_inoutconfirm.md) | 25 | M_INOUTCONFIRM_ID | 3 | 1 | incremental |
| [ADEMPIERE.M_INOUTLINE](../source/data-model/m/m_inoutline.md) | 40 | M_INOUTLINE_ID | 19 | 20 | full |
| [ADEMPIERE.M_INOUTLINECONFIRM](../source/data-model/m/m_inoutlineconfirm.md) | 20 | M_INOUTLINECONFIRM_ID | 4 | 0 | incremental |
| [ADEMPIERE.M_INOUTLINEMA](../source/data-model/m/m_inoutlinema.md) | 13 | M_INOUTLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | 2 | 0 | incremental |
| [ADEMPIERE.M_INVENTORY](../source/data-model/m/m_inventory.md) | 35 | M_INVENTORY_ID | 13 | 4 | incremental |
| [ADEMPIERE.M_INVENTORYLINE](../source/data-model/m/m_inventoryline.md) | 25 | M_INVENTORYLINE_ID | 6 | 8 | full |
| [ADEMPIERE.M_INVENTORYLINEMA](../source/data-model/m/m_inventorylinema.md) | 13 | M_INVENTORYLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | 2 | 0 | incremental |
| [ADEMPIERE.M_LOCATOR](../source/data-model/m/m_locator.md) | 17 | M_LOCATOR_ID | 4 | 21 | full |
| [ADEMPIERE.M_LOCATORTYPE](../source/data-model/m/m_locatortype.md) | 15 | M_LOCATORTYPE_ID | 4 | 1 | incremental |
| [ADEMPIERE.M_LOT](../source/data-model/m/m_lot.md) | 16 | M_LOT_ID | 2 | 1 | incremental |
| [ADEMPIERE.M_LOTCTL](../source/data-model/m/m_lotctl.md) | 16 | M_LOTCTL_ID | 0 | 3 | incremental |
| [ADEMPIERE.M_LOTCTLEXCLUDE](../source/data-model/m/m_lotctlexclude.md) | 12 | M_LOTCTLEXCLUDE_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_MATCHINV](../source/data-model/m/m_matchinv.md) | 24 | M_MATCHINV_ID | 6 | 4 | incremental |
| [ADEMPIERE.M_MATCHPO](../source/data-model/m/m_matchpo.md) | 27 | M_MATCHPO_ID | 7 | 2 | incremental |
| [ADEMPIERE.M_MOVEMENT](../source/data-model/m/m_movement.md) | 47 | M_MOVEMENT_ID | 18 | 3 | full |
| [ADEMPIERE.M_MOVEMENTCONFIRM](../source/data-model/m/m_movementconfirm.md) | 19 | M_MOVEMENTCONFIRM_ID | 2 | 1 | incremental |
| [ADEMPIERE.M_MOVEMENTLINE](../source/data-model/m/m_movementline.md) | 24 | M_MOVEMENTLINE_ID | 8 | 5 | full |
| [ADEMPIERE.M_MOVEMENTLINECONFIRM](../source/data-model/m/m_movementlineconfirm.md) | 18 | M_MOVEMENTLINECONFIRM_ID | 3 | 0 | incremental |
| [ADEMPIERE.M_MOVEMENTLINEMA](../source/data-model/m/m_movementlinema.md) | 13 | M_MOVEMENTLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | 2 | 0 | incremental |
| [ADEMPIERE.M_OPERATIONRESOURCE](../source/data-model/m/m_operationresource.md) | 18 | M_OPERATIONRESOURCE_ID | 3 | 0 | incremental |
| [ADEMPIERE.M_PACKAGE](../source/data-model/m/m_package.md) | 72 | M_PACKAGE_ID | 11 | 3 | incremental |
| [ADEMPIERE.M_PACKAGELINE](../source/data-model/m/m_packageline.md) | 15 | M_PACKAGELINE_ID | 4 | 0 | incremental |
| [ADEMPIERE.M_PACKAGEMPS](../source/data-model/m/m_packagemps.md) | 23 | M_PACKAGEMPS_ID | 3 | 2 | incremental |
| [ADEMPIERE.M_PARTTYPE](../source/data-model/m/m_parttype.md) | 11 | M_PARTTYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.M_PERPETUALINV](../source/data-model/m/m_perpetualinv.md) | 20 | M_PERPETUALINV_ID | 2 | 1 | incremental |
| [ADEMPIERE.M_PRICELIST](../source/data-model/m/m_pricelist.md) | 20 | M_PRICELIST_ID | 2 | 19 | incremental |
| [ADEMPIERE.M_PRICELIST_TRL](../source/data-model/m/m_pricelist_trl.md) | 13 | AD_LANGUAGE, M_PRICELIST_ID | 6 | 0 | incremental |
| [ADEMPIERE.M_PRICELIST_VERSION](../source/data-model/m/m_pricelist_version.md) | 16 | M_PRICELIST_VERSION_ID | 3 | 5 | incremental |
| [ADEMPIERE.M_PRICELIST_VERSION_TRL](../source/data-model/m/m_pricelist_version_trl.md) | 12 | AD_LANGUAGE, M_PRICELIST_VERSION_ID | 6 | 0 | incremental |
| [ADEMPIERE.M_PRODUCT](../source/data-model/m/m_product.md) | 72 | M_PRODUCT_ID | 16 | 108 | full |
| [ADEMPIERE.M_PRODUCTDOWNLOAD](../source/data-model/m/m_productdownload.md) | 12 | M_PRODUCTDOWNLOAD_ID | 1 | 1 | incremental |
| [ADEMPIERE.M_PRODUCTION](../source/data-model/m/m_production.md) | 41 | M_PRODUCTION_ID | 17 | 4 | incremental |
| [ADEMPIERE.M_PRODUCTIONLINE](../source/data-model/m/m_productionline.md) | 21 | M_PRODUCTIONLINE_ID | 5 | 5 | incremental |
| [ADEMPIERE.M_PRODUCTIONLINEMA](../source/data-model/m/m_productionlinema.md) | 12 | M_PRODUCTIONLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | 2 | 0 | incremental |
| [ADEMPIERE.M_PRODUCTIONPLAN](../source/data-model/m/m_productionplan.md) | 16 | M_PRODUCTIONPLAN_ID | 3 | 1 | incremental |
| [ADEMPIERE.M_PRODUCTOPERATION](../source/data-model/m/m_productoperation.md) | 16 | M_PRODUCTOPERATION_ID | 1 | 2 | incremental |
| [ADEMPIERE.M_PRODUCTPRICE](../source/data-model/m/m_productprice.md) | 14 | M_PRODUCTPRICE_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK](../source/data-model/m/m_productpricevendorbreak.md) | 16 | M_PRODUCTPRICEVENDORBREAK_ID | 3 | 0 | incremental |
| [ADEMPIERE.M_PRODUCT_ACCT](../source/data-model/m/m_product_acct.md) | 34 | M_PRODUCT_ID, C_ACCTSCHEMA_ID | 26 | 0 | full |
| [ADEMPIERE.M_PRODUCT_BOM_OLD](../source/data-model/m/m_product_bom_old.md) | 15 | M_PRODUCT_BOM_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_PRODUCT_CATEGORY](../source/data-model/m/m_product_category.md) | 19 | M_PRODUCT_CATEGORY_ID | 3 | 15 | incremental |
| [ADEMPIERE.M_PRODUCT_CATEGORY_ACCT](../source/data-model/m/m_product_category_acct.md) | 37 | M_PRODUCT_CATEGORY_ID, C_ACCTSCHEMA_ID | 26 | 0 | full |
| [ADEMPIERE.M_PRODUCT_CATEGORY_TRL](../source/data-model/m/m_product_category_trl.md) | 13 | AD_LANGUAGE, M_PRODUCT_CATEGORY_ID | 6 | 0 | incremental |
| [ADEMPIERE.M_PRODUCT_PO](../source/data-model/m/m_product_po.md) | 32 | M_PRODUCT_ID, C_BPARTNER_ID | 6 | 0 | full |
| [ADEMPIERE.M_PRODUCT_QUALITYTEST](../source/data-model/m/m_product_qualitytest.md) | 12 | M_PRODUCT_QUALITYTEST_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_PRODUCT_TRL](../source/data-model/m/m_product_trl.md) | 14 | M_PRODUCT_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.M_PROMOTION](../source/data-model/m/m_promotion.md) | 13 | M_PROMOTION_ID | 1 | 5 | incremental |
| [ADEMPIERE.M_PROMOTIONDISTRIBUTION](../source/data-model/m/m_promotiondistribution.md) | 16 | M_PROMOTIONDISTRIBUTION_ID | 2 | 2 | incremental |
| [ADEMPIERE.M_PROMOTIONGROUP](../source/data-model/m/m_promotiongroup.md) | 11 | M_PROMOTIONGROUP_ID | 0 | 2 | incremental |
| [ADEMPIERE.M_PROMOTIONGROUPLINE](../source/data-model/m/m_promotiongroupline.md) | 11 | M_PROMOTIONGROUPLINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_PROMOTIONLINE](../source/data-model/m/m_promotionline.md) | 13 | M_PROMOTIONLINE_ID | 2 | 1 | incremental |
| [ADEMPIERE.M_PROMOTIONPRECONDITION](../source/data-model/m/m_promotionprecondition.md) | 21 | M_PROMOTIONPRECONDITION_ID | 6 | 0 | incremental |
| [ADEMPIERE.M_PROMOTIONREWARD](../source/data-model/m/m_promotionreward.md) | 20 | M_PROMOTIONREWARD_ID | 4 | 0 | incremental |
| [ADEMPIERE.M_QUALITYTEST](../source/data-model/m/m_qualitytest.md) | 12 | M_QUALITYTEST_ID | 0 | 2 | incremental |
| [ADEMPIERE.M_QUALITYTESTRESULT](../source/data-model/m/m_qualitytestresult.md) | 14 | M_QUALITYTESTRESULT_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_RELATEDPRODUCT](../source/data-model/m/m_relatedproduct.md) | 13 | M_PRODUCT_ID, RELATEDPRODUCT_ID, RELATEDPRODUCTTYPE | 2 | 0 | incremental |
| [ADEMPIERE.M_REPLENISH](../source/data-model/m/m_replenish.md) | 16 | M_PRODUCT_ID, M_WAREHOUSE_ID | 4 | 0 | full |
| [ADEMPIERE.M_REQUISITION](../source/data-model/m/m_requisition.md) | 27 | M_REQUISITION_ID | 4 | 2 | full |
| [ADEMPIERE.M_REQUISITIONLINE](../source/data-model/m/m_requisitionline.md) | 21 | M_REQUISITIONLINE_ID | 7 | 2 | incremental |
| [ADEMPIERE.M_RMA](../source/data-model/m/m_rma.md) | 31 | M_RMA_ID | 8 | 7 | full |
| [ADEMPIERE.M_RMALINE](../source/data-model/m/m_rmaline.md) | 23 | M_RMALINE_ID | 6 | 3 | full |
| [ADEMPIERE.M_RMATAX](../source/data-model/m/m_rmatax.md) | 15 | C_TAX_ID, M_RMA_ID | 3 | 0 | incremental |
| [ADEMPIERE.M_RMATYPE](../source/data-model/m/m_rmatype.md) | 12 | M_RMATYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.M_SERNOCTL](../source/data-model/m/m_sernoctl.md) | 16 | M_SERNOCTL_ID | 0 | 2 | incremental |
| [ADEMPIERE.M_SERNOCTLEXCLUDE](../source/data-model/m/m_sernoctlexclude.md) | 12 | M_SERNOCTLEXCLUDE_ID | 2 | 0 | incremental |
| [ADEMPIERE.M_SHIPPER](../source/data-model/m/m_shipper.md) | 14 | M_SHIPPER_ID | 3 | 13 | incremental |
| [ADEMPIERE.M_SHIPPERCFG](../source/data-model/m/m_shippercfg.md) | 19 | M_SHIPPERCFG_ID | 1 | 4 | incremental |
| [ADEMPIERE.M_SHIPPERLABELS](../source/data-model/m/m_shipperlabels.md) | 14 | M_SHIPPERLABELS_ID | 2 | 2 | incremental |
| [ADEMPIERE.M_SHIPPERLABELSCFG](../source/data-model/m/m_shipperlabelscfg.md) | 17 | M_SHIPPERLABELSCFG_ID | 1 | 1 | incremental |
| [ADEMPIERE.M_SHIPPERPACKAGING](../source/data-model/m/m_shipperpackaging.md) | 14 | M_SHIPPERPACKAGING_ID | 2 | 2 | incremental |
| [ADEMPIERE.M_SHIPPERPACKAGINGCFG](../source/data-model/m/m_shipperpackagingcfg.md) | 15 | M_SHIPPERPACKAGINGCFG_ID | 1 | 1 | incremental |
| [ADEMPIERE.M_SHIPPERPICKUPTYPES](../source/data-model/m/m_shipperpickuptypes.md) | 13 | M_SHIPPERPICKUPTYPES_ID | 2 | 2 | incremental |
| [ADEMPIERE.M_SHIPPERPICKUPTYPESCFG](../source/data-model/m/m_shipperpickuptypescfg.md) | 14 | M_SHIPPERPICKUPTYPESCFG_ID | 1 | 1 | incremental |
| [ADEMPIERE.M_SHIPPINGPROCESSOR](../source/data-model/m/m_shippingprocessor.md) | 14 | M_SHIPPINGPROCESSOR_ID | 1 | 3 | incremental |
| [ADEMPIERE.M_SHIPPINGPROCESSORCFG](../source/data-model/m/m_shippingprocessorcfg.md) | 19 | M_SHIPPINGPROCESSORCFG_ID | 0 | 2 | incremental |
| [ADEMPIERE.M_SHIPPINGTRANSACTION](../source/data-model/m/m_shippingtransaction.md) | 89 | M_SHIPPINGTRANSACTION_ID | 23 | 1 | incremental |
| [ADEMPIERE.M_SHIPPINGTRANSACTIONLINE](../source/data-model/m/m_shippingtransactionline.md) | 23 | M_SHIPPINGTRANSACTIONLINE_ID | 4 | 0 | incremental |
| [ADEMPIERE.M_STORAGEONHAND](../source/data-model/m/m_storageonhand.md) | 14 | M_PRODUCT_ID, M_LOCATOR_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | 3 | 0 | full |
| [ADEMPIERE.M_STORAGERESERVATION](../source/data-model/m/m_storagereservation.md) | 14 | M_PRODUCT_ID, M_WAREHOUSE_ID, ISSOTRX, M_ATTRIBUTESETINSTANCE_ID | 3 | 0 | full |
| [ADEMPIERE.M_SUBSTITUTE](../source/data-model/m/m_substitute.md) | 12 | M_PRODUCT_ID, SUBSTITUTE_ID | 4 | 0 | incremental |
| [ADEMPIERE.M_TRANSACTION](../source/data-model/m/m_transaction.md) | 21 | M_TRANSACTION_ID | 9 | 2 | incremental |
| [ADEMPIERE.M_TRANSACTIONALLOCATION](../source/data-model/m/m_transactionallocation.md) | 22 | M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE | 10 | 0 | incremental |
| [ADEMPIERE.M_WAREHOUSE](../source/data-model/m/m_warehouse.md) | 19 | M_WAREHOUSE_ID | 5 | 35 | full |
| [ADEMPIERE.M_WAREHOUSE_ACCT](../source/data-model/m/m_warehouse_acct.md) | 14 | M_WAREHOUSE_ID, C_ACCTSCHEMA_ID | 6 | 0 | full |
| [ADEMPIERE.PA_ACHIEVEMENT](../source/data-model/pa/pa_achievement.md) | 17 | PA_ACHIEVEMENT_ID | 1 | 0 | incremental |
| [ADEMPIERE.PA_BENCHMARK](../source/data-model/pa/pa_benchmark.md) | 13 | PA_BENCHMARK_ID | 0 | 2 | incremental |
| [ADEMPIERE.PA_BENCHMARKDATA](../source/data-model/pa/pa_benchmarkdata.md) | 14 | PA_BENCHMARKDATA_ID | 1 | 0 | incremental |
| [ADEMPIERE.PA_COLORSCHEMA](../source/data-model/pa/pa_colorschema.md) | 20 | PA_COLORSCHEMA_ID | 5 | 1 | incremental |
| [ADEMPIERE.PA_DASHBOARDCONTENT](../source/data-model/pa/pa_dashboardcontent.md) | 33 | PA_DASHBOARDCONTENT_ID | 8 | 5 | incremental |
| [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../source/data-model/pa/pa_dashboardcontent_access.md) | 12 | PA_DASHBOARDCONTENT_ACCESS_ID | 7 | 0 | incremental |
| [ADEMPIERE.PA_DASHBOARDCONTENT_TRL](../source/data-model/pa/pa_dashboardcontent_trl.md) | 15 | AD_LANGUAGE, PA_DASHBOARDCONTENT_ID | 2 | 0 | incremental |
| [ADEMPIERE.PA_DASHBOARDPREFERENCE](../source/data-model/pa/pa_dashboardpreference.md) | 17 | PA_DASHBOARDPREFERENCE_ID | 3 | 0 | incremental |
| [ADEMPIERE.PA_DOCUMENTSTATUS](../source/data-model/pa/pa_documentstatus.md) | 24 | PA_DOCUMENTSTATUS_ID | 11 | 2 | incremental |
| [ADEMPIERE.PA_DOCUMENTSTATUSACCESS](../source/data-model/pa/pa_documentstatusaccess.md) | 12 | PA_DOCUMENTSTATUSACCESS_ID | 3 | 0 | incremental |
| [ADEMPIERE.PA_DOCUMENTSTATUS_TRL](../source/data-model/pa/pa_documentstatus_trl.md) | 13 | PA_DOCUMENTSTATUS_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.PA_GOAL](../source/data-model/pa/pa_goal.md) | 29 | PA_GOAL_ID | 5 | 3 | incremental |
| [ADEMPIERE.PA_GOALRESTRICTION](../source/data-model/pa/pa_goalrestriction.md) | 17 | PA_GOALRESTRICTION_ID | 7 | 0 | incremental |
| [ADEMPIERE.PA_HIERARCHY](../source/data-model/pa/pa_hierarchy.md) | 20 | PA_HIERARCHY_ID | 8 | 1 | incremental |
| [ADEMPIERE.PA_MEASURE](../source/data-model/pa/pa_measure.md) | 22 | PA_MEASURE_ID | 6 | 2 | incremental |
| [ADEMPIERE.PA_MEASURECALC](../source/data-model/pa/pa_measurecalc.md) | 20 | PA_MEASURECALC_ID | 2 | 2 | incremental |
| [ADEMPIERE.PA_RATIO](../source/data-model/pa/pa_ratio.md) | 13 | PA_RATIO_ID | 1 | 3 | incremental |
| [ADEMPIERE.PA_RATIOELEMENT](../source/data-model/pa/pa_ratioelement.md) | 20 | PA_RATIOELEMENT_ID | 4 | 0 | incremental |
| [ADEMPIERE.PA_REPORT](../source/data-model/pa/pa_report.md) | 24 | PA_REPORT_ID | 8 | 0 | incremental |
| [ADEMPIERE.PA_REPORTCOLUMN](../source/data-model/pa/pa_reportcolumn.md) | 59 | PA_REPORTCOLUMN_ID | 15 | 3 | incremental |
| [ADEMPIERE.PA_REPORTCOLUMNSET](../source/data-model/pa/pa_reportcolumnset.md) | 12 | PA_REPORTCOLUMNSET_ID | 0 | 2 | incremental |
| [ADEMPIERE.PA_REPORTCOLUMN_TRL](../source/data-model/pa/pa_reportcolumn_trl.md) | 13 | PA_REPORTCOLUMN_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.PA_REPORTCUBE](../source/data-model/pa/pa_reportcube.md) | 31 | PA_REPORTCUBE_ID | 1 | 2 | full |
| [ADEMPIERE.PA_REPORTLINE](../source/data-model/pa/pa_reportline.md) | 31 | PA_REPORTLINE_ID | 5 | 6 | incremental |
| [ADEMPIERE.PA_REPORTLINESET](../source/data-model/pa/pa_reportlineset.md) | 12 | PA_REPORTLINESET_ID | 0 | 2 | incremental |
| [ADEMPIERE.PA_REPORTLINE_TRL](../source/data-model/pa/pa_reportline_trl.md) | 13 | PA_REPORTLINE_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.PA_REPORTSOURCE](../source/data-model/pa/pa_reportsource.md) | 36 | PA_REPORTSOURCE_ID | 11 | 0 | incremental |
| [ADEMPIERE.PA_SLA_CRITERIA](../source/data-model/pa/pa_sla_criteria.md) | 14 | PA_SLA_CRITERIA_ID | 0 | 1 | incremental |
| [ADEMPIERE.PA_SLA_GOAL](../source/data-model/pa/pa_sla_goal.md) | 21 | PA_SLA_GOAL_ID | 2 | 1 | incremental |
| [ADEMPIERE.PA_SLA_MEASURE](../source/data-model/pa/pa_sla_measure.md) | 17 | PA_SLA_MEASURE_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_COST_COLLECTOR](../source/data-model/pp/pp_cost_collector.md) | 47 | PP_COST_COLLECTOR_ID | 20 | 6 | incremental |
| [ADEMPIERE.PP_COST_COLLECTORMA](../source/data-model/pp/pp_cost_collectorma.md) | 12 | PP_COST_COLLECTORMA_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_MRP](../source/data-model/pp/pp_mrp.md) | 41 | PP_MRP_ID | 15 | 0 | incremental |
| [ADEMPIERE.PP_ORDER](../source/data-model/pp/pp_order.md) | 66 | PP_ORDER_ID | 17 | 10 | incremental |
| [ADEMPIERE.PP_ORDER_BOM](../source/data-model/pp/pp_order_bom.md) | 26 | PP_ORDER_BOM_ID | 5 | 2 | incremental |
| [ADEMPIERE.PP_ORDER_BOMLINE](../source/data-model/pp/pp_order_bomline.md) | 44 | PP_ORDER_BOMLINE_ID | 9 | 3 | incremental |
| [ADEMPIERE.PP_ORDER_BOMLINE_TRL](../source/data-model/pp/pp_order_bomline_trl.md) | 13 | AD_LANGUAGE, PP_ORDER_BOMLINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_BOM_TRL](../source/data-model/pp/pp_order_bom_trl.md) | 14 | AD_LANGUAGE, PP_ORDER_BOM_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_COST](../source/data-model/pp/pp_order_cost.md) | 24 | PP_ORDER_COST_ID | 7 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_NODE](../source/data-model/pp/pp_order_node.md) | 70 | PP_ORDER_NODE_ID | 16 | 7 | incremental |
| [ADEMPIERE.PP_ORDER_NODENEXT](../source/data-model/pp/pp_order_nodenext.md) | 19 | PP_ORDER_NODENEXT_ID | 6 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_NODE_ASSET](../source/data-model/pp/pp_order_node_asset.md) | 13 | PP_ORDER_NODE_ASSET_ID | 4 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_NODE_PRODUCT](../source/data-model/pp/pp_order_node_product.md) | 17 | PP_ORDER_NODE_PRODUCT_ID | 4 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_NODE_TRL](../source/data-model/pp/pp_order_node_trl.md) | 14 | AD_LANGUAGE, PP_ORDER_NODE_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_ORDER_WORKFLOW](../source/data-model/pp/pp_order_workflow.md) | 47 | PP_ORDER_WORKFLOW_ID | 9 | 5 | incremental |
| [ADEMPIERE.PP_ORDER_WORKFLOW_TRL](../source/data-model/pp/pp_order_workflow_trl.md) | 14 | AD_LANGUAGE, PP_ORDER_WORKFLOW_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_PRODUCT_BOM](../source/data-model/pp/pp_product_bom.md) | 25 | PP_PRODUCT_BOM_ID | 4 | 8 | incremental |
| [ADEMPIERE.PP_PRODUCT_BOMLINE](../source/data-model/pp/pp_product_bomline.md) | 32 | PP_PRODUCT_BOMLINE_ID | 5 | 1 | incremental |
| [ADEMPIERE.PP_PRODUCT_BOMLINE_TRL](../source/data-model/pp/pp_product_bomline_trl.md) | 13 | AD_LANGUAGE, PP_PRODUCT_BOMLINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_PRODUCT_BOM_TRL](../source/data-model/pp/pp_product_bom_trl.md) | 14 | AD_LANGUAGE, PP_PRODUCT_BOM_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_PRODUCT_PLANNING](../source/data-model/pp/pp_product_planning.md) | 34 | PP_PRODUCT_PLANNING_ID | 7 | 0 | incremental |
| [ADEMPIERE.PP_WF_NODE_ASSET](../source/data-model/pp/pp_wf_node_asset.md) | 12 | PP_WF_NODE_ASSET_ID | 2 | 0 | incremental |
| [ADEMPIERE.PP_WF_NODE_PRODUCT](../source/data-model/pp/pp_wf_node_product.md) | 17 | PP_WF_NODE_PRODUCT_ID | 3 | 0 | incremental |
| [ADEMPIERE.QM_SPECIFICATION](../source/data-model/qm/qm_specification.md) | 18 | QM_SPECIFICATION_ID | 4 | 1 | incremental |
| [ADEMPIERE.QM_SPECIFICATIONLINE](../source/data-model/qm/qm_specificationline.md) | 17 | QM_SPECIFICATIONLINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.R_CATEGORY](../source/data-model/r/r_category.md) | 13 | R_CATEGORY_ID | 1 | 3 | incremental |
| [ADEMPIERE.R_CATEGORYUPDATES](../source/data-model/r/r_categoryupdates.md) | 11 | AD_USER_ID, R_CATEGORY_ID | 2 | 0 | incremental |
| [ADEMPIERE.R_CONTACTINTEREST](../source/data-model/r/r_contactinterest.md) | 12 | AD_USER_ID, R_INTERESTAREA_ID | 2 | 0 | full |
| [ADEMPIERE.R_GROUP](../source/data-model/r/r_group.md) | 15 | R_GROUP_ID | 3 | 3 | incremental |
| [ADEMPIERE.R_GROUPUPDATES](../source/data-model/r/r_groupupdates.md) | 11 | AD_USER_ID, R_GROUP_ID | 2 | 0 | incremental |
| [ADEMPIERE.R_INTERESTAREA](../source/data-model/r/r_interestarea.md) | 13 | R_INTERESTAREA_ID | 0 | 2 | incremental |
| [ADEMPIERE.R_ISSUEKNOWN](../source/data-model/r/r_issueknown.md) | 21 | R_ISSUEKNOWN_ID | 3 | 1 | incremental |
| [ADEMPIERE.R_ISSUEPROJECT](../source/data-model/r/r_issueproject.md) | 16 | R_ISSUEPROJECT_ID | 2 | 2 | incremental |
| [ADEMPIERE.R_ISSUERECOMMENDATION](../source/data-model/r/r_issuerecommendation.md) | 12 | R_ISSUERECOMMENDATION_ID | 0 | 1 | incremental |
| [ADEMPIERE.R_ISSUESOURCE](../source/data-model/r/r_issuesource.md) | 13 | R_ISSUESOURCE_ID | 3 | 0 | incremental |
| [ADEMPIERE.R_ISSUESTATUS](../source/data-model/r/r_issuestatus.md) | 11 | R_ISSUESTATUS_ID | 0 | 1 | incremental |
| [ADEMPIERE.R_ISSUESYSTEM](../source/data-model/r/r_issuesystem.md) | 14 | R_ISSUESYSTEM_ID | 1 | 2 | incremental |
| [ADEMPIERE.R_ISSUEUSER](../source/data-model/r/r_issueuser.md) | 12 | R_ISSUEUSER_ID | 1 | 2 | incremental |
| [ADEMPIERE.R_MAILTEXT](../source/data-model/r/r_mailtext.md) | 15 | R_MAILTEXT_ID | 0 | 15 | incremental |
| [ADEMPIERE.R_MAILTEXT_TRL](../source/data-model/r/r_mailtext_trl.md) | 16 | R_MAILTEXT_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.R_REQUEST](../source/data-model/r/r_request.md) | 66 | R_REQUEST_ID | 27 | 6 | incremental |
| [ADEMPIERE.R_REQUESTACTION](../source/data-model/r/r_requestaction.md) | 46 | R_REQUESTACTION_ID | 20 | 0 | incremental |
| [ADEMPIERE.R_REQUESTPROCESSOR](../source/data-model/r/r_requestprocessor.md) | 24 | R_REQUESTPROCESSOR_ID | 3 | 1 | incremental |
| [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE](../source/data-model/r/r_requestprocessor_route.md) | 14 | R_REQUESTPROCESSOR_ROUTE_ID | 3 | 0 | incremental |
| [ADEMPIERE.R_REQUESTTYPE](../source/data-model/r/r_requesttype.md) | 25 | R_REQUESTTYPE_ID | 1 | 9 | incremental |
| [ADEMPIERE.R_REQUESTTYPEUPDATES](../source/data-model/r/r_requesttypeupdates.md) | 11 | AD_USER_ID, R_REQUESTTYPE_ID | 2 | 0 | incremental |
| [ADEMPIERE.R_REQUESTUPDATE](../source/data-model/r/r_requestupdate.md) | 17 | R_REQUESTUPDATE_ID | 2 | 0 | incremental |
| [ADEMPIERE.R_REQUESTUPDATES](../source/data-model/r/r_requestupdates.md) | 11 | AD_USER_ID, R_REQUEST_ID | 2 | 0 | incremental |
| [ADEMPIERE.R_RESOLUTION](../source/data-model/r/r_resolution.md) | 12 | R_RESOLUTION_ID | 0 | 2 | incremental |
| [ADEMPIERE.R_STANDARDRESPONSE](../source/data-model/r/r_standardresponse.md) | 11 | R_STANDARDRESPONSE_ID | 0 | 1 | incremental |
| [ADEMPIERE.R_STATUS](../source/data-model/r/r_status.md) | 23 | R_STATUS_ID | 3 | 4 | full |
| [ADEMPIERE.R_STATUSCATEGORY](../source/data-model/r/r_statuscategory.md) | 13 | R_STATUSCATEGORY_ID | 0 | 2 | incremental |
| [ADEMPIERE.SSO_PRINCIPALCONFIG](../source/data-model/sso/sso_principalconfig.md) | 20 | SSO_PRINCIPALCONFIG_ID | 0 | 0 | incremental |
| [ADEMPIERE.S_EXPENSETYPE](../source/data-model/s/s_expensetype.md) | 16 | S_EXPENSETYPE_ID | 3 | 1 | incremental |
| [ADEMPIERE.S_RESOURCE](../source/data-model/s/s_resource.md) | 24 | S_RESOURCE_ID | 3 | 11 | incremental |
| [ADEMPIERE.S_RESOURCEASSIGNMENT](../source/data-model/s/s_resourceassignment.md) | 16 | S_RESOURCEASSIGNMENT_ID | 1 | 3 | incremental |
| [ADEMPIERE.S_RESOURCETYPE](../source/data-model/s/s_resourcetype.md) | 29 | S_RESOURCETYPE_ID | 3 | 1 | incremental |
| [ADEMPIERE.S_RESOURCEUNAVAILABLE](../source/data-model/s/s_resourceunavailable.md) | 13 | S_RESOURCEUNAVAILABLE_ID | 1 | 0 | incremental |
| [ADEMPIERE.S_TIMEEXPENSE](../source/data-model/s/s_timeexpense.md) | 21 | S_TIMEEXPENSE_ID | 3 | 1 | full |
| [ADEMPIERE.S_TIMEEXPENSELINE](../source/data-model/s/s_timeexpenseline.md) | 39 | S_TIMEEXPENSELINE_ID | 14 | 1 | full |
| [ADEMPIERE.S_TIMETYPE](../source/data-model/s/s_timetype.md) | 12 | S_TIMETYPE_ID | 0 | 1 | incremental |
| [ADEMPIERE.S_TRAINING](../source/data-model/s/s_training.md) | 19 | S_TRAINING_ID | 3 | 1 | incremental |
| [ADEMPIERE.S_TRAINING_CLASS](../source/data-model/s/s_training_class.md) | 13 | S_TRAINING_CLASS_ID | 2 | 0 | incremental |
| [ADEMPIERE.TEST](../source/data-model/other/test.md) | 36 | TEST_ID | 2 | 0 | full |
| [ADEMPIERE.TESTUU](../source/data-model/other/testuu.md) | 12 | TESTUU_UU | 4 | 3 | full |
| [ADEMPIERE.TESTUUDET](../source/data-model/other/testuudet.md) | 12 | TESTUUDET_UU | 6 | 0 | incremental |
| [ADEMPIERE.TESTUU_TRL](../source/data-model/testuu/testuu_trl.md) | 14 | AD_LANGUAGE, TESTUU_UU | 6 | 0 | incremental |
| [ADEMPIERE.T_REPORT](../source/tables/adempiere.t_report.md) | 40 | AD_PINSTANCE_ID, PA_REPORTLINE_ID, RECORD_ID, FACT_ACCT_ID | 2 | 0 | full |
| [ADEMPIERE.U_BLACKLISTCHEQUE](../source/data-model/u/u_blacklistcheque.md) | 11 | U_BLACKLISTCHEQUE_ID | 0 | 0 | incremental |
| [ADEMPIERE.U_POSTERMINAL](../source/data-model/u/u_posterminal.md) | 37 | U_POSTERMINAL_ID | 15 | 0 | incremental |
| [ADEMPIERE.U_ROLEMENU](../source/data-model/u/u_rolemenu.md) | 11 | U_ROLEMENU_ID | 2 | 0 | incremental |
| [ADEMPIERE.U_WEBMENU](../source/data-model/u/u_webmenu.md) | 20 | U_WEBMENU_ID | 1 | 2 | incremental |
| [ADEMPIERE.U_WEB_PROPERTIES](../source/data-model/u/u_web_properties.md) | 11 | U_WEB_PROPERTIES_ID | 0 | 0 | incremental |
| [ADEMPIERE.WS_WEBSERVICE](../source/data-model/ws/ws_webservice.md) | 13 | WS_WEBSERVICE_ID | 0 | 2 | incremental |
| [ADEMPIERE.WS_WEBSERVICEFIELDINPUT](../source/data-model/ws/ws_webservicefieldinput.md) | 17 | WS_WEBSERVICEFIELDINPUT_ID | 4 | 0 | incremental |
| [ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT](../source/data-model/ws/ws_webservicefieldoutput.md) | 11 | WS_WEBSERVICEFIELDOUTPUT_ID | 2 | 0 | incremental |
| [ADEMPIERE.WS_WEBSERVICEMETHOD](../source/data-model/ws/ws_webservicemethod.md) | 14 | WS_WEBSERVICEMETHOD_ID | 1 | 1 | incremental |
| [ADEMPIERE.WS_WEBSERVICETYPE](../source/data-model/ws/ws_webservicetype.md) | 17 | WS_WEBSERVICETYPE_ID | 3 | 4 | incremental |
| [ADEMPIERE.WS_WEBSERVICETYPEACCESS](../source/data-model/ws/ws_webservicetypeaccess.md) | 11 | AD_ROLE_ID, WS_WEBSERVICETYPE_ID | 2 | 0 | incremental |
| [ADEMPIERE.WS_WEBSERVICE_PARA](../source/data-model/ws/ws_webservice_para.md) | 13 | WS_WEBSERVICE_PARA_ID | 1 | 0 | incremental |
| [ADEMPIERE.W_ADVERTISEMENT](../source/data-model/w/w_advertisement.md) | 28 | W_ADVERTISEMENT_ID | 4 | 0 | incremental |
| [ADEMPIERE.W_BASKET](../source/data-model/w/w_basket.md) | 14 | W_BASKET_ID | 3 | 1 | incremental |
| [ADEMPIERE.W_BASKETLINE](../source/data-model/w/w_basketline.md) | 16 | W_BASKETLINE_ID | 2 | 0 | incremental |
| [ADEMPIERE.W_CLICK](../source/data-model/w/w_click.md) | 19 | W_CLICK_ID | 2 | 0 | incremental |
| [ADEMPIERE.W_CLICKCOUNT](../source/data-model/w/w_clickcount.md) | 13 | W_CLICKCOUNT_ID | 1 | 2 | incremental |
| [ADEMPIERE.W_COUNTER](../source/data-model/w/w_counter.md) | 19 | W_COUNTER_ID | 2 | 0 | incremental |
| [ADEMPIERE.W_COUNTERCOUNT](../source/data-model/w/w_countercount.md) | 13 | W_COUNTERCOUNT_ID | 1 | 2 | incremental |
| [ADEMPIERE.W_MAILMSG](../source/data-model/w/w_mailmsg.md) | 17 | W_MAILMSG_ID | 1 | 2 | incremental |
| [ADEMPIERE.W_MAILMSG_TRL](../source/data-model/w/w_mailmsg_trl.md) | 15 | W_MAILMSG_ID, AD_LANGUAGE | 2 | 0 | incremental |
| [ADEMPIERE.W_STORE](../source/data-model/w/w_store.md) | 43 | W_STORE_ID | 5 | 2 | incremental |
| [ADEMPIERE.W_STORE_TRL](../source/data-model/w/w_store_trl.md) | 20 | W_STORE_ID, AD_LANGUAGE | 2 | 0 | incremental |

PII candidates is given for 72 of 849 rows only: [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../source/data-model/ad/ad_authorizationaccount.md) (EMAIL, REFRESHTOKEN, ACCESSTOKENTIMESTAMP, ACCESSTOKEN); [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL](../source/data-model/ad/ad_authorizationcredential.md) (AUTHORIZATIONCLIENTSECRET); [ADEMPIERE.AD_AUTHORIZATIONPROVIDER](../source/data-model/ad/ad_authorizationprovider.md) (TOKENENDPOINT); [ADEMPIERE.AD_CLIENT](../source/data-model/ad/ad_client.md) (REQUESTEMAIL, EMAILTEST, ISSERVEREMAIL, AD_PASSWORDRULE_ID); [ADEMPIERE.AD_FORM](../source/data-model/ad/ad_form.md) (CLASSNAME); [ADEMPIERE.AD_ISSUE](../source/data-model/ad/ad_issue.md) (SUPPORTEMAIL, DBADDRESS, SOURCECLASSNAME); [ADEMPIERE.AD_ORGINFO](../source/data-model/ad/ad_orginfo.md) (PHONE, PHONE2, EMAIL); [ADEMPIERE.AD_PACKAGE_EXP](../source/data-model/ad/ad_package_exp.md) (EMAIL); [ADEMPIERE.AD_PACKAGE_IMP](../source/data-model/ad/ad_package_imp.md) (EMAIL); [ADEMPIERE.AD_PACKAGE_IMP_INST](../source/data-model/ad/ad_package_imp_inst.md) (EMAIL); [ADEMPIERE.AD_PASSWORDRULE](../source/data-model/ad/ad_passwordrule.md) (AD_PASSWORDRULE_ID, AD_PASSWORDRULE_UU, DAYS_REUSE_PASSWORD); [ADEMPIERE.AD_PASSWORD_HISTORY](../source/data-model/ad/ad_password_history.md) (AD_PASSWORD_HISTORY_ID, PASSWORD, DATEPASSWORDCHANGED, AD_PASSWORD_HISTORY_UU); [ADEMPIERE.AD_PRINTFORM](../source/data-model/ad/ad_printform.md) (INVOICE_MAILTEXT_ID, REMITTANCE_MAILTEXT_ID); [ADEMPIERE.AD_PRINTFORMAT](../source/data-model/ad/ad_printformat.md) (CLASSNAME); [ADEMPIERE.AD_PRINTFORMATITEM](../source/data-model/ad/ad_printformatitem.md) (ISSUPPRESSNULL); [ADEMPIERE.AD_PRINTHEADERFOOTER](../source/data-model/ad/ad_printheaderfooter.md) (SOURCECLASSNAME); [ADEMPIERE.AD_PROCESS](../source/data-model/ad/ad_process.md) (CLASSNAME); [ADEMPIERE.AD_REPLICATION](../source/data-model/ad/ad_replication.md) (HOSTADDRESS); [ADEMPIERE.AD_SMTP](../source/data-model/ad/ad_smtp.md) (EMAILTEST, USEDBYEMAILORDOMAIN); [ADEMPIERE.AD_STORAGEPROVIDER](../source/data-model/ad/ad_storageprovider.md) (PASSWORD); [ADEMPIERE.AD_SYSTEM](../source/data-model/ad/ad_system.md) (PASSWORD, DBADDRESS, SUPPORTEMAIL); [ADEMPIERE.AD_TOOLBARBUTTON](../source/data-model/ad/ad_toolbarbutton.md) (ACTIONCLASSNAME, CLASSNAME); [ADEMPIERE.AD_USER](../source/data-model/ad/ad_user.md) (PASSWORD, EMAIL, EMAILUSER, EMAILUSERPW, PHONE, PHONE2, BIRTHDAY, EMAILVERIFY, EMAILVERIFYDATE, DATEPASSWORDCHANGED, ISNOPASSWORDRESET); [ADEMPIERE.AD_USERMAIL](../source/data-model/ad/ad_usermail.md) (EMAILFROM); [ADEMPIERE.AD_WF_NODE](../source/data-model/ad/ad_wf_node.md) (EMAILRECIPIENT, EMAIL, ISATTACHEDDOCUMENTTOEMAIL); [ADEMPIERE.A_ASSET_DELIVERY](../source/data-model/a/a_asset_delivery.md) (EMAIL); [ADEMPIERE.A_ASSET_TRANSFER](../source/data-model/a/a_asset_transfer.md) (A_DISPOSAL_LOSS_NEW, A_DISPOSAL_LOSS_NEW_ACCT); [ADEMPIERE.A_DEPRECIATION_EXP](../source/data-model/a/a_depreciation_exp.md) (A_ACCOUNT_NUMBER_ACCT); [ADEMPIERE.CM_ACCESSNEWSCHANNEL](../source/data-model/cm/cm_accessnewschannel.md) (CM_ACCESSNEWSCHANNEL_UU); [ADEMPIERE.CM_BROADCASTSERVER](../source/data-model/cm/cm_broadcastserver.md) (IP_ADDRESS); [ADEMPIERE.CM_MEDIA_SERVER](../source/data-model/cm/cm_media_server.md) (IP_ADDRESS, PASSWORD); [ADEMPIERE.CM_WIKITOKEN](../source/data-model/cm/cm_wikitoken.md) (CM_WIKITOKEN_ID, TOKENTYPE, CM_WIKITOKEN_UU); [ADEMPIERE.C_ADDRESSTRANSACTION](../source/data-model/c/c_addresstransaction.md) (ADDRESS1, ADDRESS2, ADDRESS3, ADDRESS4, C_ADDRESSTRANSACTION_ID, C_ADDRESSTRANSACTION_UU, C_ADDRESSVALIDATION_ID, ADDRESS5); [ADEMPIERE.C_ADDRESSVALIDATION](../source/data-model/c/c_addressvalidation.md) (C_ADDRESSVALIDATION_ID, C_ADDRESSVALIDATION_UU, C_ADDRESSVALIDATIONCFG_ID, CONNECTIONPASSWORD); [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../source/data-model/c/c_addressvalidationcfg.md) (ADDRESSVALIDATIONCLASS, C_ADDRESSVALIDATIONCFG_ID, C_ADDRESSVALIDATIONCFG_UU, HOSTADDRESS, PROXYADDRESS, PROXYPASSWORD); [ADEMPIERE.C_BANKACCOUNT](../source/data-model/c/c_bankaccount.md) (IBAN); [ADEMPIERE.C_BANKACCOUNT_PROCESSOR](../source/data-model/c/c_bankaccount_processor.md) (PASSWORD); [ADEMPIERE.C_BANKSTATEMENTLOADER](../source/data-model/c/c_bankstatementloader.md) (PASSWORD, HOSTADDRESS, PROXYADDRESS, PROXYPASSWORD); [ADEMPIERE.C_BANKSTATEMENTMATCHER](../source/data-model/c/c_bankstatementmatcher.md) (CLASSNAME); [ADEMPIERE.C_BPARTNER](../source/data-model/c/c_bpartner.md) (SENDEMAIL); [ADEMPIERE.C_BPARTNER_LOCATION](../source/data-model/c/c_bpartner_location.md) (PHONE, PHONE2, CUSTOMERADDRESSID); [ADEMPIERE.C_BP_BANKACCOUNT](../source/data-model/c/c_bp_bankaccount.md) (CREDITCARDTYPE, CREDITCARDNUMBER, CREDITCARDVV, CREDITCARDEXPMM, CREDITCARDEXPYY, A_STREET, A_EMAIL, A_IDENT_SSN, IBAN); [ADEMPIERE.C_BP_EDI](../source/data-model/c/c_bp_edi.md) (EMAIL_TO, EMAIL_FROM, EMAIL_FROM_UID, EMAIL_FROM_PWD, EMAIL_ERROR_TO, EMAIL_INFO_TO); [ADEMPIERE.C_COUNTRY](../source/data-model/c/c_country.md) (EXPRESSIONPHONE, ISADDRESSLINESREVERSE, ISADDRESSLINESLOCALREVERSE, ISPOSTCODELOOKUP, LOOKUPCLASSNAME, LOOKUPPASSWORD, PLACEHOLDERADDRESS1, PLACEHOLDERADDRESS2, PLACEHOLDERADDRESS3, PLACEHOLDERADDRESS4, PLACEHOLDERADDRESS5); [ADEMPIERE.C_COUNTRY_TRL](../source/data-model/c/c_country_trl.md) (PLACEHOLDERADDRESS1, PLACEHOLDERADDRESS2, PLACEHOLDERADDRESS3, PLACEHOLDERADDRESS4, PLACEHOLDERADDRESS5); [ADEMPIERE.C_GREETING](../source/data-model/c/c_greeting.md) (ISFIRSTNAMEONLY); [ADEMPIERE.C_INVOICE](../source/data-model/c/c_invoice.md) (SENDEMAIL); [ADEMPIERE.C_LOCATION](../source/data-model/c/c_location.md) (ADDRESS1, ADDRESS2, ADDRESS3, ADDRESS4, VALIDATEADDRESS, C_ADDRESSVALIDATION_ID, ADDRESS5); [ADEMPIERE.C_ORDER](../source/data-model/c/c_order.md) (SENDEMAIL); [ADEMPIERE.C_PAYMENT](../source/data-model/c/c_payment.md) (CREDITCARDTYPE, CREDITCARDNUMBER, CREDITCARDVV, CREDITCARDEXPMM, CREDITCARDEXPYY, A_STREET, A_IDENT_SSN, A_EMAIL, CUSTOMERADDRESSID, IBAN); [ADEMPIERE.C_PAYMENTPROCESSOR](../source/data-model/c/c_paymentprocessor.md) (HOSTADDRESS, PROXYADDRESS, PROXYPASSWORD); [ADEMPIERE.C_PAYMENTTRANSACTION](../source/data-model/c/c_paymenttransaction.md) (A_EMAIL, A_IDENT_SSN, A_STREET, CREDITCARDEXPMM, CREDITCARDEXPYY, CREDITCARDNUMBER, CREDITCARDTYPE, CREDITCARDVV, CUSTOMERADDRESSID, IBAN); [ADEMPIERE.C_POSPAYMENT](../source/data-model/c/c_pospayment.md) (CREDITCARDNUMBER, CREDITCARDTYPE, IBAN); [ADEMPIERE.DD_ORDER](../source/data-model/dd/dd_order.md) (SENDEMAIL); [ADEMPIERE.EXP_PROCESSOR](../source/data-model/exp/exp_processor.md) (PASSWORDINFO); [ADEMPIERE.IMP_PROCESSOR](../source/data-model/imp/imp_processor.md) (PASSWORDINFO); [ADEMPIERE.MFA_REGISTRATION](../source/data-model/mfa/mfa_registration.md) (MFASECRET, MFALASTSECRET); [ADEMPIERE.M_INOUT](../source/data-model/m/m_inout.md) (SENDEMAIL, ISALTERNATERETURNADDRESS); [ADEMPIERE.M_PACKAGE](../source/data-model/m/m_package.md) (HOMEDELIVERYPREMIUMPHONE, HOLDADDRESS_ID); [ADEMPIERE.M_SHIPPINGPROCESSOR](../source/data-model/m/m_shippingprocessor.md) (CONNECTIONPASSWORD); [ADEMPIERE.M_SHIPPINGPROCESSORCFG](../source/data-model/m/m_shippingprocessorcfg.md) (HOSTADDRESS, PROXYADDRESS, PROXYPASSWORD); [ADEMPIERE.M_SHIPPINGTRANSACTION](../source/data-model/m/m_shippingtransaction.md) (HOMEDELIVERYPREMIUMPHONE, ISALTERNATERETURNADDRESS, HOLDADDRESS_ID); [ADEMPIERE.PA_SLA_CRITERIA](../source/data-model/pa/pa_sla_criteria.md) (CLASSNAME); [ADEMPIERE.R_ISSUEKNOWN](../source/data-model/r/r_issueknown.md) (SOURCECLASSNAME); [ADEMPIERE.R_ISSUESYSTEM](../source/data-model/r/r_issuesystem.md) (DBADDRESS); [ADEMPIERE.R_REQUESTTYPE](../source/data-model/r/r_requesttype.md) (ISEMAILWHENOVERDUE, ISEMAILWHENDUE); [ADEMPIERE.SSO_PRINCIPALCONFIG](../source/data-model/sso/sso_principalconfig.md) (SSO_APPLICATIONSECRETKEY); [ADEMPIERE.W_BASKET](../source/data-model/w/w_basket.md) (EMAIL); [ADEMPIERE.W_CLICK](../source/data-model/w/w_click.md) (EMAIL); [ADEMPIERE.W_COUNTER](../source/data-model/w/w_counter.md) (EMAIL); [ADEMPIERE.W_STORE](../source/data-model/w/w_store.md) (WSTOREEMAIL, EMAILHEADER, EMAILFOOTER, WEBORDEREMAIL); [ADEMPIERE.W_STORE_TRL](../source/data-model/w/w_store_trl.md) (EMAILHEADER, EMAILFOOTER).

Description is given for 41 of 849 rows only: [ADEMPIERE.AD_ATTRIBUTE](../source/data-model/ad/ad_attribute.md) (User Defined Attributes); [ADEMPIERE.AD_ATTRIBUTE_VALUE](../source/data-model/ad/ad_attribute_value.md) (Values for user defined attributes); [ADEMPIERE.AD_COLUMN](../source/data-model/ad/ad_column.md) (AD Column definition); [ADEMPIERE.AD_FIND](../source/data-model/ad/ad_find.md) (Search Window); [ADEMPIERE.AD_ISSUE](../source/data-model/ad/ad_issue.md) (Compiere Automatic Issue Reporting); [ADEMPIERE.AD_PINSTANCE](../source/data-model/ad/ad_pinstance.md) (Internal Process Table); [ADEMPIERE.AD_REGISTRATION](../source/data-model/ad/ad_registration.md) (System Registration (Singeton)); [ADEMPIERE.AD_ROLE_ORGACCESS](../source/data-model/ad/ad_role_orgaccess.md) (Base For OrgList); [ADEMPIERE.AD_TABLE](../source/data-model/ad/ad_table.md) (AD_Table definition); [ADEMPIERE.AD_TREEBAR](../source/data-model/ad/ad_treebar.md) (User Shortcuts); [ADEMPIERE.AD_TREENODE](../source/data-model/ad/ad_treenode.md) (Generic TreeNodes); [ADEMPIERE.AD_TREENODEBP](../source/data-model/ad/ad_treenodebp.md) (TreeNodes for Business Partners); [ADEMPIERE.AD_TREENODECMC](../source/data-model/ad/ad_treenodecmc.md) (Contariner Tree Nodes); [ADEMPIERE.AD_TREENODECMM](../source/data-model/ad/ad_treenodecmm.md) (Media Tree Nodes); [ADEMPIERE.AD_TREENODECMS](../source/data-model/ad/ad_treenodecms.md) (Container Stage Tree Nodes); [ADEMPIERE.AD_TREENODECMT](../source/data-model/ad/ad_treenodecmt.md) (Template Tree Nodes); [ADEMPIERE.AD_TREENODEMM](../source/data-model/ad/ad_treenodemm.md) (TreeNodes for Menues); [ADEMPIERE.AD_TREENODEPR](../source/data-model/ad/ad_treenodepr.md) (TreeNodes for Products); [ADEMPIERE.AD_TREENODEU1](../source/data-model/ad/ad_treenodeu1.md) (User Defined Tree Nodes 3); [ADEMPIERE.AD_TREENODEU2](../source/data-model/ad/ad_treenodeu2.md) (User Defined Tree Nodes 4); [ADEMPIERE.C_ALLOCATIONLINE](../source/data-model/c/c_allocationline.md) (The total of Amount+DiscountAmt+WriteOffAmt is the receivables/payables); [ADEMPIERE.C_BANKACCOUNT](../source/data-model/c/c_bankaccount.md) (Own Bank Account); [ADEMPIERE.C_BP_BANKACCOUNT](../source/data-model/c/c_bp_bankaccount.md) (Default Payment Info); [ADEMPIERE.C_ELEMENT](../source/data-model/c/c_element.md) (Defines the element of an account key); [ADEMPIERE.C_ELEMENTVALUE](../source/data-model/c/c_elementvalue.md) (Element Values); [ADEMPIERE.C_ORDER](../source/data-model/c/c_order.md) (Sales & Purchase Order); [ADEMPIERE.C_PAYMENT](../source/data-model/c/c_payment.md) (The Payment Line); [ADEMPIERE.C_PAYMENTBATCH](../source/data-model/c/c_paymentbatch.md) (For Batch Processing (usually payments or direct debit)); [ADEMPIERE.C_PAYMENTPROCESSOR](../source/data-model/c/c_paymentprocessor.md) (Process Definition for Payments/Receipts (Check, CC, etc.)); [ADEMPIERE.C_PAYSELECTION](../source/data-model/c/c_payselection.md) (Default values for PaySelectionLine); [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../source/data-model/c/c_revenuerecognition_plan.md) (Based on on Plan, the GL Journals are generated); [ADEMPIERE.C_WITHHOLDING](../source/data-model/c/c_withholding.md) (Withholding Certificate); [ADEMPIERE.M_CHANGENOTICE](../source/data-model/m/m_changenotice.md) (Change Notice); [ADEMPIERE.M_CHANGEREQUEST](../source/data-model/m/m_changerequest.md) (Change Request); [ADEMPIERE.M_DISCOUNTSCHEMA](../source/data-model/m/m_discountschema.md) (Trade Discount); [ADEMPIERE.M_INOUT](../source/data-model/m/m_inout.md) (Shipment & Customer Returns, Receipts & Vendor Returns); [ADEMPIERE.M_INVENTORY](../source/data-model/m/m_inventory.md) (Physical Incentory); [ADEMPIERE.M_MOVEMENT](../source/data-model/m/m_movement.md) (Internal Inventory Movements); [ADEMPIERE.M_PRODUCTION](../source/data-model/m/m_production.md) (Receipts & Vendor Returns); [ADEMPIERE.M_PRODUCTIONLINE](../source/data-model/m/m_productionline.md) (The actual quantities (BOM = planned)); [ADEMPIERE.T_REPORT](../source/tables/adempiere.t_report.md) (Temporary Store for Report Data).

> ⚠️ Tables without a primary key keep every row in silver and cannot use key-set deletes: ADEMPIERE.AD_TABLEVALRULE, ADEMPIERE.A_FUNDINGMODE_ACCT, ADEMPIERE.CREATE$JAVA$LOB$TABLE, ADEMPIERE.DBREPLICASYNCVERIFIER, ADEMPIERE.FACT_ACCT_SUMMARY, ADEMPIERE.JAVA$CLASS$MD5$TABLE.

## Refused tables

| Table | Reasons |
|---|---|
| ADEMPIERE.C_CONVERSION_RATE | MULTIPLYRATE (NUMBER): unconstrained NUMBER whose data uses precision 39, scale 38: more digits than Iceberg's 38 (a stored division result?)<br>DIVIDERATE (NUMBER): unconstrained NUMBER whose data uses precision 40, scale 39: more digits than Iceberg's 38 (a stored division result?) |

The systems these tables come from, with connection, refresh, volume and class: [Source systems](../source/systems.md).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="source-description" -->
<!-- What the source system is, who owns it, how it is accessed, and any known data issues. -->
<!-- /ekos:manual -->
