---
title: "SLAs and data contracts"
order: 82
ekos_generated: true
doc_id: SA-NFR
purpose: "ISO/IEC 25010 characteristics with their target and what is measured."
owner: "Solution Architect"
status: generated
version: 2.124312
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# SLAs and data contracts

## Data contracts (generated)

What each silver table guarantees to its consumers, derived from the source constraints it is tested against. A change that would break a contract arrives as a proposal, not as a silent change. Every contract has this form (EKOS RFC 0298 R5: said once; each table's own values are below and its tests on its page):

```yaml
relation: <silver table>
source: <source table>
grain: <its key, or every source row>
refresh: 0 * * * * (<load mode>)
not_null: <columns tested not null>
references: <relationships tests>
accepted_values: <value lists, with labels>
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

| Silver table | Source | Grain | Refresh | Not null | References | Value lists |
|---|---|---|---|---|---|---|
| [ADEMPIERE__AD_ALERT](../target/silver/tables/adempiere__ad_alert.md) | ADEMPIERE.AD_ALERT | AD_ALERT_ID | full | 14 | 1 | 0 |
| [ADEMPIERE__AD_ALERTPROCESSOR](../target/silver/tables/adempiere__ad_alertprocessor.md) | ADEMPIERE.AD_ALERTPROCESSOR | AD_ALERTPROCESSOR_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__AD_ALERTRECIPIENT](../target/silver/tables/adempiere__ad_alertrecipient.md) | ADEMPIERE.AD_ALERTRECIPIENT | AD_ALERTRECIPIENT_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__AD_ALERTRULE](../target/silver/tables/adempiere__ad_alertrule.md) | ADEMPIERE.AD_ALERTRULE | AD_ALERTRULE_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__AD_ARCHIVE](../target/silver/tables/adempiere__ad_archive.md) | ADEMPIERE.AD_ARCHIVE | AD_ARCHIVE_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__AD_ATTACHMENT](../target/silver/tables/adempiere__ad_attachment.md) | ADEMPIERE.AD_ATTACHMENT | AD_ATTACHMENT_ID | incremental | 10 | 2 | 1 |
| [ADEMPIERE__AD_ATTACHMENTNOTE](../target/silver/tables/adempiere__ad_attachmentnote.md) | ADEMPIERE.AD_ATTACHMENTNOTE | AD_ATTACHMENTNOTE_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__AD_ATTRIBUTE](../target/silver/tables/adempiere__ad_attribute.md) | ADEMPIERE.AD_ATTRIBUTE | AD_ATTRIBUTE_ID | incremental | 18 | 4 | 0 |
| [ADEMPIERE__AD_ATTRIBUTE_VALUE](../target/silver/tables/adempiere__ad_attribute_value.md) | ADEMPIERE.AD_ATTRIBUTE_VALUE | AD_ATTRIBUTE_ID, RECORD_ID | full | 2 | 1 | 0 |
| [ADEMPIERE__AD_AUTHORIZATIONACCOUNT](../target/silver/tables/adempiere__ad_authorizationaccount.md) | ADEMPIERE.AD_AUTHORIZATIONACCOUNT | AD_AUTHORIZATIONACCOUNT_ID | full | 10 | 2 | 1 |
| [ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL](../target/silver/tables/adempiere__ad_authorizationcredential.md) | ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL | AD_AUTHORIZATIONCREDENTIAL_ID | incremental | 14 | 1 | 1 |
| [ADEMPIERE__AD_AUTHORIZATIONPROVIDER](../target/silver/tables/adempiere__ad_authorizationprovider.md) | ADEMPIERE.AD_AUTHORIZATIONPROVIDER | AD_AUTHORIZATIONPROVIDER_ID | incremental | 12 | 0 | 1 |
| [ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV](../target/silver/tables/adempiere__ad_authorizationscopeprov.md) | ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV | AD_AUTHORIZATIONSCOPEPROV_ID | incremental | 10 | 1 | 1 |
| [ADEMPIERE__AD_BROADCASTMESSAGE](../target/silver/tables/adempiere__ad_broadcastmessage.md) | ADEMPIERE.AD_BROADCASTMESSAGE | AD_BROADCASTMESSAGE_ID | incremental | 12 | 3 | 3 |
| [ADEMPIERE__AD_BROADCASTMESSAGE_TRL](../target/silver/tables/adempiere__ad_broadcastmessage_trl.md) | ADEMPIERE.AD_BROADCASTMESSAGE_TRL | AD_BROADCASTMESSAGE_ID, AD_LANGUAGE | incremental | 10 | 6 | 0 |
| [ADEMPIERE__AD_CHART](../target/silver/tables/adempiere__ad_chart.md) | ADEMPIERE.AD_CHART | AD_CHART_ID | incremental | 13 | 1 | 3 |
| [ADEMPIERE__AD_CHARTDATASOURCE](../target/silver/tables/adempiere__ad_chartdatasource.md) | ADEMPIERE.AD_CHARTDATASOURCE | AD_CHARTDATASOURCE_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__AD_CHARTDATASOURCE_TRL](../target/silver/tables/adempiere__ad_chartdatasource_trl.md) | ADEMPIERE.AD_CHARTDATASOURCE_TRL | AD_CHARTDATASOURCE_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_CHART_TRL](../target/silver/tables/adempiere__ad_chart_trl.md) | ADEMPIERE.AD_CHART_TRL | AD_CHART_ID, AD_LANGUAGE | incremental | 11 | 6 | 0 |
| [ADEMPIERE__AD_CLIENT](../target/silver/tables/adempiere__ad_client.md) | ADEMPIERE.AD_CLIENT | AD_CLIENT_ID | full | 21 | 3 | 3 |
| [ADEMPIERE__AD_CLIENTINFO](../target/silver/tables/adempiere__ad_clientinfo.md) | ADEMPIERE.AD_CLIENTINFO | AD_CLIENT_ID | full | 10 | 24 | 0 |
| [ADEMPIERE__AD_CLIENTSHARE](../target/silver/tables/adempiere__ad_clientshare.md) | ADEMPIERE.AD_CLIENTSHARE | AD_CLIENTSHARE_ID | incremental | 11 | 3 | 1 |
| [ADEMPIERE__AD_COLOR](../target/silver/tables/adempiere__ad_color.md) | ADEMPIERE.AD_COLOR | AD_COLOR_ID | incremental | 16 | 1 | 2 |
| [ADEMPIERE__AD_COLOR_TRL](../target/silver/tables/adempiere__ad_color_trl.md) | ADEMPIERE.AD_COLOR_TRL | AD_COLOR_ID, AD_LANGUAGE | incremental | 11 | 6 | 0 |
| [ADEMPIERE__AD_COLUMN](../target/silver/tables/adempiere__ad_column.md) | ADEMPIERE.AD_COLUMN | AD_COLUMN_ID | full | 27 | 14 | 3 |
| [ADEMPIERE__AD_COLUMN_ACCESS](../target/silver/tables/adempiere__ad_column_access.md) | ADEMPIERE.AD_COLUMN_ACCESS | AD_ROLE_ID, AD_COLUMN_ID | incremental | 11 | 3 | 0 |
| [ADEMPIERE__AD_COLUMN_TRL](../target/silver/tables/adempiere__ad_column_trl.md) | ADEMPIERE.AD_COLUMN_TRL | AD_COLUMN_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_CTXHELP](../target/silver/tables/adempiere__ad_ctxhelp.md) | ADEMPIERE.AD_CTXHELP | AD_CTXHELP_ID | incremental | 9 | 0 | 1 |
| [ADEMPIERE__AD_CTXHELPMSG](../target/silver/tables/adempiere__ad_ctxhelpmsg.md) | ADEMPIERE.AD_CTXHELPMSG | AD_CTXHELPMSG_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__AD_CTXHELPMSG_TRL](../target/silver/tables/adempiere__ad_ctxhelpmsg_trl.md) | ADEMPIERE.AD_CTXHELPMSG_TRL | AD_CTXHELPMSG_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_CTXHELPSUGGESTION](../target/silver/tables/adempiere__ad_ctxhelpsuggestion.md) | ADEMPIERE.AD_CTXHELPSUGGESTION | AD_CTXHELPSUGGESTION_ID | incremental | 18 | 5 | 0 |
| [ADEMPIERE__AD_DESKTOP](../target/silver/tables/adempiere__ad_desktop.md) | ADEMPIERE.AD_DESKTOP | AD_DESKTOP_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__AD_DESKTOPWORKBENCH](../target/silver/tables/adempiere__ad_desktopworkbench.md) | ADEMPIERE.AD_DESKTOPWORKBENCH | AD_DESKTOPWORKBENCH_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_DESKTOP_TRL](../target/silver/tables/adempiere__ad_desktop_trl.md) | ADEMPIERE.AD_DESKTOP_TRL | AD_DESKTOP_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS](../target/silver/tables/adempiere__ad_document_action_access.md) | ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS | AD_ROLE_ID, C_DOCTYPE_ID, AD_REF_LIST_ID | full | 10 | 3 | 0 |
| [ADEMPIERE__AD_ELEMENT](../target/silver/tables/adempiere__ad_element.md) | ADEMPIERE.AD_ELEMENT | AD_ELEMENT_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__AD_ELEMENT_TRL](../target/silver/tables/adempiere__ad_element_trl.md) | ADEMPIERE.AD_ELEMENT_TRL | AD_ELEMENT_ID, AD_LANGUAGE | full | 12 | 2 | 0 |
| [ADEMPIERE__AD_ENTITYTYPE](../target/silver/tables/adempiere__ad_entitytype.md) | ADEMPIERE.AD_ENTITYTYPE | ENTITYTYPE | incremental | 10 | 0 | 0 |
| [ADEMPIERE__AD_ERROR](../target/silver/tables/adempiere__ad_error.md) | ADEMPIERE.AD_ERROR | AD_ERROR_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__AD_FIELD](../target/silver/tables/adempiere__ad_field.md) | ADEMPIERE.AD_FIELD | AD_FIELD_ID | full | 21 | 14 | 8 |
| [ADEMPIERE__AD_FIELDGROUP](../target/silver/tables/adempiere__ad_fieldgroup.md) | ADEMPIERE.AD_FIELDGROUP | AD_FIELDGROUP_ID | incremental | 10 | 1 | 1 |
| [ADEMPIERE__AD_FIELDGROUP_TRL](../target/silver/tables/adempiere__ad_fieldgroup_trl.md) | ADEMPIERE.AD_FIELDGROUP_TRL | AD_FIELDGROUP_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_FIELDSUGGESTION](../target/silver/tables/adempiere__ad_fieldsuggestion.md) | ADEMPIERE.AD_FIELDSUGGESTION | AD_FIELDSUGGESTION_ID | incremental | 17 | 4 | 1 |
| [ADEMPIERE__AD_FIELD_TRL](../target/silver/tables/adempiere__ad_field_trl.md) | ADEMPIERE.AD_FIELD_TRL | AD_FIELD_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_FIND](../target/silver/tables/adempiere__ad_find.md) | ADEMPIERE.AD_FIND | AD_FIND_ID | incremental | 13 | 1 | 2 |
| [ADEMPIERE__AD_FORM](../target/silver/tables/adempiere__ad_form.md) | ADEMPIERE.AD_FORM | AD_FORM_ID | incremental | 12 | 2 | 1 |
| [ADEMPIERE__AD_FORM_ACCESS](../target/silver/tables/adempiere__ad_form_access.md) | ADEMPIERE.AD_FORM_ACCESS | AD_FORM_ID, AD_ROLE_ID | full | 10 | 2 | 0 |
| [ADEMPIERE__AD_FORM_TRL](../target/silver/tables/adempiere__ad_form_trl.md) | ADEMPIERE.AD_FORM_TRL | AD_FORM_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_HOUSEKEEPING](../target/silver/tables/adempiere__ad_housekeeping.md) | ADEMPIERE.AD_HOUSEKEEPING | AD_HOUSEKEEPING_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__AD_IMAGE](../target/silver/tables/adempiere__ad_image.md) | ADEMPIERE.AD_IMAGE | AD_IMAGE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_IMPFORMAT](../target/silver/tables/adempiere__ad_impformat.md) | ADEMPIERE.AD_IMPFORMAT | AD_IMPFORMAT_ID | incremental | 12 | 1 | 1 |
| [ADEMPIERE__AD_IMPFORMAT_ROW](../target/silver/tables/adempiere__ad_impformat_row.md) | ADEMPIERE.AD_IMPFORMAT_ROW | AD_IMPFORMAT_ROW_ID | incremental | 15 | 2 | 1 |
| [ADEMPIERE__AD_IMPORTTEMPLATE](../target/silver/tables/adempiere__ad_importtemplate.md) | ADEMPIERE.AD_IMPORTTEMPLATE | AD_IMPORTTEMPLATE_ID | incremental | 16 | 6 | 1 |
| [ADEMPIERE__AD_IMPORTTEMPLATEACCESS](../target/silver/tables/adempiere__ad_importtemplateaccess.md) | ADEMPIERE.AD_IMPORTTEMPLATEACCESS | AD_IMPORTTEMPLATEACCESS_ID | incremental | 3 | 6 | 0 |
| [ADEMPIERE__AD_INDEXCOLUMN](../target/silver/tables/adempiere__ad_indexcolumn.md) | ADEMPIERE.AD_INDEXCOLUMN | AD_INDEXCOLUMN_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__AD_INFOCOLUMN](../target/silver/tables/adempiere__ad_infocolumn.md) | ADEMPIERE.AD_INFOCOLUMN | AD_INFOCOLUMN_ID | full | 24 | 7 | 1 |
| [ADEMPIERE__AD_INFOCOLUMN_TRL](../target/silver/tables/adempiere__ad_infocolumn_trl.md) | ADEMPIERE.AD_INFOCOLUMN_TRL | AD_INFOCOLUMN_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_INFOPROCESS](../target/silver/tables/adempiere__ad_infoprocess.md) | ADEMPIERE.AD_INFOPROCESS | AD_INFOPROCESS_ID | incremental | 13 | 4 | 1 |
| [ADEMPIERE__AD_INFORELATED](../target/silver/tables/adempiere__ad_inforelated.md) | ADEMPIERE.AD_INFORELATED | AD_INFORELATED_ID | incremental | 14 | 9 | 0 |
| [ADEMPIERE__AD_INFOWINDOW](../target/silver/tables/adempiere__ad_infowindow.md) | ADEMPIERE.AD_INFOWINDOW | AD_INFOWINDOW_ID | incremental | 18 | 6 | 0 |
| [ADEMPIERE__AD_INFOWINDOW_ACCESS](../target/silver/tables/adempiere__ad_infowindow_access.md) | ADEMPIERE.AD_INFOWINDOW_ACCESS | AD_ROLE_ID, AD_INFOWINDOW_ID | full | 9 | 2 | 0 |
| [ADEMPIERE__AD_INFOWINDOW_TRL](../target/silver/tables/adempiere__ad_infowindow_trl.md) | ADEMPIERE.AD_INFOWINDOW_TRL | AD_INFOWINDOW_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_ISSUE](../target/silver/tables/adempiere__ad_issue.md) | ADEMPIERE.AD_ISSUE | AD_ISSUE_ID | incremental | 15 | 9 | 2 |
| [ADEMPIERE__AD_LABEL](../target/silver/tables/adempiere__ad_label.md) | ADEMPIERE.AD_LABEL | AD_LABEL_ID | incremental | 2 | 2 | 0 |
| [ADEMPIERE__AD_LABELASSIGNMENT](../target/silver/tables/adempiere__ad_labelassignment.md) | ADEMPIERE.AD_LABELASSIGNMENT | AD_LABELASSIGNMENT_ID | incremental | 3 | 2 | 0 |
| [ADEMPIERE__AD_LABELCATEGORY](../target/silver/tables/adempiere__ad_labelcategory.md) | ADEMPIERE.AD_LABELCATEGORY | AD_LABELCATEGORY_ID | incremental | 2 | 1 | 0 |
| [ADEMPIERE__AD_LABELCATEGORYTABLE](../target/silver/tables/adempiere__ad_labelcategorytable.md) | ADEMPIERE.AD_LABELCATEGORYTABLE | AD_LABELCATEGORYTABLE_ID | incremental | 3 | 2 | 0 |
| [ADEMPIERE__AD_LABELCATEGORY_TRL](../target/silver/tables/adempiere__ad_labelcategory_trl.md) | ADEMPIERE.AD_LABELCATEGORY_TRL | AD_LANGUAGE, AD_LABELCATEGORY_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__AD_LABELPRINTER](../target/silver/tables/adempiere__ad_labelprinter.md) | ADEMPIERE.AD_LABELPRINTER | AD_LABELPRINTER_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__AD_LABELPRINTERFUNCTION](../target/silver/tables/adempiere__ad_labelprinterfunction.md) | ADEMPIERE.AD_LABELPRINTERFUNCTION | AD_LABELPRINTERFUNCTION_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_LABEL_TRL](../target/silver/tables/adempiere__ad_label_trl.md) | ADEMPIERE.AD_LABEL_TRL | AD_LANGUAGE, AD_LABEL_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__AD_LANGUAGE](../target/silver/tables/adempiere__ad_language.md) | ADEMPIERE.AD_LANGUAGE | AD_LANGUAGE | incremental | 13 | 3 | 0 |
| [ADEMPIERE__AD_LDAPACCESS](../target/silver/tables/adempiere__ad_ldapaccess.md) | ADEMPIERE.AD_LDAPACCESS | AD_LDAPACCESS_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__AD_LDAPPROCESSOR](../target/silver/tables/adempiere__ad_ldapprocessor.md) | ADEMPIERE.AD_LDAPPROCESSOR | AD_LDAPPROCESSOR_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__AD_MENU](../target/silver/tables/adempiere__ad_menu.md) | ADEMPIERE.AD_MENU | AD_MENU_ID | full | 13 | 10 | 1 |
| [ADEMPIERE__AD_MENU_TRL](../target/silver/tables/adempiere__ad_menu_trl.md) | ADEMPIERE.AD_MENU_TRL | AD_MENU_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_MESSAGE](../target/silver/tables/adempiere__ad_message.md) | ADEMPIERE.AD_MESSAGE | AD_MESSAGE_ID | full | 12 | 3 | 1 |
| [ADEMPIERE__AD_MESSAGE_TRL](../target/silver/tables/adempiere__ad_message_trl.md) | ADEMPIERE.AD_MESSAGE_TRL | AD_MESSAGE_ID, AD_LANGUAGE, AD_CLIENT_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_MIGRATIONSCRIPT](../target/silver/tables/adempiere__ad_migrationscript.md) | ADEMPIERE.AD_MIGRATIONSCRIPT | AD_MIGRATIONSCRIPT_ID | full | 14 | 0 | 1 |
| [ADEMPIERE__AD_MODELGENERATORTEMPLATE](../target/silver/tables/adempiere__ad_modelgeneratortemplate.md) | ADEMPIERE.AD_MODELGENERATORTEMPLATE | AD_MODELGENERATORTEMPLATE_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__AD_MODELVALIDATOR](../target/silver/tables/adempiere__ad_modelvalidator.md) | ADEMPIERE.AD_MODELVALIDATOR | AD_MODELVALIDATOR_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_MODIFICATION](../target/silver/tables/adempiere__ad_modification.md) | ADEMPIERE.AD_MODIFICATION | AD_MODIFICATION_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_NOTE](../target/silver/tables/adempiere__ad_note.md) | ADEMPIERE.AD_NOTE | AD_NOTE_ID | full | 9 | 5 | 0 |
| [ADEMPIERE__AD_ORG](../target/silver/tables/adempiere__ad_org.md) | ADEMPIERE.AD_ORG | AD_ORG_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_ORGINFO](../target/silver/tables/adempiere__ad_orginfo.md) | ADEMPIERE.AD_ORGINFO | AD_ORG_ID | full | 9 | 11 | 0 |
| [ADEMPIERE__AD_ORGTYPE](../target/silver/tables/adempiere__ad_orgtype.md) | ADEMPIERE.AD_ORGTYPE | AD_ORGTYPE_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__AD_PACKAGE_EXP](../target/silver/tables/adempiere__ad_package_exp.md) | ADEMPIERE.AD_PACKAGE_EXP | AD_PACKAGE_EXP_ID | incremental | 12 | 0 | 2 |
| [ADEMPIERE__AD_PACKAGE_EXP_COMMON](../target/silver/tables/adempiere__ad_package_exp_common.md) | ADEMPIERE.AD_PACKAGE_EXP_COMMON | AD_PACKAGE_EXP_COMMON_ID | incremental | 8 | 10 | 0 |
| [ADEMPIERE__AD_PACKAGE_EXP_DETAIL](../target/silver/tables/adempiere__ad_package_exp_detail.md) | ADEMPIERE.AD_PACKAGE_EXP_DETAIL | AD_PACKAGE_EXP_DETAIL_ID | incremental | 11 | 18 | 3 |
| [ADEMPIERE__AD_PACKAGE_IMP](../target/silver/tables/adempiere__ad_package_imp.md) | ADEMPIERE.AD_PACKAGE_IMP | AD_PACKAGE_IMP_ID | full | 10 | 1 | 0 |
| [ADEMPIERE__AD_PACKAGE_IMP_BACKUP](../target/silver/tables/adempiere__ad_package_imp_backup.md) | ADEMPIERE.AD_PACKAGE_IMP_BACKUP | AD_PACKAGE_IMP_BACKUP_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_PACKAGE_IMP_DETAIL](../target/silver/tables/adempiere__ad_package_imp_detail.md) | ADEMPIERE.AD_PACKAGE_IMP_DETAIL | AD_PACKAGE_IMP_DETAIL_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_PACKAGE_IMP_INST](../target/silver/tables/adempiere__ad_package_imp_inst.md) | ADEMPIERE.AD_PACKAGE_IMP_INST | AD_PACKAGE_IMP_INST_ID | incremental | 3 | 0 | 0 |
| [ADEMPIERE__AD_PACKAGE_IMP_PROC](../target/silver/tables/adempiere__ad_package_imp_proc.md) | ADEMPIERE.AD_PACKAGE_IMP_PROC | AD_PACKAGE_IMP_PROC_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__AD_PACKAGE_UUID_MAP](../target/silver/tables/adempiere__ad_package_uuid_map.md) | ADEMPIERE.AD_PACKAGE_UUID_MAP | AD_PACKAGE_UUID_MAP_ID | full | 12 | 1 | 0 |
| [ADEMPIERE__AD_PASSWORDRULE](../target/silver/tables/adempiere__ad_passwordrule.md) | ADEMPIERE.AD_PASSWORDRULE | AD_PASSWORDRULE_ID | incremental | 8 | 0 | 0 |
| [ADEMPIERE__AD_PASSWORD_HISTORY](../target/silver/tables/adempiere__ad_password_history.md) | ADEMPIERE.AD_PASSWORD_HISTORY | AD_PASSWORD_HISTORY_ID | incremental | 8 | 5 | 0 |
| [ADEMPIERE__AD_PINSTANCE](../target/silver/tables/adempiere__ad_pinstance.md) | ADEMPIERE.AD_PINSTANCE | AD_PINSTANCE_ID | full | 7 | 6 | 1 |
| [ADEMPIERE__AD_PINSTANCE_PARA](../target/silver/tables/adempiere__ad_pinstance_para.md) | ADEMPIERE.AD_PINSTANCE_PARA | AD_PINSTANCE_ID, SEQNO | incremental | 5 | 1 | 0 |
| [ADEMPIERE__AD_POSTIT](../target/silver/tables/adempiere__ad_postit.md) | ADEMPIERE.AD_POSTIT | AD_POSTIT_ID | incremental | 8 | 5 | 0 |
| [ADEMPIERE__AD_PREFERENCE](../target/silver/tables/adempiere__ad_preference.md) | ADEMPIERE.AD_PREFERENCE | AD_PREFERENCE_ID | full | 11 | 7 | 1 |
| [ADEMPIERE__AD_PRINTCOLOR](../target/silver/tables/adempiere__ad_printcolor.md) | ADEMPIERE.AD_PRINTCOLOR | AD_PRINTCOLOR_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__AD_PRINTCOLOR_TRL](../target/silver/tables/adempiere__ad_printcolor_trl.md) | ADEMPIERE.AD_PRINTCOLOR_TRL | AD_LANGUAGE, AD_PRINTCOLOR_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__AD_PRINTFONT](../target/silver/tables/adempiere__ad_printfont.md) | ADEMPIERE.AD_PRINTFONT | AD_PRINTFONT_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__AD_PRINTFORM](../target/silver/tables/adempiere__ad_printform.md) | ADEMPIERE.AD_PRINTFORM | AD_PRINTFORM_ID | incremental | 8 | 15 | 0 |
| [ADEMPIERE__AD_PRINTFORMAT](../target/silver/tables/adempiere__ad_printformat.md) | ADEMPIERE.AD_PRINTFORMAT | AD_PRINTFORMAT_ID | full | 20 | 9 | 0 |
| [ADEMPIERE__AD_PRINTFORMATITEM](../target/silver/tables/adempiere__ad_printformatitem.md) | ADEMPIERE.AD_PRINTFORMATITEM | AD_PRINTFORMATITEM_ID | full | 49 | 7 | 6 |
| [ADEMPIERE__AD_PRINTFORMATITEM_TRL](../target/silver/tables/adempiere__ad_printformatitem_trl.md) | ADEMPIERE.AD_PRINTFORMATITEM_TRL | AD_PRINTFORMATITEM_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_PRINTFORMAT_TRL](../target/silver/tables/adempiere__ad_printformat_trl.md) | ADEMPIERE.AD_PRINTFORMAT_TRL | AD_PRINTFORMAT_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_PRINTGRAPH](../target/silver/tables/adempiere__ad_printgraph.md) | ADEMPIERE.AD_PRINTGRAPH | AD_PRINTGRAPH_ID | incremental | 13 | 7 | 1 |
| [ADEMPIERE__AD_PRINTHEADERFOOTER](../target/silver/tables/adempiere__ad_printheaderfooter.md) | ADEMPIERE.AD_PRINTHEADERFOOTER | AD_PRINTHEADERFOOTER_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__AD_PRINTLABEL](../target/silver/tables/adempiere__ad_printlabel.md) | ADEMPIERE.AD_PRINTLABEL | AD_PRINTLABEL_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__AD_PRINTLABELLINE](../target/silver/tables/adempiere__ad_printlabelline.md) | ADEMPIERE.AD_PRINTLABELLINE | AD_PRINTLABELLINE_ID | incremental | 15 | 3 | 1 |
| [ADEMPIERE__AD_PRINTLABELLINE_TRL](../target/silver/tables/adempiere__ad_printlabelline_trl.md) | ADEMPIERE.AD_PRINTLABELLINE_TRL | AD_PRINTLABELLINE_ID, AD_LANGUAGE | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_PRINTPAPER](../target/silver/tables/adempiere__ad_printpaper.md) | ADEMPIERE.AD_PRINTPAPER | AD_PRINTPAPER_ID | incremental | 16 | 0 | 1 |
| [ADEMPIERE__AD_PRINTTABLEFORMAT](../target/silver/tables/adempiere__ad_printtableformat.md) | ADEMPIERE.AD_PRINTTABLEFORMAT | AD_PRINTTABLEFORMAT_ID | incremental | 16 | 9 | 2 |
| [ADEMPIERE__AD_PRIVATE_ACCESS](../target/silver/tables/adempiere__ad_private_access.md) | ADEMPIERE.AD_PRIVATE_ACCESS | AD_USER_ID, AD_TABLE_ID, RECORD_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_PROCESS](../target/silver/tables/adempiere__ad_process.md) | ADEMPIERE.AD_PROCESS | AD_PROCESS_ID | full | 15 | 6 | 4 |
| [ADEMPIERE__AD_PROCESS_ACCESS](../target/silver/tables/adempiere__ad_process_access.md) | ADEMPIERE.AD_PROCESS_ACCESS | AD_PROCESS_ID, AD_ROLE_ID | full | 10 | 4 | 0 |
| [ADEMPIERE__AD_PROCESS_DRILLRULE](../target/silver/tables/adempiere__ad_process_drillrule.md) | ADEMPIERE.AD_PROCESS_DRILLRULE | AD_PROCESS_DRILLRULE_ID | incremental | 12 | 5 | 1 |
| [ADEMPIERE__AD_PROCESS_DRILLRULE_PARA](../target/silver/tables/adempiere__ad_process_drillrule_para.md) | ADEMPIERE.AD_PROCESS_DRILLRULE_PARA | AD_PROCESS_DRILLRULE_ID, AD_PROCESS_PARA_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__AD_PROCESS_DRILLRULE_TRL](../target/silver/tables/adempiere__ad_process_drillrule_trl.md) | ADEMPIERE.AD_PROCESS_DRILLRULE_TRL | AD_PROCESS_DRILLRULE_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_PROCESS_PARA](../target/silver/tables/adempiere__ad_process_para.md) | ADEMPIERE.AD_PROCESS_PARA | AD_PROCESS_PARA_ID | full | 22 | 7 | 1 |
| [ADEMPIERE__AD_PROCESS_PARA_TRL](../target/silver/tables/adempiere__ad_process_para_trl.md) | ADEMPIERE.AD_PROCESS_PARA_TRL | AD_PROCESS_PARA_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_PROCESS_TRL](../target/silver/tables/adempiere__ad_process_trl.md) | ADEMPIERE.AD_PROCESS_TRL | AD_PROCESS_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_RECENTITEM](../target/silver/tables/adempiere__ad_recentitem.md) | ADEMPIERE.AD_RECENTITEM | AD_RECENTITEM_ID | incremental | 10 | 5 | 0 |
| [ADEMPIERE__AD_RECORD_ACCESS](../target/silver/tables/adempiere__ad_record_access.md) | ADEMPIERE.AD_RECORD_ACCESS | AD_ROLE_ID, AD_TABLE_ID, RECORD_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__AD_REFERENCE](../target/silver/tables/adempiere__ad_reference.md) | ADEMPIERE.AD_REFERENCE | AD_REFERENCE_ID | incremental | 12 | 4 | 2 |
| [ADEMPIERE__AD_REFERENCE_TRL](../target/silver/tables/adempiere__ad_reference_trl.md) | ADEMPIERE.AD_REFERENCE_TRL | AD_REFERENCE_ID, AD_LANGUAGE | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_REF_LIST](../target/silver/tables/adempiere__ad_ref_list.md) | ADEMPIERE.AD_REF_LIST | AD_REF_LIST_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__AD_REF_LIST_TRL](../target/silver/tables/adempiere__ad_ref_list_trl.md) | ADEMPIERE.AD_REF_LIST_TRL | AD_REF_LIST_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_REF_TABLE](../target/silver/tables/adempiere__ad_ref_table.md) | ADEMPIERE.AD_REF_TABLE | AD_REFERENCE_ID | incremental | 13 | 9 | 0 |
| [ADEMPIERE__AD_REGISTRATION](../target/silver/tables/adempiere__ad_registration.md) | ADEMPIERE.AD_REGISTRATION | AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__AD_RELATIONTYPE](../target/silver/tables/adempiere__ad_relationtype.md) | ADEMPIERE.AD_RELATIONTYPE | AD_RELATIONTYPE_ID | incremental | 11 | 3 | 3 |
| [ADEMPIERE__AD_REPLICATION](../target/silver/tables/adempiere__ad_replication.md) | ADEMPIERE.AD_REPLICATION | AD_REPLICATION_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__AD_REPLICATIONDOCUMENT](../target/silver/tables/adempiere__ad_replicationdocument.md) | ADEMPIERE.AD_REPLICATIONDOCUMENT | AD_REPLICATIONDOCUMENT_ID | incremental | 12 | 2 | 1 |
| [ADEMPIERE__AD_REPLICATIONSTRATEGY](../target/silver/tables/adempiere__ad_replicationstrategy.md) | ADEMPIERE.AD_REPLICATIONSTRATEGY | AD_REPLICATIONSTRATEGY_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_REPLICATIONTABLE](../target/silver/tables/adempiere__ad_replicationtable.md) | ADEMPIERE.AD_REPLICATIONTABLE | AD_REPLICATIONTABLE_ID | incremental | 12 | 3 | 1 |
| [ADEMPIERE__AD_REPLICATION_RUN](../target/silver/tables/adempiere__ad_replication_run.md) | ADEMPIERE.AD_REPLICATION_RUN | AD_REPLICATION_RUN_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_REPORTVIEW](../target/silver/tables/adempiere__ad_reportview.md) | ADEMPIERE.AD_REPORTVIEW | AD_REPORTVIEW_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_REPORTVIEW_COL](../target/silver/tables/adempiere__ad_reportview_col.md) | ADEMPIERE.AD_REPORTVIEW_COL | AD_REPORTVIEW_COL_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_REPORTVIEW_COLUMN](../target/silver/tables/adempiere__ad_reportview_column.md) | ADEMPIERE.AD_REPORTVIEW_COLUMN | AD_COLUMN_ID, AD_REPORTVIEW_ID | incremental | 8 | 6 | 0 |
| [ADEMPIERE__AD_ROLE](../target/silver/tables/adempiere__ad_role.md) | ADEMPIERE.AD_ROLE | AD_ROLE_ID | incremental | 42 | 6 | 3 |
| [ADEMPIERE__AD_ROLE_INCLUDED](../target/silver/tables/adempiere__ad_role_included.md) | ADEMPIERE.AD_ROLE_INCLUDED | AD_ROLE_ID, INCLUDED_ROLE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_ROLE_ORGACCESS](../target/silver/tables/adempiere__ad_role_orgaccess.md) | ADEMPIERE.AD_ROLE_ORGACCESS | AD_ROLE_ID, AD_ORG_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__AD_RULE](../target/silver/tables/adempiere__ad_rule.md) | ADEMPIERE.AD_RULE | AD_RULE_ID | incremental | 10 | 1 | 3 |
| [ADEMPIERE__AD_SCHEDULE](../target/silver/tables/adempiere__ad_schedule.md) | ADEMPIERE.AD_SCHEDULE | AD_SCHEDULE_ID | incremental | 11 | 0 | 3 |
| [ADEMPIERE__AD_SCHEDULER](../target/silver/tables/adempiere__ad_scheduler.md) | ADEMPIERE.AD_SCHEDULER | AD_SCHEDULER_ID | incremental | 14 | 6 | 1 |
| [ADEMPIERE__AD_SCHEDULERRECIPIENT](../target/silver/tables/adempiere__ad_schedulerrecipient.md) | ADEMPIERE.AD_SCHEDULERRECIPIENT | AD_SCHEDULERRECIPIENT_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__AD_SCHEDULER_PARA](../target/silver/tables/adempiere__ad_scheduler_para.md) | ADEMPIERE.AD_SCHEDULER_PARA | AD_SCHEDULER_ID, AD_PROCESS_PARA_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__AD_SEARCHDEFINITION](../target/silver/tables/adempiere__ad_searchdefinition.md) | ADEMPIERE.AD_SEARCHDEFINITION | AD_SEARCHDEFINITION_ID | incremental | 13 | 7 | 1 |
| [ADEMPIERE__AD_SEQUENCE](../target/silver/tables/adempiere__ad_sequence.md) | ADEMPIERE.AD_SEQUENCE | AD_SEQUENCE_ID | full | 15 | 2 | 0 |
| [ADEMPIERE__AD_SEQUENCE_AUDIT](../target/silver/tables/adempiere__ad_sequence_audit.md) | ADEMPIERE.AD_SEQUENCE_AUDIT | AD_SEQUENCE_ID, DOCUMENTNO | incremental | 11 | 4 | 0 |
| [ADEMPIERE__AD_SEQUENCE_NO](../target/silver/tables/adempiere__ad_sequence_no.md) | ADEMPIERE.AD_SEQUENCE_NO | AD_SEQUENCE_ID, CALENDARYEARMONTH, AD_ORG_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__AD_SESSION](../target/silver/tables/adempiere__ad_session.md) | ADEMPIERE.AD_SESSION | AD_SESSION_ID | full | 9 | 1 | 0 |
| [ADEMPIERE__AD_SMTP](../target/silver/tables/adempiere__ad_smtp.md) | ADEMPIERE.AD_SMTP | AD_SMTP_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__AD_STATUSLINE](../target/silver/tables/adempiere__ad_statusline.md) | ADEMPIERE.AD_STATUSLINE | AD_STATUSLINE_ID | incremental | 12 | 7 | 0 |
| [ADEMPIERE__AD_STATUSLINEUSEDIN](../target/silver/tables/adempiere__ad_statuslineusedin.md) | ADEMPIERE.AD_STATUSLINEUSEDIN | AD_STATUSLINEUSEDIN_ID | incremental | 10 | 10 | 0 |
| [ADEMPIERE__AD_STORAGEPROVIDER](../target/silver/tables/adempiere__ad_storageprovider.md) | ADEMPIERE.AD_STORAGEPROVIDER | AD_STORAGEPROVIDER_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__AD_STYLE](../target/silver/tables/adempiere__ad_style.md) | ADEMPIERE.AD_STYLE | AD_STYLE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_STYLELINE](../target/silver/tables/adempiere__ad_styleline.md) | ADEMPIERE.AD_STYLELINE | AD_STYLELINE_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__AD_SYSCONFIG](../target/silver/tables/adempiere__ad_sysconfig.md) | ADEMPIERE.AD_SYSCONFIG | AD_SYSCONFIG_ID | incremental | 11 | 1 | 1 |
| [ADEMPIERE__AD_SYSTEM](../target/silver/tables/adempiere__ad_system.md) | ADEMPIERE.AD_SYSTEM | AD_SYSTEM_ID, AD_CLIENT_ID | full | 16 | 0 | 2 |
| [ADEMPIERE__AD_TAB](../target/silver/tables/adempiere__ad_tab.md) | ADEMPIERE.AD_TAB | AD_TAB_ID | incremental | 22 | 13 | 3 |
| [ADEMPIERE__AD_TABLE](../target/silver/tables/adempiere__ad_table.md) | ADEMPIERE.AD_TABLE | AD_TABLE_ID | full | 19 | 6 | 2 |
| [ADEMPIERE__AD_TABLEINDEX](../target/silver/tables/adempiere__ad_tableindex.md) | ADEMPIERE.AD_TABLEINDEX | AD_TABLEINDEX_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__AD_TABLEPARTITION](../target/silver/tables/adempiere__ad_tablepartition.md) | ADEMPIERE.AD_TABLEPARTITION | AD_TABLEPARTITION_ID | incremental | 6 | 3 | 0 |
| [ADEMPIERE__AD_TABLEVALRULE](../target/silver/tables/adempiere__ad_tablevalrule.md) | ADEMPIERE.AD_TABLEVALRULE | every source row | full | 9 | 7 | 0 |
| [ADEMPIERE__AD_TABLE_ACCESS](../target/silver/tables/adempiere__ad_table_access.md) | ADEMPIERE.AD_TABLE_ACCESS | AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE | incremental | 14 | 4 | 1 |
| [ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR](../target/silver/tables/adempiere__ad_table_scriptvalidator.md) | ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR | AD_TABLE_SCRIPTVALIDATOR_ID | incremental | 12 | 2 | 1 |
| [ADEMPIERE__AD_TABLE_TRL](../target/silver/tables/adempiere__ad_table_trl.md) | ADEMPIERE.AD_TABLE_TRL | AD_TABLE_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_TAB_CUSTOMIZATION](../target/silver/tables/adempiere__ad_tab_customization.md) | ADEMPIERE.AD_TAB_CUSTOMIZATION | AD_TAB_CUSTOMIZATION_ID | incremental | 10 | 2 | 2 |
| [ADEMPIERE__AD_TAB_TRL](../target/silver/tables/adempiere__ad_tab_trl.md) | ADEMPIERE.AD_TAB_TRL | AD_TAB_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_TASK](../target/silver/tables/adempiere__ad_task.md) | ADEMPIERE.AD_TASK | AD_TASK_ID | incremental | 12 | 4 | 1 |
| [ADEMPIERE__AD_TASKINSTANCE](../target/silver/tables/adempiere__ad_taskinstance.md) | ADEMPIERE.AD_TASKINSTANCE | AD_TASKINSTANCE_ID | incremental | 7 | 3 | 0 |
| [ADEMPIERE__AD_TASK_ACCESS](../target/silver/tables/adempiere__ad_task_access.md) | ADEMPIERE.AD_TASK_ACCESS | AD_TASK_ID, AD_ROLE_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__AD_TASK_TRL](../target/silver/tables/adempiere__ad_task_trl.md) | ADEMPIERE.AD_TASK_TRL | AD_TASK_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_TOOLBARBUTTON](../target/silver/tables/adempiere__ad_toolbarbutton.md) | ADEMPIERE.AD_TOOLBARBUTTON | AD_TOOLBARBUTTON_ID | incremental | 15 | 3 | 1 |
| [ADEMPIERE__AD_TOOLBARBUTTONRESTRICT](../target/silver/tables/adempiere__ad_toolbarbuttonrestrict.md) | ADEMPIERE.AD_TOOLBARBUTTONRESTRICT | AD_TOOLBARBUTTONRESTRICT_ID | incremental | 10 | 5 | 1 |
| [ADEMPIERE__AD_TREE](../target/silver/tables/adempiere__ad_tree.md) | ADEMPIERE.AD_TREE | AD_TREE_ID | incremental | 15 | 2 | 1 |
| [ADEMPIERE__AD_TREEBAR](../target/silver/tables/adempiere__ad_treebar.md) | ADEMPIERE.AD_TREEBAR | AD_TREE_ID, AD_USER_ID, NODE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_TREENODE](../target/silver/tables/adempiere__ad_treenode.md) | ADEMPIERE.AD_TREENODE | AD_TREE_ID, NODE_ID | full | 9 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEBP](../target/silver/tables/adempiere__ad_treenodebp.md) | ADEMPIERE.AD_TREENODEBP | AD_TREE_ID, NODE_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__AD_TREENODECMC](../target/silver/tables/adempiere__ad_treenodecmc.md) | ADEMPIERE.AD_TREENODECMC | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODECMM](../target/silver/tables/adempiere__ad_treenodecmm.md) | ADEMPIERE.AD_TREENODECMM | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODECMS](../target/silver/tables/adempiere__ad_treenodecms.md) | ADEMPIERE.AD_TREENODECMS | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODECMT](../target/silver/tables/adempiere__ad_treenodecmt.md) | ADEMPIERE.AD_TREENODECMT | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEMM](../target/silver/tables/adempiere__ad_treenodemm.md) | ADEMPIERE.AD_TREENODEMM | AD_TREE_ID, NODE_ID | full | 9 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEPR](../target/silver/tables/adempiere__ad_treenodepr.md) | ADEMPIERE.AD_TREENODEPR | AD_TREE_ID, NODE_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEU1](../target/silver/tables/adempiere__ad_treenodeu1.md) | ADEMPIERE.AD_TREENODEU1 | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEU2](../target/silver/tables/adempiere__ad_treenodeu2.md) | ADEMPIERE.AD_TREENODEU2 | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEU3](../target/silver/tables/adempiere__ad_treenodeu3.md) | ADEMPIERE.AD_TREENODEU3 | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREENODEU4](../target/silver/tables/adempiere__ad_treenodeu4.md) | ADEMPIERE.AD_TREENODEU4 | AD_TREE_ID, NODE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_TREE_FAVORITE](../target/silver/tables/adempiere__ad_tree_favorite.md) | ADEMPIERE.AD_TREE_FAVORITE | AD_TREE_FAVORITE_ID | incremental | 6 | 1 | 0 |
| [ADEMPIERE__AD_TREE_FAVORITE_NODE](../target/silver/tables/adempiere__ad_tree_favorite_node.md) | ADEMPIERE.AD_TREE_FAVORITE_NODE | AD_TREE_FAVORITE_NODE_ID | full | 13 | 3 | 0 |
| [ADEMPIERE__AD_USER](../target/silver/tables/adempiere__ad_user.md) | ADEMPIERE.AD_USER | AD_USER_ID | full | 23 | 14 | 4 |
| [ADEMPIERE__AD_USERBPACCESS](../target/silver/tables/adempiere__ad_userbpaccess.md) | ADEMPIERE.AD_USERBPACCESS | AD_USERBPACCESS_ID | incremental | 10 | 2 | 2 |
| [ADEMPIERE__AD_USERDEF_FIELD](../target/silver/tables/adempiere__ad_userdef_field.md) | ADEMPIERE.AD_USERDEF_FIELD | AD_USERDEF_FIELD_ID | incremental | 14 | 11 | 5 |
| [ADEMPIERE__AD_USERDEF_INFO](../target/silver/tables/adempiere__ad_userdef_info.md) | ADEMPIERE.AD_USERDEF_INFO | AD_USERDEF_INFO_ID | incremental | 10 | 6 | 0 |
| [ADEMPIERE__AD_USERDEF_INFO_COLUMN](../target/silver/tables/adempiere__ad_userdef_info_column.md) | ADEMPIERE.AD_USERDEF_INFO_COLUMN | AD_USERDEF_INFO_COLUMN_ID | incremental | 10 | 6 | 7 |
| [ADEMPIERE__AD_USERDEF_INFO_RELATED](../target/silver/tables/adempiere__ad_userdef_info_related.md) | ADEMPIERE.AD_USERDEF_INFO_RELATED | AD_USERDEF_INFO_RELATED_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_USERDEF_PROC](../target/silver/tables/adempiere__ad_userdef_proc.md) | ADEMPIERE.AD_USERDEF_PROC | AD_USERDEF_PROC_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__AD_USERDEF_PROC_PARAMETER](../target/silver/tables/adempiere__ad_userdef_proc_parameter.md) | ADEMPIERE.AD_USERDEF_PROC_PARAMETER | AD_USERDEF_PROC_PARAMETER_ID | incremental | 10 | 6 | 1 |
| [ADEMPIERE__AD_USERDEF_TAB](../target/silver/tables/adempiere__ad_userdef_tab.md) | ADEMPIERE.AD_USERDEF_TAB | AD_USERDEF_TAB_ID | incremental | 11 | 3 | 3 |
| [ADEMPIERE__AD_USERDEF_THEME](../target/silver/tables/adempiere__ad_userdef_theme.md) | ADEMPIERE.AD_USERDEF_THEME | AD_USERDEF_THEME_ID | incremental | 10 | 6 | 0 |
| [ADEMPIERE__AD_USERDEF_THEME_DETAIL](../target/silver/tables/adempiere__ad_userdef_theme_detail.md) | ADEMPIERE.AD_USERDEF_THEME_DETAIL | AD_USERDEF_THEME_DETAIL_ID | incremental | 11 | 5 | 0 |
| [ADEMPIERE__AD_USERDEF_WIN](../target/silver/tables/adempiere__ad_userdef_win.md) | ADEMPIERE.AD_USERDEF_WIN | AD_USERDEF_WIN_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__AD_USERMAIL](../target/silver/tables/adempiere__ad_usermail.md) | ADEMPIERE.AD_USERMAIL | AD_USERMAIL_ID | incremental | 9 | 3 | 1 |
| [ADEMPIERE__AD_USERPREFERENCE](../target/silver/tables/adempiere__ad_userpreference.md) | ADEMPIERE.AD_USERPREFERENCE | AD_USERPREFERENCE_ID | incremental | 12 | 5 | 1 |
| [ADEMPIERE__AD_USERQUERY](../target/silver/tables/adempiere__ad_userquery.md) | ADEMPIERE.AD_USERQUERY | AD_USERQUERY_ID | incremental | 10 | 5 | 0 |
| [ADEMPIERE__AD_USER_ORGACCESS](../target/silver/tables/adempiere__ad_user_orgaccess.md) | ADEMPIERE.AD_USER_ORGACCESS | AD_USER_ID, AD_ORG_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__AD_USER_ROLES](../target/silver/tables/adempiere__ad_user_roles.md) | ADEMPIERE.AD_USER_ROLES | AD_ROLE_ID, AD_USER_ID | full | 9 | 4 | 0 |
| [ADEMPIERE__AD_USER_SUBSTITUTE](../target/silver/tables/adempiere__ad_user_substitute.md) | ADEMPIERE.AD_USER_SUBSTITUTE | AD_USER_SUBSTITUTE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_VAL_RULE](../target/silver/tables/adempiere__ad_val_rule.md) | ADEMPIERE.AD_VAL_RULE | AD_VAL_RULE_ID | incremental | 10 | 3 | 1 |
| [ADEMPIERE__AD_VERIFYMIGRATION](../target/silver/tables/adempiere__ad_verifymigration.md) | ADEMPIERE.AD_VERIFYMIGRATION | AD_VERIFYMIGRATION_ID | incremental | 11 | 7 | 1 |
| [ADEMPIERE__AD_VIEWCOLUMN](../target/silver/tables/adempiere__ad_viewcolumn.md) | ADEMPIERE.AD_VIEWCOLUMN | AD_VIEWCOLUMN_ID | incremental | 11 | 2 | 1 |
| [ADEMPIERE__AD_VIEWCOMPONENT](../target/silver/tables/adempiere__ad_viewcomponent.md) | ADEMPIERE.AD_VIEWCOMPONENT | AD_VIEWCOMPONENT_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__AD_WF_ACTIVITY](../target/silver/tables/adempiere__ad_wf_activity.md) | ADEMPIERE.AD_WF_ACTIVITY | AD_WF_ACTIVITY_ID | incremental | 15 | 7 | 1 |
| [ADEMPIERE__AD_WF_ACTIVITYAPPROVER](../target/silver/tables/adempiere__ad_wf_activityapprover.md) | ADEMPIERE.AD_WF_ACTIVITYAPPROVER | AD_WF_ACTIVITYAPPROVER_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__AD_WF_ACTIVITYRESULT](../target/silver/tables/adempiere__ad_wf_activityresult.md) | ADEMPIERE.AD_WF_ACTIVITYRESULT | AD_WF_ACTIVITYRESULT_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__AD_WF_BLOCK](../target/silver/tables/adempiere__ad_wf_block.md) | ADEMPIERE.AD_WF_BLOCK | AD_WF_BLOCK_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__AD_WF_EVENTAUDIT](../target/silver/tables/adempiere__ad_wf_eventaudit.md) | ADEMPIERE.AD_WF_EVENTAUDIT | AD_WF_EVENTAUDIT_ID | incremental | 16 | 5 | 2 |
| [ADEMPIERE__AD_WF_NEXTCONDITION](../target/silver/tables/adempiere__ad_wf_nextcondition.md) | ADEMPIERE.AD_WF_NEXTCONDITION | AD_WF_NEXTCONDITION_ID | full | 14 | 3 | 2 |
| [ADEMPIERE__AD_WF_NODE](../target/silver/tables/adempiere__ad_wf_node.md) | ADEMPIERE.AD_WF_NODE | AD_WF_NODE_ID | full | 23 | 18 | 9 |
| [ADEMPIERE__AD_WF_NODENEXT](../target/silver/tables/adempiere__ad_wf_nodenext.md) | ADEMPIERE.AD_WF_NODENEXT | AD_WF_NODENEXT_ID | full | 13 | 5 | 0 |
| [ADEMPIERE__AD_WF_NODE_PARA](../target/silver/tables/adempiere__ad_wf_node_para.md) | ADEMPIERE.AD_WF_NODE_PARA | AD_WF_NODE_PARA_ID | full | 10 | 3 | 0 |
| [ADEMPIERE__AD_WF_NODE_TRL](../target/silver/tables/adempiere__ad_wf_node_trl.md) | ADEMPIERE.AD_WF_NODE_TRL | AD_LANGUAGE, AD_WF_NODE_ID | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_WF_PROCESS](../target/silver/tables/adempiere__ad_wf_process.md) | ADEMPIERE.AD_WF_PROCESS | AD_WF_PROCESS_ID | incremental | 14 | 8 | 1 |
| [ADEMPIERE__AD_WF_PROCESSDATA](../target/silver/tables/adempiere__ad_wf_processdata.md) | ADEMPIERE.AD_WF_PROCESSDATA | AD_WF_PROCESSDATA_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__AD_WF_RESPONSIBLE](../target/silver/tables/adempiere__ad_wf_responsible.md) | ADEMPIERE.AD_WF_RESPONSIBLE | AD_WF_RESPONSIBLE_ID | incremental | 11 | 4 | 1 |
| [ADEMPIERE__AD_WINDOW](../target/silver/tables/adempiere__ad_window.md) | ADEMPIERE.AD_WINDOW | AD_WINDOW_ID | incremental | 13 | 5 | 1 |
| [ADEMPIERE__AD_WINDOW_ACCESS](../target/silver/tables/adempiere__ad_window_access.md) | ADEMPIERE.AD_WINDOW_ACCESS | AD_WINDOW_ID, AD_ROLE_ID | full | 10 | 4 | 0 |
| [ADEMPIERE__AD_WINDOW_TRL](../target/silver/tables/adempiere__ad_window_trl.md) | ADEMPIERE.AD_WINDOW_TRL | AD_WINDOW_ID, AD_LANGUAGE | full | 11 | 2 | 0 |
| [ADEMPIERE__AD_WIZARDPROCESS](../target/silver/tables/adempiere__ad_wizardprocess.md) | ADEMPIERE.AD_WIZARDPROCESS | AD_WIZARDPROCESS_ID | incremental | 9 | 2 | 1 |
| [ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION](../target/silver/tables/adempiere__ad_wlistbox_customization.md) | ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION | AD_WLISTBOX_CUSTOMIZATION_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__AD_WORKBENCH](../target/silver/tables/adempiere__ad_workbench.md) | ADEMPIERE.AD_WORKBENCH | AD_WORKBENCH_ID | incremental | 11 | 4 | 0 |
| [ADEMPIERE__AD_WORKBENCHWINDOW](../target/silver/tables/adempiere__ad_workbenchwindow.md) | ADEMPIERE.AD_WORKBENCHWINDOW | AD_WORKBENCHWINDOW_ID | incremental | 12 | 6 | 0 |
| [ADEMPIERE__AD_WORKBENCH_TRL](../target/silver/tables/adempiere__ad_workbench_trl.md) | ADEMPIERE.AD_WORKBENCH_TRL | AD_WORKBENCH_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_WORKFLOW](../target/silver/tables/adempiere__ad_workflow.md) | ADEMPIERE.AD_WORKFLOW | AD_WORKFLOW_ID | full | 23 | 9 | 5 |
| [ADEMPIERE__AD_WORKFLOWPROCESSOR](../target/silver/tables/adempiere__ad_workflowprocessor.md) | ADEMPIERE.AD_WORKFLOWPROCESSOR | AD_WORKFLOWPROCESSOR_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__AD_WORKFLOW_ACCESS](../target/silver/tables/adempiere__ad_workflow_access.md) | ADEMPIERE.AD_WORKFLOW_ACCESS | AD_WORKFLOW_ID, AD_ROLE_ID | full | 10 | 4 | 0 |
| [ADEMPIERE__AD_WORKFLOW_TRL](../target/silver/tables/adempiere__ad_workflow_trl.md) | ADEMPIERE.AD_WORKFLOW_TRL | AD_WORKFLOW_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__AD_ZOOMCONDITION](../target/silver/tables/adempiere__ad_zoomcondition.md) | ADEMPIERE.AD_ZOOMCONDITION | AD_ZOOMCONDITION_ID | incremental | 12 | 3 | 0 |
| [ADEMPIERE__ASP_CLIENTEXCEPTION](../target/silver/tables/adempiere__asp_clientexception.md) | ADEMPIERE.ASP_CLIENTEXCEPTION | ASP_CLIENTEXCEPTION_ID | incremental | 9 | 9 | 1 |
| [ADEMPIERE__ASP_CLIENTLEVEL](../target/silver/tables/adempiere__asp_clientlevel.md) | ADEMPIERE.ASP_CLIENTLEVEL | ASP_CLIENTLEVEL_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__ASP_FIELD](../target/silver/tables/adempiere__asp_field.md) | ADEMPIERE.ASP_FIELD | ASP_FIELD_ID | incremental | 10 | 2 | 1 |
| [ADEMPIERE__ASP_FORM](../target/silver/tables/adempiere__asp_form.md) | ADEMPIERE.ASP_FORM | ASP_FORM_ID | incremental | 11 | 2 | 1 |
| [ADEMPIERE__ASP_LEVEL](../target/silver/tables/adempiere__asp_level.md) | ADEMPIERE.ASP_LEVEL | ASP_LEVEL_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__ASP_MODULE](../target/silver/tables/adempiere__asp_module.md) | ADEMPIERE.ASP_MODULE | ASP_MODULE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__ASP_PROCESS](../target/silver/tables/adempiere__asp_process.md) | ADEMPIERE.ASP_PROCESS | ASP_PROCESS_ID | incremental | 11 | 2 | 1 |
| [ADEMPIERE__ASP_PROCESS_PARA](../target/silver/tables/adempiere__asp_process_para.md) | ADEMPIERE.ASP_PROCESS_PARA | ASP_PROCESS_PARA_ID | incremental | 10 | 2 | 1 |
| [ADEMPIERE__ASP_REF_LIST](../target/silver/tables/adempiere__asp_ref_list.md) | ADEMPIERE.ASP_REF_LIST | ASP_REF_LIST_ID | incremental | 10 | 3 | 1 |
| [ADEMPIERE__ASP_TAB](../target/silver/tables/adempiere__asp_tab.md) | ADEMPIERE.ASP_TAB | ASP_TAB_ID | incremental | 10 | 2 | 1 |
| [ADEMPIERE__ASP_TASK](../target/silver/tables/adempiere__asp_task.md) | ADEMPIERE.ASP_TASK | ASP_TASK_ID | incremental | 11 | 2 | 1 |
| [ADEMPIERE__ASP_WINDOW](../target/silver/tables/adempiere__asp_window.md) | ADEMPIERE.ASP_WINDOW | ASP_WINDOW_ID | incremental | 11 | 2 | 1 |
| [ADEMPIERE__ASP_WORKFLOW](../target/silver/tables/adempiere__asp_workflow.md) | ADEMPIERE.ASP_WORKFLOW | ASP_WORKFLOW_ID | incremental | 11 | 2 | 1 |
| [ADEMPIERE__A_ASSET](../target/silver/tables/adempiere__a_asset.md) | ADEMPIERE.A_ASSET | A_ASSET_ID | incremental | 21 | 16 | 2 |
| [ADEMPIERE__A_ASSET_ACCT](../target/silver/tables/adempiere__a_asset_acct.md) | ADEMPIERE.A_ASSET_ACCT | A_ASSET_ACCT_ID | incremental | 21 | 21 | 3 |
| [ADEMPIERE__A_ASSET_ADDITION](../target/silver/tables/adempiere__a_asset_addition.md) | ADEMPIERE.A_ASSET_ADDITION | A_ASSET_ADDITION_ID | incremental | 29 | 14 | 5 |
| [ADEMPIERE__A_ASSET_CHANGE](../target/silver/tables/adempiere__a_asset_change.md) | ADEMPIERE.A_ASSET_CHANGE | A_ASSET_CHANGE_ID | incremental | 12 | 16 | 4 |
| [ADEMPIERE__A_ASSET_CHANGE_AMT](../target/silver/tables/adempiere__a_asset_change_amt.md) | ADEMPIERE.A_ASSET_CHANGE_AMT | A_ASSET_CHANGE_ID, C_ACCTSCHEMA_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__A_ASSET_CLASS](../target/silver/tables/adempiere__a_asset_class.md) | ADEMPIERE.A_ASSET_CLASS | A_ASSET_CLASS_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__A_ASSET_DELIVERY](../target/silver/tables/adempiere__a_asset_delivery.md) | ADEMPIERE.A_ASSET_DELIVERY | A_ASSET_DELIVERY_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__A_ASSET_DISPOSED](../target/silver/tables/adempiere__a_asset_disposed.md) | ADEMPIERE.A_ASSET_DISPOSED | A_ASSET_DISPOSED_ID | incremental | 24 | 6 | 7 |
| [ADEMPIERE__A_ASSET_GROUP](../target/silver/tables/adempiere__a_asset_group.md) | ADEMPIERE.A_ASSET_GROUP | A_ASSET_GROUP_ID | incremental | 15 | 2 | 0 |
| [ADEMPIERE__A_ASSET_GROUP_ACCT](../target/silver/tables/adempiere__a_asset_group_acct.md) | ADEMPIERE.A_ASSET_GROUP_ACCT | A_ASSET_GROUP_ACCT_ID | incremental | 16 | 20 | 3 |
| [ADEMPIERE__A_ASSET_GROUP_TRL](../target/silver/tables/adempiere__a_asset_group_trl.md) | ADEMPIERE.A_ASSET_GROUP_TRL | A_ASSET_GROUP_ID, AD_LANGUAGE | incremental | 11 | 6 | 0 |
| [ADEMPIERE__A_ASSET_INFO_FIN](../target/silver/tables/adempiere__a_asset_info_fin.md) | ADEMPIERE.A_ASSET_INFO_FIN | A_ASSET_INFO_FIN_ID | incremental | 9 | 2 | 2 |
| [ADEMPIERE__A_ASSET_INFO_INS](../target/silver/tables/adempiere__a_asset_info_ins.md) | ADEMPIERE.A_ASSET_INFO_INS | A_ASSET_INFO_INS_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__A_ASSET_INFO_LIC](../target/silver/tables/adempiere__a_asset_info_lic.md) | ADEMPIERE.A_ASSET_INFO_LIC | A_ASSET_INFO_LIC_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__A_ASSET_INFO_OTH](../target/silver/tables/adempiere__a_asset_info_oth.md) | ADEMPIERE.A_ASSET_INFO_OTH | AD_CLIENT_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__A_ASSET_INFO_TAX](../target/silver/tables/adempiere__a_asset_info_tax.md) | ADEMPIERE.A_ASSET_INFO_TAX | A_ASSET_INFO_TAX_ID | incremental | 9 | 0 | 1 |
| [ADEMPIERE__A_ASSET_PRODUCT](../target/silver/tables/adempiere__a_asset_product.md) | ADEMPIERE.A_ASSET_PRODUCT | A_ASSET_PRODUCT_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__A_ASSET_RETIREMENT](../target/silver/tables/adempiere__a_asset_retirement.md) | ADEMPIERE.A_ASSET_RETIREMENT | A_ASSET_RETIREMENT_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__A_ASSET_REVAL](../target/silver/tables/adempiere__a_asset_reval.md) | ADEMPIERE.A_ASSET_REVAL | A_ASSET_REVAL_ID | incremental | 17 | 1 | 3 |
| [ADEMPIERE__A_ASSET_REVAL_ENTRY](../target/silver/tables/adempiere__a_asset_reval_entry.md) | ADEMPIERE.A_ASSET_REVAL_ENTRY | A_ASSET_REVAL_ENTRY_ID | incremental | 19 | 5 | 5 |
| [ADEMPIERE__A_ASSET_REVAL_INDEX](../target/silver/tables/adempiere__a_asset_reval_index.md) | ADEMPIERE.A_ASSET_REVAL_INDEX | A_ASSET_REVAL_INDEX_ID | incremental | 12 | 0 | 2 |
| [ADEMPIERE__A_ASSET_SPLIT](../target/silver/tables/adempiere__a_asset_split.md) | ADEMPIERE.A_ASSET_SPLIT | A_ASSET_SPLIT_ID | incremental | 19 | 2 | 2 |
| [ADEMPIERE__A_ASSET_SPREAD](../target/silver/tables/adempiere__a_asset_spread.md) | ADEMPIERE.A_ASSET_SPREAD | A_ASSET_SPREAD_ID | incremental | 22 | 0 | 0 |
| [ADEMPIERE__A_ASSET_TRANSFER](../target/silver/tables/adempiere__a_asset_transfer.md) | ADEMPIERE.A_ASSET_TRANSFER | A_ASSET_TRANSFER_ID | incremental | 27 | 13 | 4 |
| [ADEMPIERE__A_ASSET_TYPE](../target/silver/tables/adempiere__a_asset_type.md) | ADEMPIERE.A_ASSET_TYPE | A_ASSET_TYPE_ID | incremental | 13 | 0 | 3 |
| [ADEMPIERE__A_ASSET_USE](../target/silver/tables/adempiere__a_asset_use.md) | ADEMPIERE.A_ASSET_USE | A_ASSET_USE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__A_DEPRECIATION](../target/silver/tables/adempiere__a_depreciation.md) | ADEMPIERE.A_DEPRECIATION | A_DEPRECIATION_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__A_DEPRECIATION_BUILD](../target/silver/tables/adempiere__a_depreciation_build.md) | ADEMPIERE.A_DEPRECIATION_BUILD | A_DEPRECIATION_BUILD_ID | incremental | 3 | 3 | 1 |
| [ADEMPIERE__A_DEPRECIATION_CONVENTION](../target/silver/tables/adempiere__a_depreciation_convention.md) | ADEMPIERE.A_DEPRECIATION_CONVENTION | A_DEPRECIATION_CONVENTION_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__A_DEPRECIATION_ENTRY](../target/silver/tables/adempiere__a_depreciation_entry.md) | ADEMPIERE.A_DEPRECIATION_ENTRY | A_DEPRECIATION_ENTRY_ID | incremental | 22 | 5 | 4 |
| [ADEMPIERE__A_DEPRECIATION_EXP](../target/silver/tables/adempiere__a_depreciation_exp.md) | ADEMPIERE.A_DEPRECIATION_EXP | A_DEPRECIATION_EXP_ID | full | 19 | 8 | 2 |
| [ADEMPIERE__A_DEPRECIATION_FORECAST](../target/silver/tables/adempiere__a_depreciation_forecast.md) | ADEMPIERE.A_DEPRECIATION_FORECAST | A_DEPRECIATION_FORECAST_ID | incremental | 12 | 2 | 1 |
| [ADEMPIERE__A_DEPRECIATION_METHOD](../target/silver/tables/adempiere__a_depreciation_method.md) | ADEMPIERE.A_DEPRECIATION_METHOD | A_DEPRECIATION_METHOD_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL](../target/silver/tables/adempiere__a_depreciation_table_detail.md) | ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL | A_DEPRECIATION_TABLE_DETAIL_ID | incremental | 12 | 0 | 1 |
| [ADEMPIERE__A_DEPRECIATION_TABLE_HEADER](../target/silver/tables/adempiere__a_depreciation_table_header.md) | ADEMPIERE.A_DEPRECIATION_TABLE_HEADER | A_DEPRECIATION_TABLE_HEADER_ID | incremental | 13 | 0 | 2 |
| [ADEMPIERE__A_DEPRECIATION_WORKFILE](../target/silver/tables/adempiere__a_depreciation_workfile.md) | ADEMPIERE.A_DEPRECIATION_WORKFILE | A_DEPRECIATION_WORKFILE_ID | full | 26 | 3 | 2 |
| [ADEMPIERE__A_FUNDINGMODE](../target/silver/tables/adempiere__a_fundingmode.md) | ADEMPIERE.A_FUNDINGMODE | A_FUNDINGMODE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__A_FUNDINGMODE_ACCT](../target/silver/tables/adempiere__a_fundingmode_acct.md) | ADEMPIERE.A_FUNDINGMODE_ACCT | every source row | full | 10 | 3 | 0 |
| [ADEMPIERE__A_REGISTRATION](../target/silver/tables/adempiere__a_registration.md) | ADEMPIERE.A_REGISTRATION | A_REGISTRATION_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__A_REGISTRATIONATTRIBUTE](../target/silver/tables/adempiere__a_registrationattribute.md) | ADEMPIERE.A_REGISTRATIONATTRIBUTE | A_REGISTRATIONATTRIBUTE_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__A_REGISTRATIONPRODUCT](../target/silver/tables/adempiere__a_registrationproduct.md) | ADEMPIERE.A_REGISTRATIONPRODUCT | A_REGISTRATIONATTRIBUTE_ID, M_PRODUCT_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__A_REGISTRATIONVALUE](../target/silver/tables/adempiere__a_registrationvalue.md) | ADEMPIERE.A_REGISTRATIONVALUE | A_REGISTRATION_ID, A_REGISTRATIONATTRIBUTE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__B_BID](../target/silver/tables/adempiere__b_bid.md) | ADEMPIERE.B_BID | B_BID_ID | incremental | 13 | 4 | 0 |
| [ADEMPIERE__B_BIDCOMMENT](../target/silver/tables/adempiere__b_bidcomment.md) | ADEMPIERE.B_BIDCOMMENT | B_TOPIC_ID, B_BIDCOMMENT_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__B_BUYER](../target/silver/tables/adempiere__b_buyer.md) | ADEMPIERE.B_BUYER | AD_USER_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__B_BUYERFUNDS](../target/silver/tables/adempiere__b_buyerfunds.md) | ADEMPIERE.B_BUYERFUNDS | B_BUYERFUNDS_ID | incremental | 11 | 4 | 0 |
| [ADEMPIERE__B_OFFER](../target/silver/tables/adempiere__b_offer.md) | ADEMPIERE.B_OFFER | B_OFFER_ID | incremental | 13 | 4 | 0 |
| [ADEMPIERE__B_SELLER](../target/silver/tables/adempiere__b_seller.md) | ADEMPIERE.B_SELLER | AD_USER_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__B_SELLERFUNDS](../target/silver/tables/adempiere__b_sellerfunds.md) | ADEMPIERE.B_SELLERFUNDS | B_SELLERFUNDS_ID | incremental | 11 | 4 | 0 |
| [ADEMPIERE__B_TOPIC](../target/silver/tables/adempiere__b_topic.md) | ADEMPIERE.B_TOPIC | B_TOPIC_ID | incremental | 17 | 2 | 0 |
| [ADEMPIERE__B_TOPICCATEGORY](../target/silver/tables/adempiere__b_topiccategory.md) | ADEMPIERE.B_TOPICCATEGORY | B_TOPICCATEGORY_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__B_TOPICTYPE](../target/silver/tables/adempiere__b_topictype.md) | ADEMPIERE.B_TOPICTYPE | B_TOPICTYPE_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__CM_ACCESSCONTAINER](../target/silver/tables/adempiere__cm_accesscontainer.md) | ADEMPIERE.CM_ACCESSCONTAINER | CM_ACCESSPROFILE_ID, CM_CONTAINER_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__CM_ACCESSLISTBPGROUP](../target/silver/tables/adempiere__cm_accesslistbpgroup.md) | ADEMPIERE.CM_ACCESSLISTBPGROUP | CM_ACCESSPROFILE_ID, C_BP_GROUP_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__CM_ACCESSLISTROLE](../target/silver/tables/adempiere__cm_accesslistrole.md) | ADEMPIERE.CM_ACCESSLISTROLE | CM_ACCESSPROFILE_ID, AD_ROLE_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__CM_ACCESSMEDIA](../target/silver/tables/adempiere__cm_accessmedia.md) | ADEMPIERE.CM_ACCESSMEDIA | CM_MEDIA_ID, CM_ACCESSPROFILE_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__CM_ACCESSNEWSCHANNEL](../target/silver/tables/adempiere__cm_accessnewschannel.md) | ADEMPIERE.CM_ACCESSNEWSCHANNEL | CM_ACCESSPROFILE_ID, CM_NEWSCHANNEL_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__CM_ACCESSPROFILE](../target/silver/tables/adempiere__cm_accessprofile.md) | ADEMPIERE.CM_ACCESSPROFILE | CM_ACCESSPROFILE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__CM_ACCESSSTAGE](../target/silver/tables/adempiere__cm_accessstage.md) | ADEMPIERE.CM_ACCESSSTAGE | CM_ACCESSPROFILE_ID, CM_CSTAGE_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__CM_AD](../target/silver/tables/adempiere__cm_ad.md) | ADEMPIERE.CM_AD | CM_AD_ID | incremental | 20 | 2 | 0 |
| [ADEMPIERE__CM_AD_CAT](../target/silver/tables/adempiere__cm_ad_cat.md) | ADEMPIERE.CM_AD_CAT | CM_AD_CAT_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__CM_BROADCASTSERVER](../target/silver/tables/adempiere__cm_broadcastserver.md) | ADEMPIERE.CM_BROADCASTSERVER | CM_BROADCASTSERVER_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__CM_CHAT](../target/silver/tables/adempiere__cm_chat.md) | ADEMPIERE.CM_CHAT | CM_CHAT_ID | incremental | 11 | 2 | 2 |
| [ADEMPIERE__CM_CHATENTRY](../target/silver/tables/adempiere__cm_chatentry.md) | ADEMPIERE.CM_CHATENTRY | CM_CHATENTRY_ID | incremental | 11 | 4 | 3 |
| [ADEMPIERE__CM_CHATTYPE](../target/silver/tables/adempiere__cm_chattype.md) | ADEMPIERE.CM_CHATTYPE | CM_CHATTYPE_ID | incremental | 10 | 1 | 1 |
| [ADEMPIERE__CM_CHATTYPEUPDATE](../target/silver/tables/adempiere__cm_chattypeupdate.md) | ADEMPIERE.CM_CHATTYPEUPDATE | CM_CHATTYPE_ID, AD_USER_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__CM_CHATUPDATE](../target/silver/tables/adempiere__cm_chatupdate.md) | ADEMPIERE.CM_CHATUPDATE | CM_CHAT_ID, AD_USER_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__CM_CONTAINER](../target/silver/tables/adempiere__cm_container.md) | ADEMPIERE.CM_CONTAINER | CM_CONTAINER_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__CM_CONTAINERTTABLE](../target/silver/tables/adempiere__cm_containerttable.md) | ADEMPIERE.CM_CONTAINERTTABLE | CM_CONTAINERTTABLE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_CONTAINER_ELEMENT](../target/silver/tables/adempiere__cm_container_element.md) | ADEMPIERE.CM_CONTAINER_ELEMENT | CM_CONTAINER_ELEMENT_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__CM_CONTAINER_ELEMENT_TRL](../target/silver/tables/adempiere__cm_container_element_trl.md) | ADEMPIERE.CM_CONTAINER_ELEMENT_TRL | CM_CONTAINER_ELEMENT_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_CONTAINER_TRL](../target/silver/tables/adempiere__cm_container_trl.md) | ADEMPIERE.CM_CONTAINER_TRL | CM_CONTAINER_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_CONTAINER_URL](../target/silver/tables/adempiere__cm_container_url.md) | ADEMPIERE.CM_CONTAINER_URL | CM_CONTAINER_URL_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__CM_CSTAGE](../target/silver/tables/adempiere__cm_cstage.md) | ADEMPIERE.CM_CSTAGE | CM_CSTAGE_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__CM_CSTAGETTABLE](../target/silver/tables/adempiere__cm_cstagettable.md) | ADEMPIERE.CM_CSTAGETTABLE | CM_CSTAGETTABLE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_CSTAGE_ELEMENT](../target/silver/tables/adempiere__cm_cstage_element.md) | ADEMPIERE.CM_CSTAGE_ELEMENT | CM_CSTAGE_ELEMENT_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__CM_CSTAGE_ELEMENT_TRL](../target/silver/tables/adempiere__cm_cstage_element_trl.md) | ADEMPIERE.CM_CSTAGE_ELEMENT_TRL | CM_CSTAGE_ELEMENT_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_CSTAGE_TRL](../target/silver/tables/adempiere__cm_cstage_trl.md) | ADEMPIERE.CM_CSTAGE_TRL | CM_CSTAGE_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_MEDIA](../target/silver/tables/adempiere__cm_media.md) | ADEMPIERE.CM_MEDIA | CM_MEDIA_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_MEDIADEPLOY](../target/silver/tables/adempiere__cm_mediadeploy.md) | ADEMPIERE.CM_MEDIADEPLOY | CM_MEDIADEPLOY_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_MEDIA_SERVER](../target/silver/tables/adempiere__cm_media_server.md) | ADEMPIERE.CM_MEDIA_SERVER | CM_MEDIA_SERVER_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__CM_NEWSCHANNEL](../target/silver/tables/adempiere__cm_newschannel.md) | ADEMPIERE.CM_NEWSCHANNEL | CM_NEWSCHANNEL_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_NEWSITEM](../target/silver/tables/adempiere__cm_newsitem.md) | ADEMPIERE.CM_NEWSITEM | CM_NEWSITEM_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__CM_TEMPLATE](../target/silver/tables/adempiere__cm_template.md) | ADEMPIERE.CM_TEMPLATE | CM_TEMPLATE_ID | incremental | 15 | 1 | 0 |
| [ADEMPIERE__CM_TEMPLATETABLE](../target/silver/tables/adempiere__cm_templatetable.md) | ADEMPIERE.CM_TEMPLATETABLE | CM_TEMPLATETABLE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_TEMPLATE_AD_CAT](../target/silver/tables/adempiere__cm_template_ad_cat.md) | ADEMPIERE.CM_TEMPLATE_AD_CAT | CM_AD_CAT_ID, CM_TEMPLATE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__CM_WEBPROJECT](../target/silver/tables/adempiere__cm_webproject.md) | ADEMPIERE.CM_WEBPROJECT | CM_WEBPROJECT_ID | incremental | 18 | 4 | 0 |
| [ADEMPIERE__CM_WEBPROJECT_DOMAIN](../target/silver/tables/adempiere__cm_webproject_domain.md) | ADEMPIERE.CM_WEBPROJECT_DOMAIN | CM_WEBPROJECT_DOMAIN_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__CM_WIKITOKEN](../target/silver/tables/adempiere__cm_wikitoken.md) | ADEMPIERE.CM_WIKITOKEN | CM_WIKITOKEN_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__C_1099BOX](../target/silver/tables/adempiere__c_1099box.md) | ADEMPIERE.C_1099BOX | C_1099BOX_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__C_ACCTPROCESSOR](../target/silver/tables/adempiere__c_acctprocessor.md) | ADEMPIERE.C_ACCTPROCESSOR | C_ACCTPROCESSOR_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__C_ACCTSCHEMA](../target/silver/tables/adempiere__c_acctschema.md) | ADEMPIERE.C_ACCTSCHEMA | C_ACCTSCHEMA_ID | full | 24 | 6 | 5 |
| [ADEMPIERE__C_ACCTSCHEMA_DEFAULT](../target/silver/tables/adempiere__c_acctschema_default.md) | ADEMPIERE.C_ACCTSCHEMA_DEFAULT | C_ACCTSCHEMA_ID | incremental | 43 | 75 | 0 |
| [ADEMPIERE__C_ACCTSCHEMA_ELEMENT](../target/silver/tables/adempiere__c_acctschema_element.md) | ADEMPIERE.C_ACCTSCHEMA_ELEMENT | C_ACCTSCHEMA_ELEMENT_ID | full | 14 | 14 | 1 |
| [ADEMPIERE__C_ACCTSCHEMA_GL](../target/silver/tables/adempiere__c_acctschema_gl.md) | ADEMPIERE.C_ACCTSCHEMA_GL | C_ACCTSCHEMA_ID | incremental | 16 | 11 | 0 |
| [ADEMPIERE__C_ACTIVITY](../target/silver/tables/adempiere__c_activity.md) | ADEMPIERE.C_ACTIVITY | C_ACTIVITY_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__C_ACTIVITY_TRL](../target/silver/tables/adempiere__c_activity_trl.md) | ADEMPIERE.C_ACTIVITY_TRL | AD_LANGUAGE, C_ACTIVITY_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_ADDRESSTRANSACTION](../target/silver/tables/adempiere__c_addresstransaction.md) | ADEMPIERE.C_ADDRESSTRANSACTION | C_ADDRESSTRANSACTION_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_ADDRESSVALIDATION](../target/silver/tables/adempiere__c_addressvalidation.md) | ADEMPIERE.C_ADDRESSVALIDATION | C_ADDRESSVALIDATION_ID | incremental | 13 | 5 | 0 |
| [ADEMPIERE__C_ADDRESSVALIDATIONCFG](../target/silver/tables/adempiere__c_addressvalidationcfg.md) | ADEMPIERE.C_ADDRESSVALIDATIONCFG | C_ADDRESSVALIDATIONCFG_ID | incremental | 11 | 4 | 0 |
| [ADEMPIERE__C_ALLOCATIONHDR](../target/silver/tables/adempiere__c_allocationhdr.md) | ADEMPIERE.C_ALLOCATIONHDR | C_ALLOCATIONHDR_ID | full | 19 | 3 | 2 |
| [ADEMPIERE__C_ALLOCATIONLINE](../target/silver/tables/adempiere__c_allocationline.md) | ADEMPIERE.C_ALLOCATIONLINE | C_ALLOCATIONLINE_ID | incremental | 12 | 8 | 0 |
| [ADEMPIERE__C_BANK](../target/silver/tables/adempiere__c_bank.md) | ADEMPIERE.C_BANK | C_BANK_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__C_BANKACCOUNT](../target/silver/tables/adempiere__c_bankaccount.md) | ADEMPIERE.C_BANKACCOUNT | C_BANKACCOUNT_ID | incremental | 17 | 2 | 1 |
| [ADEMPIERE__C_BANKACCOUNTDOC](../target/silver/tables/adempiere__c_bankaccountdoc.md) | ADEMPIERE.C_BANKACCOUNTDOC | C_BANKACCOUNTDOC_ID | full | 12 | 2 | 1 |
| [ADEMPIERE__C_BANKACCOUNT_ACCT](../target/silver/tables/adempiere__c_bankaccount_acct.md) | ADEMPIERE.C_BANKACCOUNT_ACCT | C_BANKACCOUNT_ID, C_ACCTSCHEMA_ID | full | 15 | 14 | 0 |
| [ADEMPIERE__C_BANKACCOUNT_PROCESSOR](../target/silver/tables/adempiere__c_bankaccount_processor.md) | ADEMPIERE.C_BANKACCOUNT_PROCESSOR | C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID | incremental | 22 | 3 | 0 |
| [ADEMPIERE__C_BANKSTATEMENT](../target/silver/tables/adempiere__c_bankstatement.md) | ADEMPIERE.C_BANKSTATEMENT | C_BANKSTATEMENT_ID | full | 21 | 2 | 2 |
| [ADEMPIERE__C_BANKSTATEMENTLINE](../target/silver/tables/adempiere__c_bankstatementline.md) | ADEMPIERE.C_BANKSTATEMENTLINE | C_BANKSTATEMENTLINE_ID | full | 21 | 7 | 0 |
| [ADEMPIERE__C_BANKSTATEMENTLOADER](../target/silver/tables/adempiere__c_bankstatementloader.md) | ADEMPIERE.C_BANKSTATEMENTLOADER | C_BANKSTATEMENTLOADER_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__C_BANKSTATEMENTMATCHER](../target/silver/tables/adempiere__c_bankstatementmatcher.md) | ADEMPIERE.C_BANKSTATEMENTMATCHER | C_BANKSTATEMENTMATCHER_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__C_BANKTRANSFER](../target/silver/tables/adempiere__c_banktransfer.md) | ADEMPIERE.C_BANKTRANSFER | C_BANKTRANSFER_ID | incremental | 30 | 11 | 4 |
| [ADEMPIERE__C_BPARTNER](../target/silver/tables/adempiere__c_bpartner.md) | ADEMPIERE.C_BPARTNER | C_BPARTNER_ID | incremental | 21 | 20 | 7 |
| [ADEMPIERE__C_BPARTNER_LOCATION](../target/silver/tables/adempiere__c_bpartner_location.md) | ADEMPIERE.C_BPARTNER_LOCATION | C_BPARTNER_LOCATION_ID | incremental | 15 | 5 | 0 |
| [ADEMPIERE__C_BPARTNER_PRODUCT](../target/silver/tables/adempiere__c_bpartner_product.md) | ADEMPIERE.C_BPARTNER_PRODUCT | C_BPARTNER_ID, M_PRODUCT_ID | full | 12 | 2 | 0 |
| [ADEMPIERE__C_BP_BANKACCOUNT](../target/silver/tables/adempiere__c_bp_bankaccount.md) | ADEMPIERE.C_BP_BANKACCOUNT | C_BP_BANKACCOUNT_ID | incremental | 10 | 4 | 5 |
| [ADEMPIERE__C_BP_CUSTOMER_ACCT](../target/silver/tables/adempiere__c_bp_customer_acct.md) | ADEMPIERE.C_BP_CUSTOMER_ACCT | C_BPARTNER_ID, C_ACCTSCHEMA_ID | full | 9 | 5 | 0 |
| [ADEMPIERE__C_BP_EDI](../target/silver/tables/adempiere__c_bp_edi.md) | ADEMPIERE.C_BP_EDI | C_BP_EDI_ID | incremental | 22 | 3 | 1 |
| [ADEMPIERE__C_BP_EMPLOYEE_ACCT](../target/silver/tables/adempiere__c_bp_employee_acct.md) | ADEMPIERE.C_BP_EMPLOYEE_ACCT | C_BPARTNER_ID, C_ACCTSCHEMA_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__C_BP_GROUP](../target/silver/tables/adempiere__c_bp_group.md) | ADEMPIERE.C_BP_GROUP | C_BP_GROUP_ID | incremental | 12 | 6 | 1 |
| [ADEMPIERE__C_BP_GROUP_ACCT](../target/silver/tables/adempiere__c_bp_group_acct.md) | ADEMPIERE.C_BP_GROUP_ACCT | C_ACCTSCHEMA_ID, C_BP_GROUP_ID | full | 17 | 15 | 0 |
| [ADEMPIERE__C_BP_RELATION](../target/silver/tables/adempiere__c_bp_relation.md) | ADEMPIERE.C_BP_RELATION | C_BP_RELATION_ID | incremental | 16 | 4 | 0 |
| [ADEMPIERE__C_BP_SHIPPINGACCT](../target/silver/tables/adempiere__c_bp_shippingacct.md) | ADEMPIERE.C_BP_SHIPPINGACCT | C_BP_SHIPPINGACCT_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__C_BP_VENDOR_ACCT](../target/silver/tables/adempiere__c_bp_vendor_acct.md) | ADEMPIERE.C_BP_VENDOR_ACCT | C_ACCTSCHEMA_ID, C_BPARTNER_ID | full | 9 | 5 | 0 |
| [ADEMPIERE__C_BP_WITHHOLDING](../target/silver/tables/adempiere__c_bp_withholding.md) | ADEMPIERE.C_BP_WITHHOLDING | C_BPARTNER_ID, C_WITHHOLDING_ID | full | 11 | 2 | 0 |
| [ADEMPIERE__C_CALENDAR](../target/silver/tables/adempiere__c_calendar.md) | ADEMPIERE.C_CALENDAR | C_CALENDAR_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__C_CAMPAIGN](../target/silver/tables/adempiere__c_campaign.md) | ADEMPIERE.C_CAMPAIGN | C_CAMPAIGN_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__C_CAMPAIGN_TRL](../target/silver/tables/adempiere__c_campaign_trl.md) | ADEMPIERE.C_CAMPAIGN_TRL | AD_LANGUAGE, C_CAMPAIGN_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_CASH](../target/silver/tables/adempiere__c_cash.md) | ADEMPIERE.C_CASH | C_CASH_ID | full | 19 | 8 | 2 |
| [ADEMPIERE__C_CASHBOOK](../target/silver/tables/adempiere__c_cashbook.md) | ADEMPIERE.C_CASHBOOK | C_CASHBOOK_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__C_CASHBOOK_ACCT](../target/silver/tables/adempiere__c_cashbook_acct.md) | ADEMPIERE.C_CASHBOOK_ACCT | C_CASHBOOK_ID, C_ACCTSCHEMA_ID | full | 9 | 7 | 0 |
| [ADEMPIERE__C_CASHLINE](../target/silver/tables/adempiere__c_cashline.md) | ADEMPIERE.C_CASHLINE | C_CASHLINE_ID | full | 13 | 6 | 1 |
| [ADEMPIERE__C_CASHPLAN](../target/silver/tables/adempiere__c_cashplan.md) | ADEMPIERE.C_CASHPLAN | C_CASHPLAN_ID | full | 14 | 7 | 1 |
| [ADEMPIERE__C_CASHPLANLINE](../target/silver/tables/adempiere__c_cashplanline.md) | ADEMPIERE.C_CASHPLANLINE | C_CASHPLANLINE_ID | incremental | 13 | 12 | 0 |
| [ADEMPIERE__C_CHANNEL](../target/silver/tables/adempiere__c_channel.md) | ADEMPIERE.C_CHANNEL | C_CHANNEL_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__C_CHARGE](../target/silver/tables/adempiere__c_charge.md) | ADEMPIERE.C_CHARGE | C_CHARGE_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__C_CHARGETYPE](../target/silver/tables/adempiere__c_chargetype.md) | ADEMPIERE.C_CHARGETYPE | C_CHARGETYPE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__C_CHARGETYPE_DOCTYPE](../target/silver/tables/adempiere__c_chargetype_doctype.md) | ADEMPIERE.C_CHARGETYPE_DOCTYPE | C_CHARGETYPE_ID, C_DOCTYPE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_CHARGE_ACCT](../target/silver/tables/adempiere__c_charge_acct.md) | ADEMPIERE.C_CHARGE_ACCT | C_CHARGE_ID, C_ACCTSCHEMA_ID | full | 10 | 4 | 0 |
| [ADEMPIERE__C_CHARGE_TRL](../target/silver/tables/adempiere__c_charge_trl.md) | ADEMPIERE.C_CHARGE_TRL | AD_LANGUAGE, C_CHARGE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_CITY](../target/silver/tables/adempiere__c_city.md) | ADEMPIERE.C_CITY | C_CITY_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__C_COMMISSION](../target/silver/tables/adempiere__c_commission.md) | ADEMPIERE.C_COMMISSION | C_COMMISSION_ID | incremental | 14 | 4 | 2 |
| [ADEMPIERE__C_COMMISSIONAMT](../target/silver/tables/adempiere__c_commissionamt.md) | ADEMPIERE.C_COMMISSIONAMT | C_COMMISSIONAMT_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__C_COMMISSIONDETAIL](../target/silver/tables/adempiere__c_commissiondetail.md) | ADEMPIERE.C_COMMISSIONDETAIL | C_COMMISSIONDETAIL_ID | incremental | 13 | 4 | 0 |
| [ADEMPIERE__C_COMMISSIONLINE](../target/silver/tables/adempiere__c_commissionline.md) | ADEMPIERE.C_COMMISSIONLINE | C_COMMISSIONLINE_ID | incremental | 16 | 7 | 1 |
| [ADEMPIERE__C_COMMISSIONRUN](../target/silver/tables/adempiere__c_commissionrun.md) | ADEMPIERE.C_COMMISSIONRUN | C_COMMISSIONRUN_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__C_CONTACTACTIVITY](../target/silver/tables/adempiere__c_contactactivity.md) | ADEMPIERE.C_CONTACTACTIVITY | C_CONTACTACTIVITY_ID | incremental | 11 | 3 | 1 |
| [ADEMPIERE__C_CONVERSIONTYPE](../target/silver/tables/adempiere__c_conversiontype.md) | ADEMPIERE.C_CONVERSIONTYPE | C_CONVERSIONTYPE_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__C_COUNTRY](../target/silver/tables/adempiere__c_country.md) | ADEMPIERE.C_COUNTRY | C_COUNTRY_ID | incremental | 16 | 5 | 0 |
| [ADEMPIERE__C_COUNTRYGROUP](../target/silver/tables/adempiere__c_countrygroup.md) | ADEMPIERE.C_COUNTRYGROUP | C_COUNTRYGROUP_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__C_COUNTRYGROUPCOUNTRY](../target/silver/tables/adempiere__c_countrygroupcountry.md) | ADEMPIERE.C_COUNTRYGROUPCOUNTRY | C_COUNTRYGROUPCOUNTRY_ID | incremental | 8 | 6 | 0 |
| [ADEMPIERE__C_COUNTRYGROUP_TRL](../target/silver/tables/adempiere__c_countrygroup_trl.md) | ADEMPIERE.C_COUNTRYGROUP_TRL | AD_LANGUAGE, C_COUNTRYGROUP_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_COUNTRY_TRL](../target/silver/tables/adempiere__c_country_trl.md) | ADEMPIERE.C_COUNTRY_TRL | C_COUNTRY_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_CURRENCY](../target/silver/tables/adempiere__c_currency.md) | ADEMPIERE.C_CURRENCY | C_CURRENCY_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__C_CURRENCY_ACCT](../target/silver/tables/adempiere__c_currency_acct.md) | ADEMPIERE.C_CURRENCY_ACCT | C_ACCTSCHEMA_ID, C_CURRENCY_ID | incremental | 9 | 6 | 0 |
| [ADEMPIERE__C_CURRENCY_TRL](../target/silver/tables/adempiere__c_currency_trl.md) | ADEMPIERE.C_CURRENCY_TRL | C_CURRENCY_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_CYCLE](../target/silver/tables/adempiere__c_cycle.md) | ADEMPIERE.C_CYCLE | C_CYCLE_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__C_CYCLEPHASE](../target/silver/tables/adempiere__c_cyclephase.md) | ADEMPIERE.C_CYCLEPHASE | C_CYCLESTEP_ID, C_PHASE_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__C_CYCLESTEP](../target/silver/tables/adempiere__c_cyclestep.md) | ADEMPIERE.C_CYCLESTEP | C_CYCLESTEP_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__C_DEPOSITBATCH](../target/silver/tables/adempiere__c_depositbatch.md) | ADEMPIERE.C_DEPOSITBATCH | C_DEPOSITBATCH_ID | full | 17 | 3 | 2 |
| [ADEMPIERE__C_DEPOSITBATCHLINE](../target/silver/tables/adempiere__c_depositbatchline.md) | ADEMPIERE.C_DEPOSITBATCHLINE | C_DEPOSITBATCHLINE_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__C_DOCBASEGROUP](../target/silver/tables/adempiere__c_docbasegroup.md) | ADEMPIERE.C_DOCBASEGROUP | C_DOCBASEGROUP_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__C_DOCBASEGROUPLINE](../target/silver/tables/adempiere__c_docbasegroupline.md) | ADEMPIERE.C_DOCBASEGROUPLINE | C_DOCBASEGROUPLINE_ID | incremental | 10 | 5 | 1 |
| [ADEMPIERE__C_DOCTYPE](../target/silver/tables/adempiere__c_doctype.md) | ADEMPIERE.C_DOCTYPE | C_DOCTYPE_ID | incremental | 27 | 8 | 3 |
| [ADEMPIERE__C_DOCTYPECOUNTER](../target/silver/tables/adempiere__c_doctypecounter.md) | ADEMPIERE.C_DOCTYPECOUNTER | C_DOCTYPECOUNTER_ID | incremental | 12 | 2 | 1 |
| [ADEMPIERE__C_DOCTYPE_TRL](../target/silver/tables/adempiere__c_doctype_trl.md) | ADEMPIERE.C_DOCTYPE_TRL | C_DOCTYPE_ID, AD_LANGUAGE | incremental | 12 | 2 | 0 |
| [ADEMPIERE__C_DUNNING](../target/silver/tables/adempiere__c_dunning.md) | ADEMPIERE.C_DUNNING | C_DUNNING_ID | incremental | 12 | 0 | 0 |
| [ADEMPIERE__C_DUNNINGLEVEL](../target/silver/tables/adempiere__c_dunninglevel.md) | ADEMPIERE.C_DUNNINGLEVEL | C_DUNNINGLEVEL_ID | incremental | 20 | 3 | 1 |
| [ADEMPIERE__C_DUNNINGLEVEL_TRL](../target/silver/tables/adempiere__c_dunninglevel_trl.md) | ADEMPIERE.C_DUNNINGLEVEL_TRL | AD_LANGUAGE, C_DUNNINGLEVEL_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_DUNNINGRUN](../target/silver/tables/adempiere__c_dunningrun.md) | ADEMPIERE.C_DUNNINGRUN | C_DUNNINGRUN_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_DUNNINGRUNENTRY](../target/silver/tables/adempiere__c_dunningrunentry.md) | ADEMPIERE.C_DUNNINGRUNENTRY | C_DUNNINGRUNENTRY_ID | full | 17 | 7 | 0 |
| [ADEMPIERE__C_DUNNINGRUNLINE](../target/silver/tables/adempiere__c_dunningrunline.md) | ADEMPIERE.C_DUNNINGRUNLINE | C_DUNNINGRUNLINE_ID | incremental | 19 | 4 | 0 |
| [ADEMPIERE__C_ELEMENT](../target/silver/tables/adempiere__c_element.md) | ADEMPIERE.C_ELEMENT | C_ELEMENT_ID | incremental | 12 | 3 | 1 |
| [ADEMPIERE__C_ELEMENTVALUE](../target/silver/tables/adempiere__c_elementvalue.md) | ADEMPIERE.C_ELEMENTVALUE | C_ELEMENTVALUE_ID | incremental | 20 | 5 | 3 |
| [ADEMPIERE__C_ELEMENTVALUE_TRL](../target/silver/tables/adempiere__c_elementvalue_trl.md) | ADEMPIERE.C_ELEMENTVALUE_TRL | C_ELEMENTVALUE_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_GREETING](../target/silver/tables/adempiere__c_greeting.md) | ADEMPIERE.C_GREETING | C_GREETING_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__C_GREETING_TRL](../target/silver/tables/adempiere__c_greeting_trl.md) | ADEMPIERE.C_GREETING_TRL | AD_LANGUAGE, C_GREETING_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_INTERORG_ACCT](../target/silver/tables/adempiere__c_interorg_acct.md) | ADEMPIERE.C_INTERORG_ACCT | C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID | incremental | 11 | 5 | 0 |
| [ADEMPIERE__C_INVOICE](../target/silver/tables/adempiere__c_invoice.md) | ADEMPIERE.C_INVOICE | C_INVOICE_ID | full | 37 | 27 | 4 |
| [ADEMPIERE__C_INVOICEBATCH](../target/silver/tables/adempiere__c_invoicebatch.md) | ADEMPIERE.C_INVOICEBATCH | C_INVOICEBATCH_ID | full | 16 | 3 | 0 |
| [ADEMPIERE__C_INVOICEBATCHLINE](../target/silver/tables/adempiere__c_invoicebatchline.md) | ADEMPIERE.C_INVOICEBATCHLINE | C_INVOICEBATCHLINE_ID | full | 25 | 15 | 0 |
| [ADEMPIERE__C_INVOICELINE](../target/silver/tables/adempiere__c_invoiceline.md) | ADEMPIERE.C_INVOICELINE | C_INVOICELINE_ID | full | 20 | 23 | 1 |
| [ADEMPIERE__C_INVOICEPAYSCHEDULE](../target/silver/tables/adempiere__c_invoicepayschedule.md) | ADEMPIERE.C_INVOICEPAYSCHEDULE | C_INVOICEPAYSCHEDULE_ID | incremental | 15 | 2 | 0 |
| [ADEMPIERE__C_INVOICESCHEDULE](../target/silver/tables/adempiere__c_invoiceschedule.md) | ADEMPIERE.C_INVOICESCHEDULE | C_INVOICESCHEDULE_ID | incremental | 12 | 0 | 3 |
| [ADEMPIERE__C_INVOICETAX](../target/silver/tables/adempiere__c_invoicetax.md) | ADEMPIERE.C_INVOICETAX | C_TAX_ID, C_INVOICE_ID | full | 13 | 3 | 0 |
| [ADEMPIERE__C_JOB](../target/silver/tables/adempiere__c_job.md) | ADEMPIERE.C_JOB | C_JOB_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__C_JOBASSIGNMENT](../target/silver/tables/adempiere__c_jobassignment.md) | ADEMPIERE.C_JOBASSIGNMENT | C_JOBASSIGNMENT_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_JOBCATEGORY](../target/silver/tables/adempiere__c_jobcategory.md) | ADEMPIERE.C_JOBCATEGORY | C_JOBCATEGORY_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__C_JOBREMUNERATION](../target/silver/tables/adempiere__c_jobremuneration.md) | ADEMPIERE.C_JOBREMUNERATION | C_JOBREMUNERATION_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_LANDEDCOST](../target/silver/tables/adempiere__c_landedcost.md) | ADEMPIERE.C_LANDEDCOST | C_LANDEDCOST_ID | incremental | 10 | 5 | 1 |
| [ADEMPIERE__C_LANDEDCOSTALLOCATION](../target/silver/tables/adempiere__c_landedcostallocation.md) | ADEMPIERE.C_LANDEDCOSTALLOCATION | C_LANDEDCOSTALLOCATION_ID | incremental | 13 | 5 | 0 |
| [ADEMPIERE__C_LOCATION](../target/silver/tables/adempiere__c_location.md) | ADEMPIERE.C_LOCATION | C_LOCATION_ID | incremental | 9 | 6 | 0 |
| [ADEMPIERE__C_NONBUSINESSDAY](../target/silver/tables/adempiere__c_nonbusinessday.md) | ADEMPIERE.C_NONBUSINESSDAY | C_NONBUSINESSDAY_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__C_ONLINETRXHISTORY](../target/silver/tables/adempiere__c_onlinetrxhistory.md) | ADEMPIERE.C_ONLINETRXHISTORY | C_ONLINETRXHISTORY_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__C_OPPORTUNITY](../target/silver/tables/adempiere__c_opportunity.md) | ADEMPIERE.C_OPPORTUNITY | C_OPPORTUNITY_ID | incremental | 15 | 7 | 0 |
| [ADEMPIERE__C_ORDER](../target/silver/tables/adempiere__c_order.md) | ADEMPIERE.C_ORDER | C_ORDER_ID | full | 46 | 38 | 8 |
| [ADEMPIERE__C_ORDERLANDEDCOST](../target/silver/tables/adempiere__c_orderlandedcost.md) | ADEMPIERE.C_ORDERLANDEDCOST | C_ORDERLANDEDCOST_ID | incremental | 13 | 2 | 1 |
| [ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION](../target/silver/tables/adempiere__c_orderlandedcostallocation.md) | ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION | C_ORDERLANDEDCOSTALLOCATION_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__C_ORDERLINE](../target/silver/tables/adempiere__c_orderline.md) | ADEMPIERE.C_ORDERLINE | C_ORDERLINE_ID | full | 29 | 25 | 0 |
| [ADEMPIERE__C_ORDERPAYSCHEDULE](../target/silver/tables/adempiere__c_orderpayschedule.md) | ADEMPIERE.C_ORDERPAYSCHEDULE | C_ORDERPAYSCHEDULE_ID | incremental | 15 | 2 | 0 |
| [ADEMPIERE__C_ORDERSOURCE](../target/silver/tables/adempiere__c_ordersource.md) | ADEMPIERE.C_ORDERSOURCE | C_ORDERSOURCE_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__C_ORDERTAX](../target/silver/tables/adempiere__c_ordertax.md) | ADEMPIERE.C_ORDERTAX | C_ORDER_ID, C_TAX_ID | full | 13 | 3 | 0 |
| [ADEMPIERE__C_ORGASSIGNMENT](../target/silver/tables/adempiere__c_orgassignment.md) | ADEMPIERE.C_ORGASSIGNMENT | C_ORGASSIGNMENT_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_PAYMENT](../target/silver/tables/adempiere__c_payment.md) | ADEMPIERE.C_PAYMENT | C_PAYMENT_ID | full | 31 | 24 | 7 |
| [ADEMPIERE__C_PAYMENTALLOCATE](../target/silver/tables/adempiere__c_paymentallocate.md) | ADEMPIERE.C_PAYMENTALLOCATE | C_PAYMENTALLOCATE_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__C_PAYMENTBATCH](../target/silver/tables/adempiere__c_paymentbatch.md) | ADEMPIERE.C_PAYMENTBATCH | C_PAYMENTBATCH_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__C_PAYMENTPROCESSOR](../target/silver/tables/adempiere__c_paymentprocessor.md) | ADEMPIERE.C_PAYMENTPROCESSOR | C_PAYMENTPROCESSOR_ID | incremental | 22 | 3 | 1 |
| [ADEMPIERE__C_PAYMENTTERM](../target/silver/tables/adempiere__c_paymentterm.md) | ADEMPIERE.C_PAYMENTTERM | C_PAYMENTTERM_ID | incremental | 20 | 0 | 2 |
| [ADEMPIERE__C_PAYMENTTERM_TRL](../target/silver/tables/adempiere__c_paymentterm_trl.md) | ADEMPIERE.C_PAYMENTTERM_TRL | C_PAYMENTTERM_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_PAYMENTTRANSACTION](../target/silver/tables/adempiere__c_paymenttransaction.md) | ADEMPIERE.C_PAYMENTTRANSACTION | C_PAYMENTTRANSACTION_ID | incremental | 21 | 20 | 5 |
| [ADEMPIERE__C_PAYSCHEDULE](../target/silver/tables/adempiere__c_payschedule.md) | ADEMPIERE.C_PAYSCHEDULE | C_PAYSCHEDULE_ID | incremental | 15 | 1 | 1 |
| [ADEMPIERE__C_PAYSELECTION](../target/silver/tables/adempiere__c_payselection.md) | ADEMPIERE.C_PAYSELECTION | C_PAYSELECTION_ID | full | 14 | 1 | 0 |
| [ADEMPIERE__C_PAYSELECTIONCHECK](../target/silver/tables/adempiere__c_payselectioncheck.md) | ADEMPIERE.C_PAYSELECTIONCHECK | C_PAYSELECTIONCHECK_ID | incremental | 19 | 4 | 1 |
| [ADEMPIERE__C_PAYSELECTIONLINE](../target/silver/tables/adempiere__c_payselectionline.md) | ADEMPIERE.C_PAYSELECTIONLINE | C_PAYSELECTIONLINE_ID | incremental | 20 | 3 | 1 |
| [ADEMPIERE__C_PERIOD](../target/silver/tables/adempiere__c_period.md) | ADEMPIERE.C_PERIOD | C_PERIOD_ID | incremental | 13 | 3 | 1 |
| [ADEMPIERE__C_PERIODCONTROL](../target/silver/tables/adempiere__c_periodcontrol.md) | ADEMPIERE.C_PERIODCONTROL | C_PERIODCONTROL_ID | incremental | 11 | 1 | 3 |
| [ADEMPIERE__C_PHASE](../target/silver/tables/adempiere__c_phase.md) | ADEMPIERE.C_PHASE | C_PHASE_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__C_POS](../target/silver/tables/adempiere__c_pos.md) | ADEMPIERE.C_POS | C_POS_ID | incremental | 13 | 10 | 0 |
| [ADEMPIERE__C_POSKEY](../target/silver/tables/adempiere__c_poskey.md) | ADEMPIERE.C_POSKEY | C_POSKEY_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_POSKEYLAYOUT](../target/silver/tables/adempiere__c_poskeylayout.md) | ADEMPIERE.C_POSKEYLAYOUT | C_POSKEYLAYOUT_ID | incremental | 9 | 2 | 1 |
| [ADEMPIERE__C_POSPAYMENT](../target/silver/tables/adempiere__c_pospayment.md) | ADEMPIERE.C_POSPAYMENT | C_POSPAYMENT_ID | incremental | 13 | 3 | 3 |
| [ADEMPIERE__C_POSTENDERTYPE](../target/silver/tables/adempiere__c_postendertype.md) | ADEMPIERE.C_POSTENDERTYPE | C_POSTENDERTYPE_ID | incremental | 12 | 0 | 1 |
| [ADEMPIERE__C_PROJECT](../target/silver/tables/adempiere__c_project.md) | ADEMPIERE.C_PROJECT | C_PROJECT_ID | full | 25 | 16 | 3 |
| [ADEMPIERE__C_PROJECTISSUE](../target/silver/tables/adempiere__c_projectissue.md) | ADEMPIERE.C_PROJECTISSUE | C_PROJECTISSUE_ID | incremental | 19 | 7 | 2 |
| [ADEMPIERE__C_PROJECTISSUEMA](../target/silver/tables/adempiere__c_projectissuema.md) | ADEMPIERE.C_PROJECTISSUEMA | C_PROJECTISSUE_ID, M_ATTRIBUTESETINSTANCE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__C_PROJECTLINE](../target/silver/tables/adempiere__c_projectline.md) | ADEMPIERE.C_PROJECTLINE | C_PROJECTLINE_ID | incremental | 18 | 9 | 0 |
| [ADEMPIERE__C_PROJECTPHASE](../target/silver/tables/adempiere__c_projectphase.md) | ADEMPIERE.C_PROJECTPHASE | C_PROJECTPHASE_ID | full | 15 | 4 | 1 |
| [ADEMPIERE__C_PROJECTTASK](../target/silver/tables/adempiere__c_projecttask.md) | ADEMPIERE.C_PROJECTTASK | C_PROJECTTASK_ID | full | 13 | 3 | 1 |
| [ADEMPIERE__C_PROJECTTYPE](../target/silver/tables/adempiere__c_projecttype.md) | ADEMPIERE.C_PROJECTTYPE | C_PROJECTTYPE_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__C_PROJECT_ACCT](../target/silver/tables/adempiere__c_project_acct.md) | ADEMPIERE.C_PROJECT_ACCT | C_PROJECT_ID, C_ACCTSCHEMA_ID | full | 11 | 4 | 0 |
| [ADEMPIERE__C_RECURRING](../target/silver/tables/adempiere__c_recurring.md) | ADEMPIERE.C_RECURRING | C_RECURRING_ID | incremental | 13 | 6 | 2 |
| [ADEMPIERE__C_RECURRINGGROUP](../target/silver/tables/adempiere__c_recurringgroup.md) | ADEMPIERE.C_RECURRINGGROUP | C_RECURRINGGROUP_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__C_RECURRING_RUN](../target/silver/tables/adempiere__c_recurring_run.md) | ADEMPIERE.C_RECURRING_RUN | C_RECURRING_RUN_ID | incremental | 9 | 6 | 0 |
| [ADEMPIERE__C_REGION](../target/silver/tables/adempiere__c_region.md) | ADEMPIERE.C_REGION | C_REGION_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__C_REGION_TRL](../target/silver/tables/adempiere__c_region_trl.md) | ADEMPIERE.C_REGION_TRL | AD_LANGUAGE, C_REGION_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_REMUNERATION](../target/silver/tables/adempiere__c_remuneration.md) | ADEMPIERE.C_REMUNERATION | C_REMUNERATION_ID | incremental | 15 | 0 | 1 |
| [ADEMPIERE__C_REVENUERECOGNITION](../target/silver/tables/adempiere__c_revenuerecognition.md) | ADEMPIERE.C_REVENUERECOGNITION | C_REVENUERECOGNITION_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__C_REVENUERECOGNITION_PLAN](../target/silver/tables/adempiere__c_revenuerecognition_plan.md) | ADEMPIERE.C_REVENUERECOGNITION_PLAN | C_REVENUERECOGNITION_PLAN_ID | incremental | 16 | 6 | 0 |
| [ADEMPIERE__C_REVENUERECOGNITION_RUN](../target/silver/tables/adempiere__c_revenuerecognition_run.md) | ADEMPIERE.C_REVENUERECOGNITION_RUN | C_REVENUERECOGNITION_RUN_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__C_REVENUERECOG_SERVICE](../target/silver/tables/adempiere__c_revenuerecog_service.md) | ADEMPIERE.C_REVENUERECOG_SERVICE | C_REVENUERECOG_SERVICE_ID | incremental | 9 | 5 | 0 |
| [ADEMPIERE__C_RFQ](../target/silver/tables/adempiere__c_rfq.md) | ADEMPIERE.C_RFQ | C_RFQ_ID | incremental | 21 | 7 | 1 |
| [ADEMPIERE__C_RFQLINE](../target/silver/tables/adempiere__c_rfqline.md) | ADEMPIERE.C_RFQLINE | C_RFQLINE_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__C_RFQLINEQTY](../target/silver/tables/adempiere__c_rfqlineqty.md) | ADEMPIERE.C_RFQLINEQTY | C_RFQLINEQTY_ID | incremental | 15 | 2 | 0 |
| [ADEMPIERE__C_RFQRESPONSE](../target/silver/tables/adempiere__c_rfqresponse.md) | ADEMPIERE.C_RFQRESPONSE | C_RFQRESPONSE_ID | incremental | 18 | 6 | 0 |
| [ADEMPIERE__C_RFQRESPONSELINE](../target/silver/tables/adempiere__c_rfqresponseline.md) | ADEMPIERE.C_RFQRESPONSELINE | C_RFQRESPONSELINE_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__C_RFQRESPONSELINEQTY](../target/silver/tables/adempiere__c_rfqresponselineqty.md) | ADEMPIERE.C_RFQRESPONSELINEQTY | C_RFQRESPONSELINEQTY_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_RFQ_TOPIC](../target/silver/tables/adempiere__c_rfq_topic.md) | ADEMPIERE.C_RFQ_TOPIC | C_RFQ_TOPIC_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__C_RFQ_TOPICSUBSCRIBER](../target/silver/tables/adempiere__c_rfq_topicsubscriber.md) | ADEMPIERE.C_RFQ_TOPICSUBSCRIBER | C_RFQ_TOPICSUBSCRIBER_ID | incremental | 11 | 4 | 0 |
| [ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY](../target/silver/tables/adempiere__c_rfq_topicsubscriberonly.md) | ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY | C_RFQ_TOPICSUBSCRIBERONLY_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__C_SALESREGION](../target/silver/tables/adempiere__c_salesregion.md) | ADEMPIERE.C_SALESREGION | C_SALESREGION_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__C_SALESREGION_TRL](../target/silver/tables/adempiere__c_salesregion_trl.md) | ADEMPIERE.C_SALESREGION_TRL | AD_LANGUAGE, C_SALESREGION_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_SALESSTAGE](../target/silver/tables/adempiere__c_salesstage.md) | ADEMPIERE.C_SALESSTAGE | C_SALESSTAGE_ID | incremental | 12 | 0 | 0 |
| [ADEMPIERE__C_SALESSTAGE_TRL](../target/silver/tables/adempiere__c_salesstage_trl.md) | ADEMPIERE.C_SALESSTAGE_TRL | AD_LANGUAGE, C_SALESSTAGE_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__C_SERVICELEVEL](../target/silver/tables/adempiere__c_servicelevel.md) | ADEMPIERE.C_SERVICELEVEL | C_SERVICELEVEL_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__C_SERVICELEVELLINE](../target/silver/tables/adempiere__c_servicelevelline.md) | ADEMPIERE.C_SERVICELEVELLINE | C_SERVICELEVELLINE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__C_SUBACCT](../target/silver/tables/adempiere__c_subacct.md) | ADEMPIERE.C_SUBACCT | C_SUBACCT_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__C_SUBSCRIPTION](../target/silver/tables/adempiere__c_subscription.md) | ADEMPIERE.C_SUBSCRIPTION | C_SUBSCRIPTION_ID | incremental | 16 | 3 | 0 |
| [ADEMPIERE__C_SUBSCRIPTIONTYPE](../target/silver/tables/adempiere__c_subscriptiontype.md) | ADEMPIERE.C_SUBSCRIPTIONTYPE | C_SUBSCRIPTIONTYPE_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__C_SUBSCRIPTION_DELIVERY](../target/silver/tables/adempiere__c_subscription_delivery.md) | ADEMPIERE.C_SUBSCRIPTION_DELIVERY | C_SUBSCRIPTION_DELIVERY_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__C_TASK](../target/silver/tables/adempiere__c_task.md) | ADEMPIERE.C_TASK | C_TASK_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__C_TAX](../target/silver/tables/adempiere__c_tax.md) | ADEMPIERE.C_TAX | C_TAX_ID | incremental | 19 | 10 | 2 |
| [ADEMPIERE__C_TAXBASE](../target/silver/tables/adempiere__c_taxbase.md) | ADEMPIERE.C_TAXBASE | C_TAXBASE_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__C_TAXCATEGORY](../target/silver/tables/adempiere__c_taxcategory.md) | ADEMPIERE.C_TAXCATEGORY | C_TAXCATEGORY_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__C_TAXCATEGORY_TRL](../target/silver/tables/adempiere__c_taxcategory_trl.md) | ADEMPIERE.C_TAXCATEGORY_TRL | C_TAXCATEGORY_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_TAXDECLARATION](../target/silver/tables/adempiere__c_taxdeclaration.md) | ADEMPIERE.C_TAXDECLARATION | C_TAXDECLARATION_ID | incremental | 13 | 0 | 0 |
| [ADEMPIERE__C_TAXDECLARATIONACCT](../target/silver/tables/adempiere__c_taxdeclarationacct.md) | ADEMPIERE.C_TAXDECLARATIONACCT | C_TAXDECLARATIONACCT_ID | incremental | 11 | 3 | 0 |
| [ADEMPIERE__C_TAXDECLARATIONLINE](../target/silver/tables/adempiere__c_taxdeclarationline.md) | ADEMPIERE.C_TAXDECLARATIONLINE | C_TAXDECLARATIONLINE_ID | incremental | 17 | 7 | 0 |
| [ADEMPIERE__C_TAXDEFINITION](../target/silver/tables/adempiere__c_taxdefinition.md) | ADEMPIERE.C_TAXDEFINITION | C_TAXDEFINITION_ID | incremental | 10 | 10 | 0 |
| [ADEMPIERE__C_TAXGROUP](../target/silver/tables/adempiere__c_taxgroup.md) | ADEMPIERE.C_TAXGROUP | C_TAXGROUP_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__C_TAXPOSTAL](../target/silver/tables/adempiere__c_taxpostal.md) | ADEMPIERE.C_TAXPOSTAL | C_TAXPOSTAL_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__C_TAXPROVIDER](../target/silver/tables/adempiere__c_taxprovider.md) | ADEMPIERE.C_TAXPROVIDER | C_TAXPROVIDER_ID | incremental | 11 | 5 | 0 |
| [ADEMPIERE__C_TAXPROVIDERCFG](../target/silver/tables/adempiere__c_taxprovidercfg.md) | ADEMPIERE.C_TAXPROVIDERCFG | C_TAXPROVIDERCFG_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__C_TAXTYPE](../target/silver/tables/adempiere__c_taxtype.md) | ADEMPIERE.C_TAXTYPE | C_TAXTYPE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__C_TAX_ACCT](../target/silver/tables/adempiere__c_tax_acct.md) | ADEMPIERE.C_TAX_ACCT | C_TAX_ID, C_ACCTSCHEMA_ID | full | 12 | 7 | 0 |
| [ADEMPIERE__C_TAX_TRL](../target/silver/tables/adempiere__c_tax_trl.md) | ADEMPIERE.C_TAX_TRL | C_TAX_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_UOM](../target/silver/tables/adempiere__c_uom.md) | ADEMPIERE.C_UOM | C_UOM_ID | incremental | 13 | 2 | 1 |
| [ADEMPIERE__C_UOM_CONVERSION](../target/silver/tables/adempiere__c_uom_conversion.md) | ADEMPIERE.C_UOM_CONVERSION | C_UOM_CONVERSION_ID | incremental | 12 | 5 | 0 |
| [ADEMPIERE__C_UOM_TRL](../target/silver/tables/adempiere__c_uom_trl.md) | ADEMPIERE.C_UOM_TRL | C_UOM_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__C_USERREMUNERATION](../target/silver/tables/adempiere__c_userremuneration.md) | ADEMPIERE.C_USERREMUNERATION | C_USERREMUNERATION_ID | incremental | 15 | 2 | 0 |
| [ADEMPIERE__C_VALIDCOMBINATION](../target/silver/tables/adempiere__c_validcombination.md) | ADEMPIERE.C_VALIDCOMBINATION | C_VALIDCOMBINATION_ID | full | 11 | 16 | 0 |
| [ADEMPIERE__C_WITHHOLDING](../target/silver/tables/adempiere__c_withholding.md) | ADEMPIERE.C_WITHHOLDING | C_WITHHOLDING_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__C_WITHHOLDING_ACCT](../target/silver/tables/adempiere__c_withholding_acct.md) | ADEMPIERE.C_WITHHOLDING_ACCT | C_WITHHOLDING_ID, C_ACCTSCHEMA_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__C_YEAR](../target/silver/tables/adempiere__c_year.md) | ADEMPIERE.C_YEAR | C_YEAR_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__DBREPLICASYNCVERIFIER](../target/silver/tables/adempiere__dbreplicasyncverifier.md) | ADEMPIERE.DBREPLICASYNCVERIFIER | every source row | full | 0 | 0 | 0 |
| [ADEMPIERE__DD_NETWORKDISTRIBUTION](../target/silver/tables/adempiere__dd_networkdistribution.md) | ADEMPIERE.DD_NETWORKDISTRIBUTION | DD_NETWORKDISTRIBUTION_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE](../target/silver/tables/adempiere__dd_networkdistributionline.md) | ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE | DD_NETWORKDISTRIBUTIONLINE_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__DD_ORDER](../target/silver/tables/adempiere__dd_order.md) | ADEMPIERE.DD_ORDER | DD_ORDER_ID | incremental | 29 | 17 | 6 |
| [ADEMPIERE__DD_ORDERLINE](../target/silver/tables/adempiere__dd_orderline.md) | ADEMPIERE.DD_ORDERLINE | DD_ORDERLINE_ID | full | 18 | 15 | 0 |
| [ADEMPIERE__EXP_FORMAT](../target/silver/tables/adempiere__exp_format.md) | ADEMPIERE.EXP_FORMAT | EXP_FORMAT_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__EXP_FORMATLINE](../target/silver/tables/adempiere__exp_formatline.md) | ADEMPIERE.EXP_FORMATLINE | EXP_FORMATLINE_ID | incremental | 11 | 3 | 1 |
| [ADEMPIERE__EXP_PROCESSOR](../target/silver/tables/adempiere__exp_processor.md) | ADEMPIERE.EXP_PROCESSOR | EXP_PROCESSOR_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__EXP_PROCESSORPARAMETER](../target/silver/tables/adempiere__exp_processorparameter.md) | ADEMPIERE.EXP_PROCESSORPARAMETER | EXP_PROCESSORPARAMETER_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__EXP_PROCESSOR_TYPE](../target/silver/tables/adempiere__exp_processor_type.md) | ADEMPIERE.EXP_PROCESSOR_TYPE | EXP_PROCESSOR_TYPE_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__FACT_ACCT](../target/silver/tables/adempiere__fact_acct.md) | ADEMPIERE.FACT_ACCT | FACT_ACCT_ID | full | 20 | 27 | 1 |
| [ADEMPIERE__FACT_ACCT_SUMMARY](../target/silver/tables/adempiere__fact_acct_summary.md) | ADEMPIERE.FACT_ACCT_SUMMARY | every source row | full | 15 | 19 | 0 |
| [ADEMPIERE__FACT_RECONCILIATION](../target/silver/tables/adempiere__fact_reconciliation.md) | ADEMPIERE.FACT_RECONCILIATION | FACT_RECONCILIATION_ID | full | 9 | 1 | 0 |
| [ADEMPIERE__GL_BUDGET](../target/silver/tables/adempiere__gl_budget.md) | ADEMPIERE.GL_BUDGET | GL_BUDGET_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__GL_BUDGETCONTROL](../target/silver/tables/adempiere__gl_budgetcontrol.md) | ADEMPIERE.GL_BUDGETCONTROL | GL_BUDGETCONTROL_ID | incremental | 14 | 2 | 2 |
| [ADEMPIERE__GL_CATEGORY](../target/silver/tables/adempiere__gl_category.md) | ADEMPIERE.GL_CATEGORY | GL_CATEGORY_ID | incremental | 12 | 0 | 1 |
| [ADEMPIERE__GL_CATEGORY_TRL](../target/silver/tables/adempiere__gl_category_trl.md) | ADEMPIERE.GL_CATEGORY_TRL | AD_LANGUAGE, GL_CATEGORY_ID | incremental | 10 | 6 | 0 |
| [ADEMPIERE__GL_DISTRIBUTION](../target/silver/tables/adempiere__gl_distribution.md) | ADEMPIERE.GL_DISTRIBUTION | GL_DISTRIBUTION_ID | incremental | 27 | 16 | 1 |
| [ADEMPIERE__GL_DISTRIBUTIONLINE](../target/silver/tables/adempiere__gl_distributionline.md) | ADEMPIERE.GL_DISTRIBUTIONLINE | GL_DISTRIBUTIONLINE_ID | incremental | 24 | 15 | 0 |
| [ADEMPIERE__GL_FUND](../target/silver/tables/adempiere__gl_fund.md) | ADEMPIERE.GL_FUND | GL_FUND_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__GL_FUNDRESTRICTION](../target/silver/tables/adempiere__gl_fundrestriction.md) | ADEMPIERE.GL_FUNDRESTRICTION | GL_FUNDRESTRICTION_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__GL_JOURNAL](../target/silver/tables/adempiere__gl_journal.md) | ADEMPIERE.GL_JOURNAL | GL_JOURNAL_ID | full | 26 | 9 | 3 |
| [ADEMPIERE__GL_JOURNALBATCH](../target/silver/tables/adempiere__gl_journalbatch.md) | ADEMPIERE.GL_JOURNALBATCH | GL_JOURNALBATCH_ID | full | 18 | 5 | 3 |
| [ADEMPIERE__GL_JOURNALGENERATOR](../target/silver/tables/adempiere__gl_journalgenerator.md) | ADEMPIERE.GL_JOURNALGENERATOR | GL_JOURNALGENERATOR_ID | incremental | 9 | 5 | 1 |
| [ADEMPIERE__GL_JOURNALGENERATORLINE](../target/silver/tables/adempiere__gl_journalgeneratorline.md) | ADEMPIERE.GL_JOURNALGENERATORLINE | GL_JOURNALGENERATORLINE_ID | incremental | 12 | 4 | 1 |
| [ADEMPIERE__GL_JOURNALGENERATORSOURCE](../target/silver/tables/adempiere__gl_journalgeneratorsource.md) | ADEMPIERE.GL_JOURNALGENERATORSOURCE | GL_JOURNALGENERATORSOURCE_ID | incremental | 11 | 3 | 0 |
| [ADEMPIERE__GL_JOURNALLINE](../target/silver/tables/adempiere__gl_journalline.md) | ADEMPIERE.GL_JOURNALLINE | GL_JOURNALLINE_ID | full | 20 | 23 | 0 |
| [ADEMPIERE__HR_ATTRIBUTE](../target/silver/tables/adempiere__hr_attribute.md) | ADEMPIERE.HR_ATTRIBUTE | HR_ATTRIBUTE_ID | incremental | 10 | 8 | 1 |
| [ADEMPIERE__HR_CONCEPT](../target/silver/tables/adempiere__hr_concept.md) | ADEMPIERE.HR_CONCEPT | HR_CONCEPT_ID | incremental | 11 | 5 | 3 |
| [ADEMPIERE__HR_CONCEPT_ACCT](../target/silver/tables/adempiere__hr_concept_acct.md) | ADEMPIERE.HR_CONCEPT_ACCT | HR_CONCEPT_ACCT_ID | incremental | 12 | 7 | 0 |
| [ADEMPIERE__HR_CONCEPT_CATEGORY](../target/silver/tables/adempiere__hr_concept_category.md) | ADEMPIERE.HR_CONCEPT_CATEGORY | HR_CONCEPT_CATEGORY_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__HR_CONTRACT](../target/silver/tables/adempiere__hr_contract.md) | ADEMPIERE.HR_CONTRACT | HR_CONTRACT_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__HR_DEPARTMENT](../target/silver/tables/adempiere__hr_department.md) | ADEMPIERE.HR_DEPARTMENT | HR_DEPARTMENT_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__HR_EMPLOYEE](../target/silver/tables/adempiere__hr_employee.md) | ADEMPIERE.HR_EMPLOYEE | HR_EMPLOYEE_ID | incremental | 12 | 5 | 0 |
| [ADEMPIERE__HR_JOB](../target/silver/tables/adempiere__hr_job.md) | ADEMPIERE.HR_JOB | HR_JOB_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__HR_LIST](../target/silver/tables/adempiere__hr_list.md) | ADEMPIERE.HR_LIST | HR_LIST_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__HR_LISTLINE](../target/silver/tables/adempiere__hr_listline.md) | ADEMPIERE.HR_LISTLINE | HR_LISTLINE_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__HR_LISTTYPE](../target/silver/tables/adempiere__hr_listtype.md) | ADEMPIERE.HR_LISTTYPE | HR_LISTTYPE_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__HR_LISTVERSION](../target/silver/tables/adempiere__hr_listversion.md) | ADEMPIERE.HR_LISTVERSION | HR_LISTVERSION_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__HR_MOVEMENT](../target/silver/tables/adempiere__hr_movement.md) | ADEMPIERE.HR_MOVEMENT | HR_MOVEMENT_ID | incremental | 11 | 18 | 2 |
| [ADEMPIERE__HR_PAYROLL](../target/silver/tables/adempiere__hr_payroll.md) | ADEMPIERE.HR_PAYROLL | HR_PAYROLL_ID | incremental | 11 | 3 | 1 |
| [ADEMPIERE__HR_PAYROLLCONCEPT](../target/silver/tables/adempiere__hr_payrollconcept.md) | ADEMPIERE.HR_PAYROLLCONCEPT | HR_PAYROLLCONCEPT_ID | incremental | 11 | 3 | 0 |
| [ADEMPIERE__HR_PERIOD](../target/silver/tables/adempiere__hr_period.md) | ADEMPIERE.HR_PERIOD | HR_PERIOD_ID | incremental | 15 | 4 | 0 |
| [ADEMPIERE__HR_PROCESS](../target/silver/tables/adempiere__hr_process.md) | ADEMPIERE.HR_PROCESS | HR_PROCESS_ID | incremental | 16 | 13 | 2 |
| [ADEMPIERE__HR_YEAR](../target/silver/tables/adempiere__hr_year.md) | ADEMPIERE.HR_YEAR | HR_YEAR_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__IMP_PROCESSOR](../target/silver/tables/adempiere__imp_processor.md) | ADEMPIERE.IMP_PROCESSOR | IMP_PROCESSOR_ID | incremental | 14 | 1 | 1 |
| [ADEMPIERE__IMP_PROCESSORPARAMETER](../target/silver/tables/adempiere__imp_processorparameter.md) | ADEMPIERE.IMP_PROCESSORPARAMETER | IMP_PROCESSORPARAMETER_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__IMP_PROCESSOR_TYPE](../target/silver/tables/adempiere__imp_processor_type.md) | ADEMPIERE.IMP_PROCESSOR_TYPE | IMP_PROCESSOR_TYPE_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__K_CATEGORY](../target/silver/tables/adempiere__k_category.md) | ADEMPIERE.K_CATEGORY | K_CATEGORY_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__K_CATEGORYVALUE](../target/silver/tables/adempiere__k_categoryvalue.md) | ADEMPIERE.K_CATEGORYVALUE | K_CATEGORYVALUE_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__K_COMMENT](../target/silver/tables/adempiere__k_comment.md) | ADEMPIERE.K_COMMENT | K_COMMENT_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__K_ENTRY](../target/silver/tables/adempiere__k_entry.md) | ADEMPIERE.K_ENTRY | K_ENTRY_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__K_ENTRYCATEGORY](../target/silver/tables/adempiere__k_entrycategory.md) | ADEMPIERE.K_ENTRYCATEGORY | K_CATEGORY_ID, K_ENTRY_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__K_ENTRYRELATED](../target/silver/tables/adempiere__k_entryrelated.md) | ADEMPIERE.K_ENTRYRELATED | K_ENTRY_ID, K_ENTRYRELATED_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__K_INDEX](../target/silver/tables/adempiere__k_index.md) | ADEMPIERE.K_INDEX | K_INDEX_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__K_INDEXSTOP](../target/silver/tables/adempiere__k_indexstop.md) | ADEMPIERE.K_INDEXSTOP | K_INDEXSTOP_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__K_SOURCE](../target/silver/tables/adempiere__k_source.md) | ADEMPIERE.K_SOURCE | K_SOURCE_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__K_SYNONYM](../target/silver/tables/adempiere__k_synonym.md) | ADEMPIERE.K_SYNONYM | K_SYNONYM_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__K_TOPIC](../target/silver/tables/adempiere__k_topic.md) | ADEMPIERE.K_TOPIC | K_TOPIC_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__K_TYPE](../target/silver/tables/adempiere__k_type.md) | ADEMPIERE.K_TYPE | K_TYPE_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__MFA_METHOD](../target/silver/tables/adempiere__mfa_method.md) | ADEMPIERE.MFA_METHOD | MFA_METHOD_ID | incremental | 10 | 2 | 3 |
| [ADEMPIERE__MFA_REGISTEREDDEVICE](../target/silver/tables/adempiere__mfa_registereddevice.md) | ADEMPIERE.MFA_REGISTEREDDEVICE | MFA_REGISTEREDDEVICE_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__MFA_REGISTRATION](../target/silver/tables/adempiere__mfa_registration.md) | ADEMPIERE.MFA_REGISTRATION | MFA_REGISTRATION_ID | full | 12 | 2 | 0 |
| [ADEMPIERE__MFA_RULE](../target/silver/tables/adempiere__mfa_rule.md) | ADEMPIERE.MFA_RULE | MFA_RULE_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__M_ATTRIBUTE](../target/silver/tables/adempiere__m_attribute.md) | ADEMPIERE.M_ATTRIBUTE | M_ATTRIBUTE_ID | incremental | 12 | 4 | 1 |
| [ADEMPIERE__M_ATTRIBUTEINSTANCE](../target/silver/tables/adempiere__m_attributeinstance.md) | ADEMPIERE.M_ATTRIBUTEINSTANCE | M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__M_ATTRIBUTEINSTANCELINE](../target/silver/tables/adempiere__m_attributeinstanceline.md) | ADEMPIERE.M_ATTRIBUTEINSTANCELINE | M_ATTRIBUTEINSTANCELINE_ID | incremental | 12 | 6 | 0 |
| [ADEMPIERE__M_ATTRIBUTESEARCH](../target/silver/tables/adempiere__m_attributesearch.md) | ADEMPIERE.M_ATTRIBUTESEARCH | M_ATTRIBUTESEARCH_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__M_ATTRIBUTESET](../target/silver/tables/adempiere__m_attributeset.md) | ADEMPIERE.M_ATTRIBUTESET | M_ATTRIBUTESET_ID | full | 17 | 2 | 2 |
| [ADEMPIERE__M_ATTRIBUTESETEXCLUDE](../target/silver/tables/adempiere__m_attributesetexclude.md) | ADEMPIERE.M_ATTRIBUTESETEXCLUDE | M_ATTRIBUTESETEXCLUDE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_ATTRIBUTESETINSTANCE](../target/silver/tables/adempiere__m_attributesetinstance.md) | ADEMPIERE.M_ATTRIBUTESETINSTANCE | M_ATTRIBUTESETINSTANCE_ID | full | 8 | 2 | 0 |
| [ADEMPIERE__M_ATTRIBUTEUSE](../target/silver/tables/adempiere__m_attributeuse.md) | ADEMPIERE.M_ATTRIBUTEUSE | M_ATTRIBUTE_ID, M_ATTRIBUTESET_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_ATTRIBUTEVALUE](../target/silver/tables/adempiere__m_attributevalue.md) | ADEMPIERE.M_ATTRIBUTEVALUE | M_ATTRIBUTEVALUE_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__M_BOM](../target/silver/tables/adempiere__m_bom.md) | ADEMPIERE.M_BOM | M_BOM_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__M_BOMALTERNATIVE](../target/silver/tables/adempiere__m_bomalternative.md) | ADEMPIERE.M_BOMALTERNATIVE | M_BOMALTERNATIVE_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__M_BOMPRODUCT](../target/silver/tables/adempiere__m_bomproduct.md) | ADEMPIERE.M_BOMPRODUCT | M_BOMPRODUCT_ID | incremental | 14 | 6 | 0 |
| [ADEMPIERE__M_BP_PRICE](../target/silver/tables/adempiere__m_bp_price.md) | ADEMPIERE.M_BP_PRICE | M_BP_PRICE_ID | incremental | 15 | 3 | 1 |
| [ADEMPIERE__M_CHANGENOTICE](../target/silver/tables/adempiere__m_changenotice.md) | ADEMPIERE.M_CHANGENOTICE | M_CHANGENOTICE_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__M_CHANGEREQUEST](../target/silver/tables/adempiere__m_changerequest.md) | ADEMPIERE.M_CHANGEREQUEST | M_CHANGEREQUEST_ID | incremental | 12 | 3 | 0 |
| [ADEMPIERE__M_COMMODITYSHIPMENT](../target/silver/tables/adempiere__m_commodityshipment.md) | ADEMPIERE.M_COMMODITYSHIPMENT | M_COMMODITYSHIPMENT_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_COST](../target/silver/tables/adempiere__m_cost.md) | ADEMPIERE.M_COST | AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID | incremental | 14 | 7 | 0 |
| [ADEMPIERE__M_COSTDETAIL](../target/silver/tables/adempiere__m_costdetail.md) | ADEMPIERE.M_COSTDETAIL | M_COSTDETAIL_ID | incremental | 15 | 15 | 0 |
| [ADEMPIERE__M_COSTELEMENT](../target/silver/tables/adempiere__m_costelement.md) | ADEMPIERE.M_COSTELEMENT | M_COSTELEMENT_ID | full | 11 | 0 | 2 |
| [ADEMPIERE__M_COSTHISTORY](../target/silver/tables/adempiere__m_costhistory.md) | ADEMPIERE.M_COSTHISTORY | M_COSTHISTORY_ID | incremental | 17 | 5 | 0 |
| [ADEMPIERE__M_COSTQUEUE](../target/silver/tables/adempiere__m_costqueue.md) | ADEMPIERE.M_COSTQUEUE | M_COSTQUEUE_ID | incremental | 15 | 5 | 0 |
| [ADEMPIERE__M_COSTTYPE](../target/silver/tables/adempiere__m_costtype.md) | ADEMPIERE.M_COSTTYPE | M_COSTTYPE_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__M_DEMAND](../target/silver/tables/adempiere__m_demand.md) | ADEMPIERE.M_DEMAND | M_DEMAND_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__M_DEMANDDETAIL](../target/silver/tables/adempiere__m_demanddetail.md) | ADEMPIERE.M_DEMANDDETAIL | M_DEMANDDETAIL_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__M_DEMANDLINE](../target/silver/tables/adempiere__m_demandline.md) | ADEMPIERE.M_DEMANDLINE | M_DEMANDLINE_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__M_DISCOUNTSCHEMA](../target/silver/tables/adempiere__m_discountschema.md) | ADEMPIERE.M_DISCOUNTSCHEMA | M_DISCOUNTSCHEMA_ID | incremental | 13 | 0 | 2 |
| [ADEMPIERE__M_DISCOUNTSCHEMABREAK](../target/silver/tables/adempiere__m_discountschemabreak.md) | ADEMPIERE.M_DISCOUNTSCHEMABREAK | M_DISCOUNTSCHEMABREAK_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__M_DISCOUNTSCHEMALINE](../target/silver/tables/adempiere__m_discountschemaline.md) | ADEMPIERE.M_DISCOUNTSCHEMALINE | M_DISCOUNTSCHEMALINE_ID | incremental | 31 | 5 | 6 |
| [ADEMPIERE__M_DISTRIBUTIONLIST](../target/silver/tables/adempiere__m_distributionlist.md) | ADEMPIERE.M_DISTRIBUTIONLIST | M_DISTRIBUTIONLIST_ID | full | 9 | 0 | 0 |
| [ADEMPIERE__M_DISTRIBUTIONLISTLINE](../target/silver/tables/adempiere__m_distributionlistline.md) | ADEMPIERE.M_DISTRIBUTIONLISTLINE | M_DISTRIBUTIONLISTLINE_ID | full | 12 | 3 | 0 |
| [ADEMPIERE__M_DISTRIBUTIONRUN](../target/silver/tables/adempiere__m_distributionrun.md) | ADEMPIERE.M_DISTRIBUTIONRUN | M_DISTRIBUTIONRUN_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_DISTRIBUTIONRUNLINE](../target/silver/tables/adempiere__m_distributionrunline.md) | ADEMPIERE.M_DISTRIBUTIONRUNLINE | M_DISTRIBUTIONRUNLINE_ID | full | 14 | 3 | 0 |
| [ADEMPIERE__M_EDI](../target/silver/tables/adempiere__m_edi.md) | ADEMPIERE.M_EDI | M_EDI_ID | incremental | 19 | 3 | 0 |
| [ADEMPIERE__M_EDI_INFO](../target/silver/tables/adempiere__m_edi_info.md) | ADEMPIERE.M_EDI_INFO | M_EDI_INFO_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__M_FORECAST](../target/silver/tables/adempiere__m_forecast.md) | ADEMPIERE.M_FORECAST | M_FORECAST_ID | incremental | 12 | 3 | 0 |
| [ADEMPIERE__M_FORECASTLINE](../target/silver/tables/adempiere__m_forecastline.md) | ADEMPIERE.M_FORECASTLINE | M_FORECASTLINE_ID | incremental | 15 | 5 | 0 |
| [ADEMPIERE__M_FREIGHT](../target/silver/tables/adempiere__m_freight.md) | ADEMPIERE.M_FREIGHT | M_FREIGHT_ID | incremental | 13 | 7 | 0 |
| [ADEMPIERE__M_FREIGHTCATEGORY](../target/silver/tables/adempiere__m_freightcategory.md) | ADEMPIERE.M_FREIGHTCATEGORY | M_FREIGHTCATEGORY_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__M_INOUT](../target/silver/tables/adempiere__m_inout.md) | ADEMPIERE.M_INOUT | M_INOUT_ID | incremental | 31 | 26 | 10 |
| [ADEMPIERE__M_INOUTCONFIRM](../target/silver/tables/adempiere__m_inoutconfirm.md) | ADEMPIERE.M_INOUTCONFIRM | M_INOUTCONFIRM_ID | incremental | 17 | 3 | 3 |
| [ADEMPIERE__M_INOUTLINE](../target/silver/tables/adempiere__m_inoutline.md) | ADEMPIERE.M_INOUTLINE | M_INOUTLINE_ID | full | 16 | 19 | 0 |
| [ADEMPIERE__M_INOUTLINECONFIRM](../target/silver/tables/adempiere__m_inoutlineconfirm.md) | ADEMPIERE.M_INOUTLINECONFIRM | M_INOUTLINECONFIRM_ID | incremental | 13 | 4 | 0 |
| [ADEMPIERE__M_INOUTLINEMA](../target/silver/tables/adempiere__m_inoutlinema.md) | ADEMPIERE.M_INOUTLINEMA | M_INOUTLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_INVENTORY](../target/silver/tables/adempiere__m_inventory.md) | ADEMPIERE.M_INVENTORY | M_INVENTORY_ID | incremental | 16 | 13 | 3 |
| [ADEMPIERE__M_INVENTORYLINE](../target/silver/tables/adempiere__m_inventoryline.md) | ADEMPIERE.M_INVENTORYLINE | M_INVENTORYLINE_ID | full | 15 | 6 | 1 |
| [ADEMPIERE__M_INVENTORYLINEMA](../target/silver/tables/adempiere__m_inventorylinema.md) | ADEMPIERE.M_INVENTORYLINEMA | M_INVENTORYLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_LOCATOR](../target/silver/tables/adempiere__m_locator.md) | ADEMPIERE.M_LOCATOR | M_LOCATOR_ID | full | 12 | 4 | 0 |
| [ADEMPIERE__M_LOCATORTYPE](../target/silver/tables/adempiere__m_locatortype.md) | ADEMPIERE.M_LOCATORTYPE | M_LOCATORTYPE_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__M_LOT](../target/silver/tables/adempiere__m_lot.md) | ADEMPIERE.M_LOT | M_LOT_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_LOTCTL](../target/silver/tables/adempiere__m_lotctl.md) | ADEMPIERE.M_LOTCTL | M_LOTCTL_ID | incremental | 12 | 0 | 0 |
| [ADEMPIERE__M_LOTCTLEXCLUDE](../target/silver/tables/adempiere__m_lotctlexclude.md) | ADEMPIERE.M_LOTCTLEXCLUDE | M_LOTCTLEXCLUDE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_MATCHINV](../target/silver/tables/adempiere__m_matchinv.md) | ADEMPIERE.M_MATCHINV | M_MATCHINV_ID | incremental | 14 | 6 | 0 |
| [ADEMPIERE__M_MATCHPO](../target/silver/tables/adempiere__m_matchpo.md) | ADEMPIERE.M_MATCHPO | M_MATCHPO_ID | incremental | 14 | 7 | 0 |
| [ADEMPIERE__M_MOVEMENT](../target/silver/tables/adempiere__m_movement.md) | ADEMPIERE.M_MOVEMENT | M_MOVEMENT_ID | full | 17 | 18 | 6 |
| [ADEMPIERE__M_MOVEMENTCONFIRM](../target/silver/tables/adempiere__m_movementconfirm.md) | ADEMPIERE.M_MOVEMENTCONFIRM | M_MOVEMENTCONFIRM_ID | incremental | 14 | 2 | 2 |
| [ADEMPIERE__M_MOVEMENTLINE](../target/silver/tables/adempiere__m_movementline.md) | ADEMPIERE.M_MOVEMENTLINE | M_MOVEMENTLINE_ID | full | 14 | 8 | 0 |
| [ADEMPIERE__M_MOVEMENTLINECONFIRM](../target/silver/tables/adempiere__m_movementlineconfirm.md) | ADEMPIERE.M_MOVEMENTLINECONFIRM | M_MOVEMENTLINECONFIRM_ID | incremental | 15 | 3 | 0 |
| [ADEMPIERE__M_MOVEMENTLINEMA](../target/silver/tables/adempiere__m_movementlinema.md) | ADEMPIERE.M_MOVEMENTLINEMA | M_MOVEMENTLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_OPERATIONRESOURCE](../target/silver/tables/adempiere__m_operationresource.md) | ADEMPIERE.M_OPERATIONRESOURCE | M_OPERATIONRESOURCE_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__M_PACKAGE](../target/silver/tables/adempiere__m_package.md) | ADEMPIERE.M_PACKAGE | M_PACKAGE_ID | incremental | 28 | 11 | 5 |
| [ADEMPIERE__M_PACKAGELINE](../target/silver/tables/adempiere__m_packageline.md) | ADEMPIERE.M_PACKAGELINE | M_PACKAGELINE_ID | incremental | 11 | 4 | 0 |
| [ADEMPIERE__M_PACKAGEMPS](../target/silver/tables/adempiere__m_packagemps.md) | ADEMPIERE.M_PACKAGEMPS | M_PACKAGEMPS_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__M_PARTTYPE](../target/silver/tables/adempiere__m_parttype.md) | ADEMPIERE.M_PARTTYPE | M_PARTTYPE_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__M_PERPETUALINV](../target/silver/tables/adempiere__m_perpetualinv.md) | ADEMPIERE.M_PERPETUALINV | M_PERPETUALINV_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__M_PRICELIST](../target/silver/tables/adempiere__m_pricelist.md) | ADEMPIERE.M_PRICELIST | M_PRICELIST_ID | incremental | 15 | 2 | 0 |
| [ADEMPIERE__M_PRICELIST_TRL](../target/silver/tables/adempiere__m_pricelist_trl.md) | ADEMPIERE.M_PRICELIST_TRL | AD_LANGUAGE, M_PRICELIST_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__M_PRICELIST_VERSION](../target/silver/tables/adempiere__m_pricelist_version.md) | ADEMPIERE.M_PRICELIST_VERSION | M_PRICELIST_VERSION_ID | incremental | 12 | 3 | 0 |
| [ADEMPIERE__M_PRICELIST_VERSION_TRL](../target/silver/tables/adempiere__m_pricelist_version_trl.md) | ADEMPIERE.M_PRICELIST_VERSION_TRL | AD_LANGUAGE, M_PRICELIST_VERSION_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__M_PRODUCT](../target/silver/tables/adempiere__m_product.md) | ADEMPIERE.M_PRODUCT | M_PRODUCT_ID | full | 32 | 16 | 1 |
| [ADEMPIERE__M_PRODUCTDOWNLOAD](../target/silver/tables/adempiere__m_productdownload.md) | ADEMPIERE.M_PRODUCTDOWNLOAD | M_PRODUCTDOWNLOAD_ID | incremental | 11 | 1 | 0 |
| [ADEMPIERE__M_PRODUCTION](../target/silver/tables/adempiere__m_production.md) | ADEMPIERE.M_PRODUCTION | M_PRODUCTION_ID | incremental | 20 | 17 | 2 |
| [ADEMPIERE__M_PRODUCTIONLINE](../target/silver/tables/adempiere__m_productionline.md) | ADEMPIERE.M_PRODUCTIONLINE | M_PRODUCTIONLINE_ID | incremental | 14 | 5 | 0 |
| [ADEMPIERE__M_PRODUCTIONLINEMA](../target/silver/tables/adempiere__m_productionlinema.md) | ADEMPIERE.M_PRODUCTIONLINEMA | M_PRODUCTIONLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_PRODUCTIONPLAN](../target/silver/tables/adempiere__m_productionplan.md) | ADEMPIERE.M_PRODUCTIONPLAN | M_PRODUCTIONPLAN_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__M_PRODUCTOPERATION](../target/silver/tables/adempiere__m_productoperation.md) | ADEMPIERE.M_PRODUCTOPERATION | M_PRODUCTOPERATION_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__M_PRODUCTPRICE](../target/silver/tables/adempiere__m_productprice.md) | ADEMPIERE.M_PRODUCTPRICE | M_PRODUCTPRICE_ID | incremental | 13 | 2 | 0 |
| [ADEMPIERE__M_PRODUCTPRICEVENDORBREAK](../target/silver/tables/adempiere__m_productpricevendorbreak.md) | ADEMPIERE.M_PRODUCTPRICEVENDORBREAK | M_PRODUCTPRICEVENDORBREAK_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__M_PRODUCT_ACCT](../target/silver/tables/adempiere__m_product_acct.md) | ADEMPIERE.M_PRODUCT_ACCT | M_PRODUCT_ID, C_ACCTSCHEMA_ID | full | 17 | 26 | 0 |
| [ADEMPIERE__M_PRODUCT_BOM_OLD](../target/silver/tables/adempiere__m_product_bom_old.md) | ADEMPIERE.M_PRODUCT_BOM_OLD | M_PRODUCT_BOM_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__M_PRODUCT_CATEGORY](../target/silver/tables/adempiere__m_product_category.md) | ADEMPIERE.M_PRODUCT_CATEGORY | M_PRODUCT_CATEGORY_ID | incremental | 14 | 3 | 1 |
| [ADEMPIERE__M_PRODUCT_CATEGORY_ACCT](../target/silver/tables/adempiere__m_product_category_acct.md) | ADEMPIERE.M_PRODUCT_CATEGORY_ACCT | M_PRODUCT_CATEGORY_ID, C_ACCTSCHEMA_ID | full | 17 | 26 | 2 |
| [ADEMPIERE__M_PRODUCT_CATEGORY_TRL](../target/silver/tables/adempiere__m_product_category_trl.md) | ADEMPIERE.M_PRODUCT_CATEGORY_TRL | AD_LANGUAGE, M_PRODUCT_CATEGORY_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__M_PRODUCT_PO](../target/silver/tables/adempiere__m_product_po.md) | ADEMPIERE.M_PRODUCT_PO | M_PRODUCT_ID, C_BPARTNER_ID | full | 11 | 6 | 0 |
| [ADEMPIERE__M_PRODUCT_QUALITYTEST](../target/silver/tables/adempiere__m_product_qualitytest.md) | ADEMPIERE.M_PRODUCT_QUALITYTEST | M_PRODUCT_QUALITYTEST_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_PRODUCT_TRL](../target/silver/tables/adempiere__m_product_trl.md) | ADEMPIERE.M_PRODUCT_TRL | M_PRODUCT_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_PROMOTION](../target/silver/tables/adempiere__m_promotion.md) | ADEMPIERE.M_PROMOTION | M_PROMOTION_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__M_PROMOTIONDISTRIBUTION](../target/silver/tables/adempiere__m_promotiondistribution.md) | ADEMPIERE.M_PROMOTIONDISTRIBUTION | M_PROMOTIONDISTRIBUTION_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__M_PROMOTIONGROUP](../target/silver/tables/adempiere__m_promotiongroup.md) | ADEMPIERE.M_PROMOTIONGROUP | M_PROMOTIONGROUP_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__M_PROMOTIONGROUPLINE](../target/silver/tables/adempiere__m_promotiongroupline.md) | ADEMPIERE.M_PROMOTIONGROUPLINE | M_PROMOTIONGROUPLINE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_PROMOTIONLINE](../target/silver/tables/adempiere__m_promotionline.md) | ADEMPIERE.M_PROMOTIONLINE | M_PROMOTIONLINE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__M_PROMOTIONPRECONDITION](../target/silver/tables/adempiere__m_promotionprecondition.md) | ADEMPIERE.M_PROMOTIONPRECONDITION | M_PROMOTIONPRECONDITION_ID | incremental | 11 | 6 | 0 |
| [ADEMPIERE__M_PROMOTIONREWARD](../target/silver/tables/adempiere__m_promotionreward.md) | ADEMPIERE.M_PROMOTIONREWARD | M_PROMOTIONREWARD_ID | incremental | 13 | 4 | 0 |
| [ADEMPIERE__M_QUALITYTEST](../target/silver/tables/adempiere__m_qualitytest.md) | ADEMPIERE.M_QUALITYTEST | M_QUALITYTEST_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__M_QUALITYTESTRESULT](../target/silver/tables/adempiere__m_qualitytestresult.md) | ADEMPIERE.M_QUALITYTESTRESULT | M_QUALITYTESTRESULT_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__M_RELATEDPRODUCT](../target/silver/tables/adempiere__m_relatedproduct.md) | ADEMPIERE.M_RELATEDPRODUCT | M_PRODUCT_ID, RELATEDPRODUCT_ID, RELATEDPRODUCTTYPE | incremental | 11 | 2 | 1 |
| [ADEMPIERE__M_REPLENISH](../target/silver/tables/adempiere__m_replenish.md) | ADEMPIERE.M_REPLENISH | M_PRODUCT_ID, M_WAREHOUSE_ID | full | 12 | 4 | 1 |
| [ADEMPIERE__M_REQUISITION](../target/silver/tables/adempiere__m_requisition.md) | ADEMPIERE.M_REQUISITION | M_REQUISITION_ID | full | 22 | 4 | 3 |
| [ADEMPIERE__M_REQUISITIONLINE](../target/silver/tables/adempiere__m_requisitionline.md) | ADEMPIERE.M_REQUISITIONLINE | M_REQUISITIONLINE_ID | incremental | 13 | 7 | 0 |
| [ADEMPIERE__M_RMA](../target/silver/tables/adempiere__m_rma.md) | ADEMPIERE.M_RMA | M_RMA_ID | full | 18 | 8 | 2 |
| [ADEMPIERE__M_RMALINE](../target/silver/tables/adempiere__m_rmaline.md) | ADEMPIERE.M_RMALINE | M_RMALINE_ID | full | 13 | 6 | 0 |
| [ADEMPIERE__M_RMATAX](../target/silver/tables/adempiere__m_rmatax.md) | ADEMPIERE.M_RMATAX | C_TAX_ID, M_RMA_ID | incremental | 13 | 3 | 0 |
| [ADEMPIERE__M_RMATYPE](../target/silver/tables/adempiere__m_rmatype.md) | ADEMPIERE.M_RMATYPE | M_RMATYPE_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__M_SERNOCTL](../target/silver/tables/adempiere__m_sernoctl.md) | ADEMPIERE.M_SERNOCTL | M_SERNOCTL_ID | incremental | 12 | 0 | 0 |
| [ADEMPIERE__M_SERNOCTLEXCLUDE](../target/silver/tables/adempiere__m_sernoctlexclude.md) | ADEMPIERE.M_SERNOCTLEXCLUDE | M_SERNOCTLEXCLUDE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__M_SHIPPER](../target/silver/tables/adempiere__m_shipper.md) | ADEMPIERE.M_SHIPPER | M_SHIPPER_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__M_SHIPPERCFG](../target/silver/tables/adempiere__m_shippercfg.md) | ADEMPIERE.M_SHIPPERCFG | M_SHIPPERCFG_ID | incremental | 13 | 1 | 0 |
| [ADEMPIERE__M_SHIPPERLABELS](../target/silver/tables/adempiere__m_shipperlabels.md) | ADEMPIERE.M_SHIPPERLABELS | M_SHIPPERLABELS_ID | incremental | 12 | 2 | 1 |
| [ADEMPIERE__M_SHIPPERLABELSCFG](../target/silver/tables/adempiere__m_shipperlabelscfg.md) | ADEMPIERE.M_SHIPPERLABELSCFG | M_SHIPPERLABELSCFG_ID | incremental | 12 | 1 | 1 |
| [ADEMPIERE__M_SHIPPERPACKAGING](../target/silver/tables/adempiere__m_shipperpackaging.md) | ADEMPIERE.M_SHIPPERPACKAGING | M_SHIPPERPACKAGING_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__M_SHIPPERPACKAGINGCFG](../target/silver/tables/adempiere__m_shipperpackagingcfg.md) | ADEMPIERE.M_SHIPPERPACKAGINGCFG | M_SHIPPERPACKAGINGCFG_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__M_SHIPPERPICKUPTYPES](../target/silver/tables/adempiere__m_shipperpickuptypes.md) | ADEMPIERE.M_SHIPPERPICKUPTYPES | M_SHIPPERPICKUPTYPES_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__M_SHIPPERPICKUPTYPESCFG](../target/silver/tables/adempiere__m_shipperpickuptypescfg.md) | ADEMPIERE.M_SHIPPERPICKUPTYPESCFG | M_SHIPPERPICKUPTYPESCFG_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__M_SHIPPINGPROCESSOR](../target/silver/tables/adempiere__m_shippingprocessor.md) | ADEMPIERE.M_SHIPPINGPROCESSOR | M_SHIPPINGPROCESSOR_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__M_SHIPPINGPROCESSORCFG](../target/silver/tables/adempiere__m_shippingprocessorcfg.md) | ADEMPIERE.M_SHIPPINGPROCESSORCFG | M_SHIPPINGPROCESSORCFG_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__M_SHIPPINGTRANSACTION](../target/silver/tables/adempiere__m_shippingtransaction.md) | ADEMPIERE.M_SHIPPINGTRANSACTION | M_SHIPPINGTRANSACTION_ID | incremental | 29 | 23 | 9 |
| [ADEMPIERE__M_SHIPPINGTRANSACTIONLINE](../target/silver/tables/adempiere__m_shippingtransactionline.md) | ADEMPIERE.M_SHIPPINGTRANSACTIONLINE | M_SHIPPINGTRANSACTIONLINE_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__M_STORAGEONHAND](../target/silver/tables/adempiere__m_storageonhand.md) | ADEMPIERE.M_STORAGEONHAND | M_PRODUCT_ID, M_LOCATOR_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY | full | 12 | 3 | 0 |
| [ADEMPIERE__M_STORAGERESERVATION](../target/silver/tables/adempiere__m_storagereservation.md) | ADEMPIERE.M_STORAGERESERVATION | M_PRODUCT_ID, M_WAREHOUSE_ID, ISSOTRX, M_ATTRIBUTESETINSTANCE_ID | full | 12 | 3 | 0 |
| [ADEMPIERE__M_SUBSTITUTE](../target/silver/tables/adempiere__m_substitute.md) | ADEMPIERE.M_SUBSTITUTE | M_PRODUCT_ID, SUBSTITUTE_ID | incremental | 9 | 4 | 0 |
| [ADEMPIERE__M_TRANSACTION](../target/silver/tables/adempiere__m_transaction.md) | ADEMPIERE.M_TRANSACTION | M_TRANSACTION_ID | incremental | 14 | 9 | 1 |
| [ADEMPIERE__M_TRANSACTIONALLOCATION](../target/silver/tables/adempiere__m_transactionallocation.md) | ADEMPIERE.M_TRANSACTIONALLOCATION | M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE | incremental | 14 | 10 | 1 |
| [ADEMPIERE__M_WAREHOUSE](../target/silver/tables/adempiere__m_warehouse.md) | ADEMPIERE.M_WAREHOUSE | M_WAREHOUSE_ID | full | 13 | 5 | 0 |
| [ADEMPIERE__M_WAREHOUSE_ACCT](../target/silver/tables/adempiere__m_warehouse_acct.md) | ADEMPIERE.M_WAREHOUSE_ACCT | M_WAREHOUSE_ID, C_ACCTSCHEMA_ID | full | 10 | 6 | 0 |
| [ADEMPIERE__PA_ACHIEVEMENT](../target/silver/tables/adempiere__pa_achievement.md) | ADEMPIERE.PA_ACHIEVEMENT | PA_ACHIEVEMENT_ID | incremental | 13 | 1 | 0 |
| [ADEMPIERE__PA_BENCHMARK](../target/silver/tables/adempiere__pa_benchmark.md) | ADEMPIERE.PA_BENCHMARK | PA_BENCHMARK_ID | incremental | 10 | 0 | 1 |
| [ADEMPIERE__PA_BENCHMARKDATA](../target/silver/tables/adempiere__pa_benchmarkdata.md) | ADEMPIERE.PA_BENCHMARKDATA | PA_BENCHMARKDATA_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__PA_COLORSCHEMA](../target/silver/tables/adempiere__pa_colorschema.md) | ADEMPIERE.PA_COLORSCHEMA | PA_COLORSCHEMA_ID | incremental | 14 | 5 | 0 |
| [ADEMPIERE__PA_DASHBOARDCONTENT](../target/silver/tables/adempiere__pa_dashboardcontent.md) | ADEMPIERE.PA_DASHBOARDCONTENT | PA_DASHBOARDCONTENT_ID | incremental | 15 | 8 | 1 |
| [ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS](../target/silver/tables/adempiere__pa_dashboardcontent_access.md) | ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS | PA_DASHBOARDCONTENT_ACCESS_ID | incremental | 3 | 7 | 0 |
| [ADEMPIERE__PA_DASHBOARDCONTENT_TRL](../target/silver/tables/adempiere__pa_dashboardcontent_trl.md) | ADEMPIERE.PA_DASHBOARDCONTENT_TRL | AD_LANGUAGE, PA_DASHBOARDCONTENT_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PA_DASHBOARDPREFERENCE](../target/silver/tables/adempiere__pa_dashboardpreference.md) | ADEMPIERE.PA_DASHBOARDPREFERENCE | PA_DASHBOARDPREFERENCE_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__PA_DOCUMENTSTATUS](../target/silver/tables/adempiere__pa_documentstatus.md) | ADEMPIERE.PA_DOCUMENTSTATUS | PA_DOCUMENTSTATUS_ID | incremental | 12 | 11 | 0 |
| [ADEMPIERE__PA_DOCUMENTSTATUSACCESS](../target/silver/tables/adempiere__pa_documentstatusaccess.md) | ADEMPIERE.PA_DOCUMENTSTATUSACCESS | PA_DOCUMENTSTATUSACCESS_ID | incremental | 8 | 3 | 0 |
| [ADEMPIERE__PA_DOCUMENTSTATUS_TRL](../target/silver/tables/adempiere__pa_documentstatus_trl.md) | ADEMPIERE.PA_DOCUMENTSTATUS_TRL | PA_DOCUMENTSTATUS_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PA_GOAL](../target/silver/tables/adempiere__pa_goal.md) | ADEMPIERE.PA_GOAL | PA_GOAL_ID | incremental | 15 | 5 | 3 |
| [ADEMPIERE__PA_GOALRESTRICTION](../target/silver/tables/adempiere__pa_goalrestriction.md) | ADEMPIERE.PA_GOALRESTRICTION | PA_GOALRESTRICTION_ID | incremental | 11 | 7 | 1 |
| [ADEMPIERE__PA_HIERARCHY](../target/silver/tables/adempiere__pa_hierarchy.md) | ADEMPIERE.PA_HIERARCHY | PA_HIERARCHY_ID | incremental | 17 | 8 | 0 |
| [ADEMPIERE__PA_MEASURE](../target/silver/tables/adempiere__pa_measure.md) | ADEMPIERE.PA_MEASURE | PA_MEASURE_ID | incremental | 11 | 6 | 2 |
| [ADEMPIERE__PA_MEASURECALC](../target/silver/tables/adempiere__pa_measurecalc.md) | ADEMPIERE.PA_MEASURECALC | PA_MEASURECALC_ID | incremental | 16 | 2 | 0 |
| [ADEMPIERE__PA_RATIO](../target/silver/tables/adempiere__pa_ratio.md) | ADEMPIERE.PA_RATIO | PA_RATIO_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__PA_RATIOELEMENT](../target/silver/tables/adempiere__pa_ratioelement.md) | ADEMPIERE.PA_RATIOELEMENT | PA_RATIOELEMENT_ID | incremental | 13 | 4 | 3 |
| [ADEMPIERE__PA_REPORT](../target/silver/tables/adempiere__pa_report.md) | ADEMPIERE.PA_REPORT | PA_REPORT_ID | incremental | 16 | 8 | 1 |
| [ADEMPIERE__PA_REPORTCOLUMN](../target/silver/tables/adempiere__pa_reportcolumn.md) | ADEMPIERE.PA_REPORTCOLUMN | PA_REPORTCOLUMN_ID | incremental | 26 | 15 | 8 |
| [ADEMPIERE__PA_REPORTCOLUMNSET](../target/silver/tables/adempiere__pa_reportcolumnset.md) | ADEMPIERE.PA_REPORTCOLUMNSET | PA_REPORTCOLUMNSET_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__PA_REPORTCOLUMN_TRL](../target/silver/tables/adempiere__pa_reportcolumn_trl.md) | ADEMPIERE.PA_REPORTCOLUMN_TRL | PA_REPORTCOLUMN_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PA_REPORTCUBE](../target/silver/tables/adempiere__pa_reportcube.md) | ADEMPIERE.PA_REPORTCUBE | PA_REPORTCUBE_ID | full | 10 | 1 | 0 |
| [ADEMPIERE__PA_REPORTLINE](../target/silver/tables/adempiere__pa_reportline.md) | ADEMPIERE.PA_REPORTLINE | PA_REPORTLINE_ID | incremental | 15 | 5 | 7 |
| [ADEMPIERE__PA_REPORTLINESET](../target/silver/tables/adempiere__pa_reportlineset.md) | ADEMPIERE.PA_REPORTLINESET | PA_REPORTLINESET_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__PA_REPORTLINE_TRL](../target/silver/tables/adempiere__pa_reportline_trl.md) | ADEMPIERE.PA_REPORTLINE_TRL | PA_REPORTLINE_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PA_REPORTSOURCE](../target/silver/tables/adempiere__pa_reportsource.md) | ADEMPIERE.PA_REPORTSOURCE | PA_REPORTSOURCE_ID | incremental | 22 | 11 | 1 |
| [ADEMPIERE__PA_SLA_CRITERIA](../target/silver/tables/adempiere__pa_sla_criteria.md) | ADEMPIERE.PA_SLA_CRITERIA | PA_SLA_CRITERIA_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__PA_SLA_GOAL](../target/silver/tables/adempiere__pa_sla_goal.md) | ADEMPIERE.PA_SLA_GOAL | PA_SLA_GOAL_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__PA_SLA_MEASURE](../target/silver/tables/adempiere__pa_sla_measure.md) | ADEMPIERE.PA_SLA_MEASURE | PA_SLA_MEASURE_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__PP_COST_COLLECTOR](../target/silver/tables/adempiere__pp_cost_collector.md) | ADEMPIERE.PP_COST_COLLECTOR | PP_COST_COLLECTOR_ID | incremental | 22 | 20 | 3 |
| [ADEMPIERE__PP_COST_COLLECTORMA](../target/silver/tables/adempiere__pp_cost_collectorma.md) | ADEMPIERE.PP_COST_COLLECTORMA | PP_COST_COLLECTORMA_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PP_MRP](../target/silver/tables/adempiere__pp_mrp.md) | ADEMPIERE.PP_MRP | PP_MRP_ID | incremental | 12 | 15 | 3 |
| [ADEMPIERE__PP_ORDER](../target/silver/tables/adempiere__pp_order.md) | ADEMPIERE.PP_ORDER | PP_ORDER_ID | incremental | 33 | 17 | 3 |
| [ADEMPIERE__PP_ORDER_BOM](../target/silver/tables/adempiere__pp_order_bom.md) | ADEMPIERE.PP_ORDER_BOM | PP_ORDER_BOM_ID | incremental | 14 | 5 | 2 |
| [ADEMPIERE__PP_ORDER_BOMLINE](../target/silver/tables/adempiere__pp_order_bomline.md) | ADEMPIERE.PP_ORDER_BOMLINE | PP_ORDER_BOMLINE_ID | incremental | 24 | 9 | 2 |
| [ADEMPIERE__PP_ORDER_BOMLINE_TRL](../target/silver/tables/adempiere__pp_order_bomline_trl.md) | ADEMPIERE.PP_ORDER_BOMLINE_TRL | AD_LANGUAGE, PP_ORDER_BOMLINE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__PP_ORDER_BOM_TRL](../target/silver/tables/adempiere__pp_order_bom_trl.md) | ADEMPIERE.PP_ORDER_BOM_TRL | AD_LANGUAGE, PP_ORDER_BOM_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PP_ORDER_COST](../target/silver/tables/adempiere__pp_order_cost.md) | ADEMPIERE.PP_ORDER_COST | PP_ORDER_COST_ID | incremental | 12 | 7 | 1 |
| [ADEMPIERE__PP_ORDER_NODE](../target/silver/tables/adempiere__pp_order_node.md) | ADEMPIERE.PP_ORDER_NODE | PP_ORDER_NODE_ID | incremental | 26 | 16 | 8 |
| [ADEMPIERE__PP_ORDER_NODENEXT](../target/silver/tables/adempiere__pp_order_nodenext.md) | ADEMPIERE.PP_ORDER_NODENEXT | PP_ORDER_NODENEXT_ID | incremental | 12 | 6 | 0 |
| [ADEMPIERE__PP_ORDER_NODE_ASSET](../target/silver/tables/adempiere__pp_order_node_asset.md) | ADEMPIERE.PP_ORDER_NODE_ASSET | PP_ORDER_NODE_ASSET_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__PP_ORDER_NODE_PRODUCT](../target/silver/tables/adempiere__pp_order_node_product.md) | ADEMPIERE.PP_ORDER_NODE_PRODUCT | PP_ORDER_NODE_PRODUCT_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__PP_ORDER_NODE_TRL](../target/silver/tables/adempiere__pp_order_node_trl.md) | ADEMPIERE.PP_ORDER_NODE_TRL | AD_LANGUAGE, PP_ORDER_NODE_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PP_ORDER_WORKFLOW](../target/silver/tables/adempiere__pp_order_workflow.md) | ADEMPIERE.PP_ORDER_WORKFLOW | PP_ORDER_WORKFLOW_ID | incremental | 21 | 9 | 5 |
| [ADEMPIERE__PP_ORDER_WORKFLOW_TRL](../target/silver/tables/adempiere__pp_order_workflow_trl.md) | ADEMPIERE.PP_ORDER_WORKFLOW_TRL | AD_LANGUAGE, PP_ORDER_WORKFLOW_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PP_PRODUCT_BOM](../target/silver/tables/adempiere__pp_product_bom.md) | ADEMPIERE.PP_PRODUCT_BOM | PP_PRODUCT_BOM_ID | incremental | 11 | 4 | 2 |
| [ADEMPIERE__PP_PRODUCT_BOMLINE](../target/silver/tables/adempiere__pp_product_bomline.md) | ADEMPIERE.PP_PRODUCT_BOMLINE | PP_PRODUCT_BOMLINE_ID | incremental | 11 | 5 | 2 |
| [ADEMPIERE__PP_PRODUCT_BOMLINE_TRL](../target/silver/tables/adempiere__pp_product_bomline_trl.md) | ADEMPIERE.PP_PRODUCT_BOMLINE_TRL | AD_LANGUAGE, PP_PRODUCT_BOMLINE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__PP_PRODUCT_BOM_TRL](../target/silver/tables/adempiere__pp_product_bom_trl.md) | ADEMPIERE.PP_PRODUCT_BOM_TRL | AD_LANGUAGE, PP_PRODUCT_BOM_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PP_PRODUCT_PLANNING](../target/silver/tables/adempiere__pp_product_planning.md) | ADEMPIERE.PP_PRODUCT_PLANNING | PP_PRODUCT_PLANNING_ID | incremental | 14 | 7 | 1 |
| [ADEMPIERE__PP_WF_NODE_ASSET](../target/silver/tables/adempiere__pp_wf_node_asset.md) | ADEMPIERE.PP_WF_NODE_ASSET | PP_WF_NODE_ASSET_ID | incremental | 11 | 2 | 0 |
| [ADEMPIERE__PP_WF_NODE_PRODUCT](../target/silver/tables/adempiere__pp_wf_node_product.md) | ADEMPIERE.PP_WF_NODE_PRODUCT | PP_WF_NODE_PRODUCT_ID | incremental | 11 | 3 | 1 |
| [ADEMPIERE__QM_SPECIFICATION](../target/silver/tables/adempiere__qm_specification.md) | ADEMPIERE.QM_SPECIFICATION | QM_SPECIFICATION_ID | incremental | 10 | 4 | 0 |
| [ADEMPIERE__QM_SPECIFICATIONLINE](../target/silver/tables/adempiere__qm_specificationline.md) | ADEMPIERE.QM_SPECIFICATIONLINE | QM_SPECIFICATIONLINE_ID | incremental | 11 | 2 | 2 |
| [ADEMPIERE__R_CATEGORY](../target/silver/tables/adempiere__r_category.md) | ADEMPIERE.R_CATEGORY | R_CATEGORY_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__R_CATEGORYUPDATES](../target/silver/tables/adempiere__r_categoryupdates.md) | ADEMPIERE.R_CATEGORYUPDATES | AD_USER_ID, R_CATEGORY_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__R_CONTACTINTEREST](../target/silver/tables/adempiere__r_contactinterest.md) | ADEMPIERE.R_CONTACTINTEREST | AD_USER_ID, R_INTERESTAREA_ID | full | 9 | 2 | 0 |
| [ADEMPIERE__R_GROUP](../target/silver/tables/adempiere__r_group.md) | ADEMPIERE.R_GROUP | R_GROUP_ID | incremental | 9 | 3 | 0 |
| [ADEMPIERE__R_GROUPUPDATES](../target/silver/tables/adempiere__r_groupupdates.md) | ADEMPIERE.R_GROUPUPDATES | AD_USER_ID, R_GROUP_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__R_INTERESTAREA](../target/silver/tables/adempiere__r_interestarea.md) | ADEMPIERE.R_INTERESTAREA | R_INTERESTAREA_ID | incremental | 11 | 0 | 0 |
| [ADEMPIERE__R_ISSUEKNOWN](../target/silver/tables/adempiere__r_issueknown.md) | ADEMPIERE.R_ISSUEKNOWN | R_ISSUEKNOWN_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__R_ISSUEPROJECT](../target/silver/tables/adempiere__r_issueproject.md) | ADEMPIERE.R_ISSUEPROJECT | R_ISSUEPROJECT_ID | incremental | 10 | 2 | 1 |
| [ADEMPIERE__R_ISSUERECOMMENDATION](../target/silver/tables/adempiere__r_issuerecommendation.md) | ADEMPIERE.R_ISSUERECOMMENDATION | R_ISSUERECOMMENDATION_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__R_ISSUESOURCE](../target/silver/tables/adempiere__r_issuesource.md) | ADEMPIERE.R_ISSUESOURCE | R_ISSUESOURCE_ID | incremental | 11 | 3 | 0 |
| [ADEMPIERE__R_ISSUESTATUS](../target/silver/tables/adempiere__r_issuestatus.md) | ADEMPIERE.R_ISSUESTATUS | R_ISSUESTATUS_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__R_ISSUESYSTEM](../target/silver/tables/adempiere__r_issuesystem.md) | ADEMPIERE.R_ISSUESYSTEM | R_ISSUESYSTEM_ID | incremental | 10 | 1 | 1 |
| [ADEMPIERE__R_ISSUEUSER](../target/silver/tables/adempiere__r_issueuser.md) | ADEMPIERE.R_ISSUEUSER | R_ISSUEUSER_ID | incremental | 9 | 1 | 0 |
| [ADEMPIERE__R_MAILTEXT](../target/silver/tables/adempiere__r_mailtext.md) | ADEMPIERE.R_MAILTEXT | R_MAILTEXT_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__R_MAILTEXT_TRL](../target/silver/tables/adempiere__r_mailtext_trl.md) | ADEMPIERE.R_MAILTEXT_TRL | R_MAILTEXT_ID, AD_LANGUAGE | incremental | 11 | 2 | 0 |
| [ADEMPIERE__R_REQUEST](../target/silver/tables/adempiere__r_request.md) | ADEMPIERE.R_REQUEST | R_REQUEST_ID | incremental | 21 | 27 | 7 |
| [ADEMPIERE__R_REQUESTACTION](../target/silver/tables/adempiere__r_requestaction.md) | ADEMPIERE.R_REQUESTACTION | R_REQUESTACTION_ID | incremental | 9 | 20 | 6 |
| [ADEMPIERE__R_REQUESTPROCESSOR](../target/silver/tables/adempiere__r_requestprocessor.md) | ADEMPIERE.R_REQUESTPROCESSOR | R_REQUESTPROCESSOR_ID | incremental | 16 | 3 | 0 |
| [ADEMPIERE__R_REQUESTPROCESSOR_ROUTE](../target/silver/tables/adempiere__r_requestprocessor_route.md) | ADEMPIERE.R_REQUESTPROCESSOR_ROUTE | R_REQUESTPROCESSOR_ROUTE_ID | incremental | 11 | 3 | 0 |
| [ADEMPIERE__R_REQUESTTYPE](../target/silver/tables/adempiere__r_requesttype.md) | ADEMPIERE.R_REQUESTTYPE | R_REQUESTTYPE_ID | incremental | 19 | 1 | 1 |
| [ADEMPIERE__R_REQUESTTYPEUPDATES](../target/silver/tables/adempiere__r_requesttypeupdates.md) | ADEMPIERE.R_REQUESTTYPEUPDATES | AD_USER_ID, R_REQUESTTYPE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__R_REQUESTUPDATE](../target/silver/tables/adempiere__r_requestupdate.md) | ADEMPIERE.R_REQUESTUPDATE | R_REQUESTUPDATE_ID | incremental | 10 | 2 | 1 |
| [ADEMPIERE__R_REQUESTUPDATES](../target/silver/tables/adempiere__r_requestupdates.md) | ADEMPIERE.R_REQUESTUPDATES | AD_USER_ID, R_REQUEST_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__R_RESOLUTION](../target/silver/tables/adempiere__r_resolution.md) | ADEMPIERE.R_RESOLUTION | R_RESOLUTION_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__R_STANDARDRESPONSE](../target/silver/tables/adempiere__r_standardresponse.md) | ADEMPIERE.R_STANDARDRESPONSE | R_STANDARDRESPONSE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__R_STATUS](../target/silver/tables/adempiere__r_status.md) | ADEMPIERE.R_STATUS | R_STATUS_ID | full | 17 | 3 | 0 |
| [ADEMPIERE__R_STATUSCATEGORY](../target/silver/tables/adempiere__r_statuscategory.md) | ADEMPIERE.R_STATUSCATEGORY | R_STATUSCATEGORY_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__SSO_PRINCIPALCONFIG](../target/silver/tables/adempiere__sso_principalconfig.md) | ADEMPIERE.SSO_PRINCIPALCONFIG | SSO_PRINCIPALCONFIG_ID | incremental | 2 | 0 | 1 |
| [ADEMPIERE__S_EXPENSETYPE](../target/silver/tables/adempiere__s_expensetype.md) | ADEMPIERE.S_EXPENSETYPE | S_EXPENSETYPE_ID | incremental | 14 | 3 | 0 |
| [ADEMPIERE__S_RESOURCE](../target/silver/tables/adempiere__s_resource.md) | ADEMPIERE.S_RESOURCE | S_RESOURCE_ID | incremental | 14 | 3 | 1 |
| [ADEMPIERE__S_RESOURCEASSIGNMENT](../target/silver/tables/adempiere__s_resourceassignment.md) | ADEMPIERE.S_RESOURCEASSIGNMENT | S_RESOURCEASSIGNMENT_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__S_RESOURCETYPE](../target/silver/tables/adempiere__s_resourcetype.md) | ADEMPIERE.S_RESOURCETYPE | S_RESOURCETYPE_ID | incremental | 24 | 3 | 0 |
| [ADEMPIERE__S_RESOURCEUNAVAILABLE](../target/silver/tables/adempiere__s_resourceunavailable.md) | ADEMPIERE.S_RESOURCEUNAVAILABLE | S_RESOURCEUNAVAILABLE_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__S_TIMEEXPENSE](../target/silver/tables/adempiere__s_timeexpense.md) | ADEMPIERE.S_TIMEEXPENSE | S_TIMEEXPENSE_ID | full | 17 | 3 | 2 |
| [ADEMPIERE__S_TIMEEXPENSELINE](../target/silver/tables/adempiere__s_timeexpenseline.md) | ADEMPIERE.S_TIMEEXPENSELINE | S_TIMEEXPENSELINE_ID | full | 13 | 14 | 0 |
| [ADEMPIERE__S_TIMETYPE](../target/silver/tables/adempiere__s_timetype.md) | ADEMPIERE.S_TIMETYPE | S_TIMETYPE_ID | incremental | 9 | 0 | 0 |
| [ADEMPIERE__S_TRAINING](../target/silver/tables/adempiere__s_training.md) | ADEMPIERE.S_TRAINING | S_TRAINING_ID | incremental | 12 | 3 | 0 |
| [ADEMPIERE__S_TRAINING_CLASS](../target/silver/tables/adempiere__s_training_class.md) | ADEMPIERE.S_TRAINING_CLASS | S_TRAINING_CLASS_ID | incremental | 12 | 2 | 0 |
| [ADEMPIERE__TEST](../target/silver/tables/adempiere__test.md) | ADEMPIERE.TEST | TEST_ID | full | 9 | 9 | 0 |
| [ADEMPIERE__TESTUU](../target/silver/tables/adempiere__testuu.md) | ADEMPIERE.TESTUU | TESTUU_UU | full | 9 | 4 | 0 |
| [ADEMPIERE__TESTUUDET](../target/silver/tables/adempiere__testuudet.md) | ADEMPIERE.TESTUUDET | TESTUUDET_UU | incremental | 10 | 6 | 0 |
| [ADEMPIERE__TESTUU_TRL](../target/silver/tables/adempiere__testuu_trl.md) | ADEMPIERE.TESTUU_TRL | AD_LANGUAGE, TESTUU_UU | incremental | 11 | 6 | 0 |
| [ADEMPIERE__T_REPORT](../target/silver/tables/adempiere__t_report.md) | ADEMPIERE.T_REPORT | AD_PINSTANCE_ID, PA_REPORTLINE_ID, RECORD_ID, FACT_ACCT_ID | full | 4 | 2 | 0 |
| [ADEMPIERE__U_BLACKLISTCHEQUE](../target/silver/tables/adempiere__u_blacklistcheque.md) | ADEMPIERE.U_BLACKLISTCHEQUE | U_BLACKLISTCHEQUE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__U_POSTERMINAL](../target/silver/tables/adempiere__u_posterminal.md) | ADEMPIERE.U_POSTERMINAL | U_POSTERMINAL_ID | incremental | 10 | 15 | 3 |
| [ADEMPIERE__U_ROLEMENU](../target/silver/tables/adempiere__u_rolemenu.md) | ADEMPIERE.U_ROLEMENU | U_ROLEMENU_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__U_WEBMENU](../target/silver/tables/adempiere__u_webmenu.md) | ADEMPIERE.U_WEBMENU | U_WEBMENU_ID | incremental | 12 | 1 | 0 |
| [ADEMPIERE__U_WEB_PROPERTIES](../target/silver/tables/adempiere__u_web_properties.md) | ADEMPIERE.U_WEB_PROPERTIES | U_WEB_PROPERTIES_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__WS_WEBSERVICE](../target/silver/tables/adempiere__ws_webservice.md) | ADEMPIERE.WS_WEBSERVICE | WS_WEBSERVICE_ID | incremental | 10 | 0 | 0 |
| [ADEMPIERE__WS_WEBSERVICEFIELDINPUT](../target/silver/tables/adempiere__ws_webservicefieldinput.md) | ADEMPIERE.WS_WEBSERVICEFIELDINPUT | WS_WEBSERVICEFIELDINPUT_ID | incremental | 7 | 4 | 0 |
| [ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT](../target/silver/tables/adempiere__ws_webservicefieldoutput.md) | ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT | WS_WEBSERVICEFIELDOUTPUT_ID | incremental | 7 | 2 | 0 |
| [ADEMPIERE__WS_WEBSERVICEMETHOD](../target/silver/tables/adempiere__ws_webservicemethod.md) | ADEMPIERE.WS_WEBSERVICEMETHOD | WS_WEBSERVICEMETHOD_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__WS_WEBSERVICETYPE](../target/silver/tables/adempiere__ws_webservicetype.md) | ADEMPIERE.WS_WEBSERVICETYPE | WS_WEBSERVICETYPE_ID | incremental | 12 | 3 | 0 |
| [ADEMPIERE__WS_WEBSERVICETYPEACCESS](../target/silver/tables/adempiere__ws_webservicetypeaccess.md) | ADEMPIERE.WS_WEBSERVICETYPEACCESS | AD_ROLE_ID, WS_WEBSERVICETYPE_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__WS_WEBSERVICE_PARA](../target/silver/tables/adempiere__ws_webservice_para.md) | ADEMPIERE.WS_WEBSERVICE_PARA | WS_WEBSERVICE_PARA_ID | incremental | 8 | 1 | 1 |
| [ADEMPIERE__W_ADVERTISEMENT](../target/silver/tables/adempiere__w_advertisement.md) | ADEMPIERE.W_ADVERTISEMENT | W_ADVERTISEMENT_ID | incremental | 12 | 4 | 0 |
| [ADEMPIERE__W_BASKET](../target/silver/tables/adempiere__w_basket.md) | ADEMPIERE.W_BASKET | W_BASKET_ID | incremental | 10 | 3 | 0 |
| [ADEMPIERE__W_BASKETLINE](../target/silver/tables/adempiere__w_basketline.md) | ADEMPIERE.W_BASKETLINE | W_BASKETLINE_ID | incremental | 14 | 2 | 0 |
| [ADEMPIERE__W_CLICK](../target/silver/tables/adempiere__w_click.md) | ADEMPIERE.W_CLICK | W_CLICK_ID | incremental | 9 | 2 | 0 |
| [ADEMPIERE__W_CLICKCOUNT](../target/silver/tables/adempiere__w_clickcount.md) | ADEMPIERE.W_CLICKCOUNT | W_CLICKCOUNT_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__W_COUNTER](../target/silver/tables/adempiere__w_counter.md) | ADEMPIERE.W_COUNTER | W_COUNTER_ID | incremental | 10 | 2 | 0 |
| [ADEMPIERE__W_COUNTERCOUNT](../target/silver/tables/adempiere__w_countercount.md) | ADEMPIERE.W_COUNTERCOUNT | W_COUNTERCOUNT_ID | incremental | 10 | 1 | 0 |
| [ADEMPIERE__W_MAILMSG](../target/silver/tables/adempiere__w_mailmsg.md) | ADEMPIERE.W_MAILMSG | W_MAILMSG_ID | incremental | 13 | 1 | 0 |
| [ADEMPIERE__W_MAILMSG_TRL](../target/silver/tables/adempiere__w_mailmsg_trl.md) | ADEMPIERE.W_MAILMSG_TRL | W_MAILMSG_ID, AD_LANGUAGE | incremental | 12 | 2 | 0 |
| [ADEMPIERE__W_STORE](../target/silver/tables/adempiere__w_store.md) | ADEMPIERE.W_STORE | W_STORE_ID | incremental | 25 | 5 | 0 |
| [ADEMPIERE__W_STORE_TRL](../target/silver/tables/adempiere__w_store_trl.md) | ADEMPIERE.W_STORE_TRL | W_STORE_ID, AD_LANGUAGE | incremental | 10 | 2 | 0 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="sla" -->
<!-- Freshness targets per layer, availability window, support hours, RPO/RTO (Iceberg snapshots retain history until expiry). -->
<!-- /ekos:manual -->
