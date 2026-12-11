---
title: "Area AD"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b9ae4d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area AD

260 table(s), 252 in scope.

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_COLUMN : ""
  AD_CLIENT ||--o{ AD_FIELD : ""
  AD_CLIENT ||--o{ AD_LANGUAGE : ""
  AD_CLIENT ||--o{ AD_MENU : ""
  AD_CLIENT ||--o{ AD_MESSAGE : ""
  AD_CLIENT ||--o{ AD_ORG : ""
  AD_CLIENT ||--o{ AD_REFERENCE : ""
  AD_CLIENT ||--o{ AD_ROLE : ""
  AD_CLIENT ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_CLIENT ||--o{ AD_TAB : ""
  AD_CLIENT ||--o{ AD_TABLE : ""
  AD_CLIENT ||--o{ AD_USER : ""
  AD_CLIENT ||--o{ AD_VAL_RULE : ""
  AD_CLIENT ||--o{ AD_WF_NODE : ""
  AD_CLIENT ||--o{ AD_WF_PROCESS : ""
  AD_CLIENT ||--o{ AD_WINDOW : ""
  AD_CLIENT ||--o{ AD_WORKFLOW : ""
  AD_COLUMN ||--o{ AD_FIELD : ""
  AD_COLUMN ||--o{ AD_TAB : ""
  AD_COLUMN ||--o{ AD_TREE : ""
  AD_COLUMN ||--o{ AD_WF_NODE : ""
  AD_ENTITYTYPE ||--o{ AD_COLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_FIELD : ""
  AD_ENTITYTYPE ||--o{ AD_FORM : ""
  AD_ENTITYTYPE ||--o{ AD_IMAGE : ""
  AD_ENTITYTYPE ||--o{ AD_INFOCOLUMN : ""
  AD_ENTITYTYPE ||--o{ AD_INFOWINDOW : ""
  AD_ENTITYTYPE ||--o{ AD_MENU : ""
  AD_ENTITYTYPE ||--o{ AD_MESSAGE : ""
  AD_ENTITYTYPE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS : ""
  AD_ENTITYTYPE ||--o{ AD_PROCESS_PARA : ""
  AD_ENTITYTYPE ||--o{ AD_REFERENCE : ""
  AD_ENTITYTYPE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_ENTITYTYPE ||--o{ AD_STYLE : ""
  AD_ENTITYTYPE ||--o{ AD_TAB : ""
  AD_ENTITYTYPE ||--o{ AD_TABLE : ""
  AD_ENTITYTYPE ||--o{ AD_VAL_RULE : ""
  AD_ENTITYTYPE ||--o{ AD_WF_NODE : ""
  AD_ENTITYTYPE ||--o{ AD_WINDOW : ""
  AD_ENTITYTYPE ||--o{ AD_WORKFLOW : ""
  AD_FORM ||--o{ AD_MENU : ""
  AD_FORM ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_FORM ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_FORM ||--o{ AD_PROCESS : ""
  AD_FORM ||--o{ AD_WF_NODE : ""
  AD_IMAGE ||--o{ AD_TAB : ""
  AD_IMAGE ||--o{ AD_USER : ""
  AD_IMAGE ||--o{ AD_WF_NODE : ""
  AD_IMAGE ||--o{ AD_WINDOW : ""
  AD_INFOWINDOW ||--o{ AD_COLUMN : ""
  AD_INFOWINDOW ||--o{ AD_INFOCOLUMN : ""
  AD_INFOWINDOW ||--o{ AD_MENU : ""
  AD_INFOWINDOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_INFOWINDOW ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_INFOWINDOW ||--o{ AD_WF_NODE : ""
  AD_LANGUAGE ||--o{ AD_CLIENT : ""
  AD_MENU ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_MENU ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_MESSAGE ||--o{ AD_COLUMN : ""
  AD_MESSAGE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_MESSAGE ||--o{ AD_WF_PROCESS : ""
  AD_ORG ||--o{ AD_COLUMN : ""
  AD_ORG ||--o{ AD_FIELD : ""
  AD_ORG ||--o{ AD_LANGUAGE : ""
  AD_ORG ||--o{ AD_MENU : ""
  AD_ORG ||--o{ AD_MESSAGE : ""
  AD_ORG ||--o{ AD_REFERENCE : ""
  AD_ORG ||--o{ AD_ROLE : ""
  AD_ORG ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_ORG ||--o{ AD_TAB : ""
  AD_ORG ||--o{ AD_TABLE : ""
  AD_ORG ||--o{ AD_USER : ""
  AD_ORG ||--o{ AD_VAL_RULE : ""
  AD_ORG ||--o{ AD_WF_NODE : ""
  AD_ORG ||--o{ AD_WF_PROCESS : ""
  AD_ORG ||--o{ AD_WINDOW : ""
  AD_ORG ||--o{ AD_WORKFLOW : ""
  AD_PRINTFORMAT ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PRINTFORMAT ||--o{ AD_PROCESS : ""
  AD_PROCESS ||--o{ AD_COLUMN : ""
  AD_PROCESS ||--o{ AD_INFOWINDOW : ""
  AD_PROCESS ||--o{ AD_MENU : ""
  AD_PROCESS ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_PROCESS ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PROCESS ||--o{ AD_PRINTFORMAT : ""
  AD_PROCESS ||--o{ AD_PROCESS_PARA : ""
  AD_PROCESS ||--o{ AD_TAB : ""
  AD_PROCESS ||--o{ AD_WF_NODE : ""
  AD_REFERENCE ||--o{ AD_COLUMN : ""
  AD_REFERENCE ||--o{ AD_FIELD : ""
  AD_REFERENCE ||--o{ AD_INFOCOLUMN : ""
  AD_REFERENCE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_REFERENCE ||--o{ AD_PROCESS_PARA : ""
  AD_ROLE ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_ROLE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_STYLE ||--o{ AD_FIELD : ""
  AD_STYLE ||--o{ AD_INFOCOLUMN : ""
  AD_TAB ||--o{ AD_FIELD : ""
  AD_TAB ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_TAB ||--o{ AD_TAB : ""
  AD_TABLE ||--o{ AD_COLUMN : ""
  AD_TABLE ||--o{ AD_INFOWINDOW : ""
  AD_TABLE ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_TABLE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_TABLE ||--o{ AD_PRINTFORMAT : ""
  AD_TABLE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_TABLE ||--o{ AD_TAB : ""
  AD_TABLE ||--o{ AD_TREE : ""
  AD_TABLE ||--o{ AD_WF_PROCESS : ""
  AD_TABLE ||--o{ AD_WORKFLOW : ""
  AD_TREE ||--o{ AD_ROLE : ""
  AD_USER ||--o{ AD_ROLE : ""
  AD_USER ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_USER ||--o{ AD_USER : ""
  AD_USER ||--o{ AD_WF_PROCESS : ""
  AD_VAL_RULE ||--o{ AD_COLUMN : ""
  AD_VAL_RULE ||--o{ AD_FIELD : ""
  AD_VAL_RULE ||--o{ AD_INFOCOLUMN : ""
  AD_VAL_RULE ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_VAL_RULE ||--o{ AD_PROCESS_PARA : ""
  AD_VAL_RULE ||--o{ AD_TABLE : ""
  AD_WF_NODE ||--o{ AD_WORKFLOW : ""
  AD_WF_PROCESS ||--o{ AD_WF_PROCESS : ""
  AD_WINDOW ||--o{ AD_INFOWINDOW : ""
  AD_WINDOW ||--o{ AD_MENU : ""
  AD_WINDOW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WINDOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WINDOW ||--o{ AD_PRINTFORMAT : ""
  AD_WINDOW ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_WINDOW ||--o{ AD_TAB : ""
  AD_WINDOW ||--o{ AD_TABLE : ""
  AD_WINDOW ||--o{ AD_WF_NODE : ""
  AD_WORKFLOW ||--o{ AD_MENU : ""
  AD_WORKFLOW ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_WORKFLOW ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_WORKFLOW ||--o{ AD_PROCESS : ""
  AD_WORKFLOW ||--o{ AD_WF_NODE : ""
  AD_WORKFLOW ||--o{ AD_WF_PROCESS : ""
```

The diagram shows the 30 most connected tables; 222 more are listed below.

| table | class | scope | rows | description |
|---|---|---|---|---|
| `AD_ACCESSLOG` | log | out |  |  |
| [AD_ALERT](../../../source/data-model/ad/ad_alert.md) | config | in |  |  |
| [AD_ALERTPROCESSOR](../../../source/data-model/ad/ad_alertprocessor.md) | config | in |  |  |
| `AD_ALERTPROCESSORLOG` | log | out |  |  |
| [AD_ALERTRECIPIENT](../../../source/data-model/ad/ad_alertrecipient.md) | config | in |  |  |
| [AD_ALERTRULE](../../../source/data-model/ad/ad_alertrule.md) | config | in |  |  |
| [AD_ARCHIVE](../../../source/data-model/ad/ad_archive.md) | config | in |  |  |
| [AD_ARCHIVE_BLOB](../../../source/data-model/ad/ad_archive_blob.md) | unclassified | in |  |  |
| [AD_ATTACHMENT](../../../source/data-model/ad/ad_attachment.md) | config | in |  |  |
| [AD_ATTACHMENTFILE](../../../source/data-model/ad/ad_attachmentfile.md) | unclassified | in |  |  |
| [AD_ATTACHMENTNOTE](../../../source/data-model/ad/ad_attachmentnote.md) | config | in |  |  |
| [AD_ATTACHMENT_ENTRY](../../../source/data-model/ad/ad_attachment_entry.md) | unclassified | in |  |  |
| [AD_ATTRIBUTE](../../../source/data-model/ad/ad_attribute.md) | config | in |  |  |
| [AD_ATTRIBUTE_VALUE](../../../source/data-model/ad/ad_attribute_value.md) | config | in |  |  |
| [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) | config | in |  |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../../source/data-model/ad/ad_authorizationcredential.md) | config | in |  |  |
| [AD_AUTHORIZATIONPROVIDER](../../../source/data-model/ad/ad_authorizationprovider.md) | config | in |  |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../../source/data-model/ad/ad_authorizationscopeprov.md) | config | in |  |  |
| [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | config | in |  |  |
| [AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | translation | in |  |  |
| `AD_CHANGELOG` | log | out |  |  |
| [AD_CHART](../../../source/data-model/ad/ad_chart.md) | config | in |  |  |
| [AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) | config | in |  |  |
| [AD_CHARTDATASOURCE_TRL](../../../source/data-model/ad/ad_chartdatasource_trl.md) | translation | in |  |  |
| [AD_CHART_TRL](../../../source/data-model/ad/ad_chart_trl.md) | translation | in |  |  |
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | config | in |  |  |
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | config | in |  |  |
| [AD_CLIENTSHARE](../../../source/data-model/ad/ad_clientshare.md) | config | in |  |  |
| [AD_COLOR](../../../source/data-model/ad/ad_color.md) | config | in |  |  |
| [AD_COLOR_TRL](../../../source/data-model/ad/ad_color_trl.md) | translation | in |  |  |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | config | in |  |  |
| [AD_COLUMN_ACCESS](../../../source/data-model/ad/ad_column_access.md) | config | in |  |  |
| [AD_COLUMN_TRL](../../../source/data-model/ad/ad_column_trl.md) | translation | in |  |  |
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | config | in |  |  |
| [AD_CTXHELPMSG](../../../source/data-model/ad/ad_ctxhelpmsg.md) | config | in |  |  |
| [AD_CTXHELPMSG_TRL](../../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | translation | in |  |  |
| [AD_CTXHELPSUGGESTION](../../../source/data-model/ad/ad_ctxhelpsuggestion.md) | config | in |  |  |
| [AD_DESKTOP](../../../source/data-model/ad/ad_desktop.md) | config | in |  |  |
| [AD_DESKTOPWORKBENCH](../../../source/data-model/ad/ad_desktopworkbench.md) | config | in |  |  |
| [AD_DESKTOP_TRL](../../../source/data-model/ad/ad_desktop_trl.md) | translation | in |  |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../../source/data-model/ad/ad_document_action_access.md) | config | in |  |  |
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | config | in |  |  |
| [AD_ELEMENT_TRL](../../../source/data-model/ad/ad_element_trl.md) | translation | in |  |  |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | config | in |  |  |
| [AD_ERROR](../../../source/data-model/ad/ad_error.md) | config | in |  |  |
| [AD_FIELD](../../../source/data-model/ad/ad_field.md) | config | in |  |  |
| [AD_FIELDGROUP](../../../source/data-model/ad/ad_fieldgroup.md) | config | in |  |  |
| [AD_FIELDGROUP_TRL](../../../source/data-model/ad/ad_fieldgroup_trl.md) | translation | in |  |  |
| [AD_FIELDSUGGESTION](../../../source/data-model/ad/ad_fieldsuggestion.md) | config | in |  |  |
| [AD_FIELD_TRL](../../../source/data-model/ad/ad_field_trl.md) | translation | in |  |  |
| [AD_FIND](../../../source/data-model/ad/ad_find.md) | config | in |  |  |
| [AD_FORM](../../../source/data-model/ad/ad_form.md) | config | in |  |  |
| [AD_FORM_ACCESS](../../../source/data-model/ad/ad_form_access.md) | config | in |  |  |
| [AD_FORM_TRL](../../../source/data-model/ad/ad_form_trl.md) | translation | in |  |  |
| [AD_HOUSEKEEPING](../../../source/data-model/ad/ad_housekeeping.md) | config | in |  |  |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | config | in |  |  |
| [AD_IMAGE_BLOB](../../../source/data-model/ad/ad_image_blob.md) | unclassified | in |  |  |
| [AD_IMPFORMAT](../../../source/data-model/ad/ad_impformat.md) | config | in |  |  |
| [AD_IMPFORMAT_ROW](../../../source/data-model/ad/ad_impformat_row.md) | config | in |  |  |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | config | in |  |  |
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | config | in |  |  |
| [AD_INDEXCOLUMN](../../../source/data-model/ad/ad_indexcolumn.md) | config | in |  |  |
| [AD_INFOCOLUMN](../../../source/data-model/ad/ad_infocolumn.md) | config | in |  |  |
| [AD_INFOCOLUMN_TRL](../../../source/data-model/ad/ad_infocolumn_trl.md) | translation | in |  |  |
| [AD_INFOPROCESS](../../../source/data-model/ad/ad_infoprocess.md) | config | in |  |  |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | config | in |  |  |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | config | in |  |  |
| [AD_INFOWINDOW_ACCESS](../../../source/data-model/ad/ad_infowindow_access.md) | config | in |  |  |
| [AD_INFOWINDOW_TRL](../../../source/data-model/ad/ad_infowindow_trl.md) | translation | in |  |  |
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | config | in |  |  |
| [AD_LABEL](../../../source/data-model/ad/ad_label.md) | config | in |  |  |
| [AD_LABELASSIGNMENT](../../../source/data-model/ad/ad_labelassignment.md) | config | in |  |  |
| [AD_LABELCATEGORY](../../../source/data-model/ad/ad_labelcategory.md) | config | in |  |  |
| [AD_LABELCATEGORYTABLE](../../../source/data-model/ad/ad_labelcategorytable.md) | config | in |  |  |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | translation | in |  |  |
| [AD_LABELPRINTER](../../../source/data-model/ad/ad_labelprinter.md) | config | in |  |  |
| [AD_LABELPRINTERFUNCTION](../../../source/data-model/ad/ad_labelprinterfunction.md) | config | in |  |  |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | translation | in |  |  |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | config | in |  |  |
| [AD_LDAPACCESS](../../../source/data-model/ad/ad_ldapaccess.md) | config | in |  |  |
| [AD_LDAPPROCESSOR](../../../source/data-model/ad/ad_ldapprocessor.md) | config | in |  |  |
| `AD_LDAPPROCESSORLOG` | log | out |  |  |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | config | in |  |  |
| [AD_MENU_TRL](../../../source/data-model/ad/ad_menu_trl.md) | translation | in |  |  |
| [AD_MESSAGE](../../../source/data-model/ad/ad_message.md) | config | in |  |  |
| [AD_MESSAGE_TRL](../../../source/data-model/ad/ad_message_trl.md) | translation | in |  |  |
| [AD_MIGRATIONSCRIPT](../../../source/data-model/ad/ad_migrationscript.md) | config | in |  |  |
| [AD_MODELGENERATORTEMPLATE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | config | in |  |  |
| [AD_MODELVALIDATOR](../../../source/data-model/ad/ad_modelvalidator.md) | config | in |  |  |
| [AD_MODIFICATION](../../../source/data-model/ad/ad_modification.md) | config | in |  |  |
| [AD_NOTE](../../../source/data-model/ad/ad_note.md) | config | in |  |  |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | config | in |  |  |
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | config | in |  |  |
| [AD_ORGTYPE](../../../source/data-model/ad/ad_orgtype.md) | config | in |  |  |
| [AD_PACKAGE_EXP](../../../source/data-model/ad/ad_package_exp.md) | config | in |  |  |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | config | in |  |  |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | config | in |  |  |
| [AD_PACKAGE_IMP](../../../source/data-model/ad/ad_package_imp.md) | config | in |  |  |
| [AD_PACKAGE_IMP_BACKUP](../../../source/data-model/ad/ad_package_imp_backup.md) | config | in |  |  |
| [AD_PACKAGE_IMP_DETAIL](../../../source/data-model/ad/ad_package_imp_detail.md) | config | in |  |  |
| [AD_PACKAGE_IMP_INST](../../../source/data-model/ad/ad_package_imp_inst.md) | config | in |  |  |
| [AD_PACKAGE_IMP_PROC](../../../source/data-model/ad/ad_package_imp_proc.md) | config | in |  |  |
| [AD_PACKAGE_UUID_MAP](../../../source/data-model/ad/ad_package_uuid_map.md) | config | in |  |  |
| [AD_PASSWORDRESETTOKEN](../../../source/data-model/ad/ad_passwordresettoken.md) | unclassified | in |  |  |
| [AD_PASSWORDRULE](../../../source/data-model/ad/ad_passwordrule.md) | config | in |  |  |
| [AD_PASSWORD_HISTORY](../../../source/data-model/ad/ad_password_history.md) | config | in |  |  |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | config | in |  |  |
| `AD_PINSTANCE_LOG` | log | out |  |  |
| [AD_PINSTANCE_PARA](../../../source/data-model/ad/ad_pinstance_para.md) | config | in |  |  |
| [AD_POSTIT](../../../source/data-model/ad/ad_postit.md) | config | in |  |  |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | config | in |  |  |
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | config | in |  |  |
| [AD_PRINTCOLOR_TRL](../../../source/data-model/ad/ad_printcolor_trl.md) | translation | in |  |  |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | config | in |  |  |
| [AD_PRINTFORM](../../../source/data-model/ad/ad_printform.md) | config | in |  |  |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | config | in |  |  |
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | config | in |  |  |
| [AD_PRINTFORMATITEM_TRL](../../../source/data-model/ad/ad_printformatitem_trl.md) | translation | in |  |  |
| [AD_PRINTFORMAT_TRL](../../../source/data-model/ad/ad_printformat_trl.md) | translation | in |  |  |
| [AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) | config | in |  |  |
| [AD_PRINTHEADERFOOTER](../../../source/data-model/ad/ad_printheaderfooter.md) | config | in |  |  |
| [AD_PRINTLABEL](../../../source/data-model/ad/ad_printlabel.md) | config | in |  |  |
| [AD_PRINTLABELLINE](../../../source/data-model/ad/ad_printlabelline.md) | config | in |  |  |
| [AD_PRINTLABELLINE_TRL](../../../source/data-model/ad/ad_printlabelline_trl.md) | translation | in |  |  |
| [AD_PRINTPAPER](../../../source/data-model/ad/ad_printpaper.md) | config | in |  |  |
| [AD_PRINTTABLEFORMAT](../../../source/data-model/ad/ad_printtableformat.md) | config | in |  |  |
| [AD_PRIVATE_ACCESS](../../../source/data-model/ad/ad_private_access.md) | config | in |  |  |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | config | in |  |  |
| [AD_PROCESS_ACCESS](../../../source/data-model/ad/ad_process_access.md) | config | in |  |  |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | config | in |  |  |
| [AD_PROCESS_DRILLRULE_PARA](../../../source/data-model/ad/ad_process_drillrule_para.md) | config | in |  |  |
| [AD_PROCESS_DRILLRULE_TRL](../../../source/data-model/ad/ad_process_drillrule_trl.md) | translation | in |  |  |
| [AD_PROCESS_PARA](../../../source/data-model/ad/ad_process_para.md) | config | in |  |  |
| [AD_PROCESS_PARA_TRL](../../../source/data-model/ad/ad_process_para_trl.md) | translation | in |  |  |
| [AD_PROCESS_TRL](../../../source/data-model/ad/ad_process_trl.md) | translation | in |  |  |
| [AD_RECENTITEM](../../../source/data-model/ad/ad_recentitem.md) | config | in |  |  |
| [AD_RECORD_ACCESS](../../../source/data-model/ad/ad_record_access.md) | config | in |  |  |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | config | in |  |  |
| [AD_REFERENCE_TRL](../../../source/data-model/ad/ad_reference_trl.md) | translation | in |  |  |
| [AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) | config | in |  |  |
| [AD_REF_LIST_TRL](../../../source/data-model/ad/ad_ref_list_trl.md) | translation | in |  |  |
| [AD_REF_TABLE](../../../source/data-model/ad/ad_ref_table.md) | config | in |  |  |
| [AD_REGISTRATION](../../../source/data-model/ad/ad_registration.md) | config | in |  |  |
| [AD_RELATIONTYPE](../../../source/data-model/ad/ad_relationtype.md) | config | in |  |  |
| [AD_REPLICATION](../../../source/data-model/ad/ad_replication.md) | config | in |  |  |
| [AD_REPLICATIONDOCUMENT](../../../source/data-model/ad/ad_replicationdocument.md) | config | in |  |  |
| [AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) | config | in |  |  |
| [AD_REPLICATIONTABLE](../../../source/data-model/ad/ad_replicationtable.md) | config | in |  |  |
| `AD_REPLICATION_LOG` | log | out |  |  |
| [AD_REPLICATION_RUN](../../../source/data-model/ad/ad_replication_run.md) | config | in |  |  |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | config | in |  |  |
| [AD_REPORTVIEW_COL](../../../source/data-model/ad/ad_reportview_col.md) | config | in |  |  |
| [AD_REPORTVIEW_COLUMN](../../../source/data-model/ad/ad_reportview_column.md) | config | in |  |  |
| [AD_REQUIREDPLUGIN](../../../source/data-model/ad/ad_requiredplugin.md) | unclassified | in |  |  |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | config | in |  |  |
| [AD_ROLE_INCLUDED](../../../source/data-model/ad/ad_role_included.md) | config | in |  |  |
| [AD_ROLE_ORGACCESS](../../../source/data-model/ad/ad_role_orgaccess.md) | config | in |  |  |
| [AD_RULE](../../../source/data-model/ad/ad_rule.md) | config | in |  |  |
| [AD_SCHEDULE](../../../source/data-model/ad/ad_schedule.md) | config | in |  |  |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | config | in |  |  |
| `AD_SCHEDULERLOG` | log | out |  |  |
| [AD_SCHEDULERRECIPIENT](../../../source/data-model/ad/ad_schedulerrecipient.md) | config | in |  |  |
| [AD_SCHEDULER_PARA](../../../source/data-model/ad/ad_scheduler_para.md) | config | in |  |  |
| [AD_SEARCHDEFINITION](../../../source/data-model/ad/ad_searchdefinition.md) | config | in |  |  |
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | config | in |  |  |
| [AD_SEQUENCE_AUDIT](../../../source/data-model/ad/ad_sequence_audit.md) | config | in |  |  |
| [AD_SEQUENCE_NO](../../../source/data-model/ad/ad_sequence_no.md) | config | in |  |  |
| [AD_SESSION](../../../source/data-model/ad/ad_session.md) | config | in |  |  |
| [AD_SMTP](../../../source/data-model/ad/ad_smtp.md) | config | in |  |  |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | config | in |  |  |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | config | in |  |  |
| [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) | config | in |  |  |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | config | in |  |  |
| [AD_STYLELINE](../../../source/data-model/ad/ad_styleline.md) | config | in |  |  |
| [AD_SYSCONFIG](../../../source/data-model/ad/ad_sysconfig.md) | config | in |  |  |
| [AD_SYSTEM](../../../source/data-model/ad/ad_system.md) | config | in |  |  |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | config | in |  |  |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | config | in |  |  |
| [AD_TABLEATTRIBUTE](../../../source/data-model/ad/ad_tableattribute.md) | unclassified | in |  |  |
| [AD_TABLEATTRIBUTESET](../../../source/data-model/ad/ad_tableattributeset.md) | unclassified | in |  |  |
| [AD_TABLEINDEX](../../../source/data-model/ad/ad_tableindex.md) | config | in |  |  |
| [AD_TABLEPARTITION](../../../source/data-model/ad/ad_tablepartition.md) | config | in |  |  |
| [AD_TABLEVALRULE](../../../source/data-model/ad/ad_tablevalrule.md) | config | in |  |  |
| [AD_TABLE_ACCESS](../../../source/data-model/ad/ad_table_access.md) | config | in |  |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../../source/data-model/ad/ad_table_scriptvalidator.md) | config | in |  |  |
| [AD_TABLE_TRL](../../../source/data-model/ad/ad_table_trl.md) | translation | in |  |  |
| [AD_TAB_CUSTOMIZATION](../../../source/data-model/ad/ad_tab_customization.md) | config | in |  |  |
| [AD_TAB_TRL](../../../source/data-model/ad/ad_tab_trl.md) | translation | in |  |  |
| [AD_TASK](../../../source/data-model/ad/ad_task.md) | config | in |  |  |
| [AD_TASKINSTANCE](../../../source/data-model/ad/ad_taskinstance.md) | config | in |  |  |
| [AD_TASK_ACCESS](../../../source/data-model/ad/ad_task_access.md) | config | in |  |  |
| [AD_TASK_TRL](../../../source/data-model/ad/ad_task_trl.md) | translation | in |  |  |
| [AD_TOOLBARBUTTON](../../../source/data-model/ad/ad_toolbarbutton.md) | config | in |  |  |
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | config | in |  |  |
| [AD_TREE](../../../source/data-model/ad/ad_tree.md) | config | in |  |  |
| [AD_TREEBAR](../../../source/data-model/ad/ad_treebar.md) | config | in |  |  |
| [AD_TREENODE](../../../source/data-model/ad/ad_treenode.md) | config | in |  |  |
| [AD_TREENODEBP](../../../source/data-model/ad/ad_treenodebp.md) | config | in |  |  |
| [AD_TREENODECMC](../../../source/data-model/ad/ad_treenodecmc.md) | config | in |  |  |
| [AD_TREENODECMM](../../../source/data-model/ad/ad_treenodecmm.md) | config | in |  |  |
| [AD_TREENODECMS](../../../source/data-model/ad/ad_treenodecms.md) | config | in |  |  |
| [AD_TREENODECMT](../../../source/data-model/ad/ad_treenodecmt.md) | config | in |  |  |
| [AD_TREENODEMM](../../../source/data-model/ad/ad_treenodemm.md) | config | in |  |  |
| [AD_TREENODEPR](../../../source/data-model/ad/ad_treenodepr.md) | config | in |  |  |
| [AD_TREENODEU1](../../../source/data-model/ad/ad_treenodeu1.md) | config | in |  |  |
| [AD_TREENODEU2](../../../source/data-model/ad/ad_treenodeu2.md) | config | in |  |  |
| [AD_TREENODEU3](../../../source/data-model/ad/ad_treenodeu3.md) | config | in |  |  |
| [AD_TREENODEU4](../../../source/data-model/ad/ad_treenodeu4.md) | config | in |  |  |
| [AD_TREE_FAVORITE](../../../source/data-model/ad/ad_tree_favorite.md) | config | in |  |  |
| [AD_TREE_FAVORITE_NODE](../../../source/data-model/ad/ad_tree_favorite_node.md) | config | in |  |  |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | config | in |  |  |
| [AD_USERBPACCESS](../../../source/data-model/ad/ad_userbpaccess.md) | config | in |  |  |
| [AD_USERDEF_FIELD](../../../source/data-model/ad/ad_userdef_field.md) | config | in |  |  |
| [AD_USERDEF_FORM](../../../source/data-model/ad/ad_userdef_form.md) | unclassified | in |  |  |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | config | in |  |  |
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | config | in |  |  |
| [AD_USERDEF_INFO_RELATED](../../../source/data-model/ad/ad_userdef_info_related.md) | config | in |  |  |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | config | in |  |  |
| [AD_USERDEF_PROC_PARAMETER](../../../source/data-model/ad/ad_userdef_proc_parameter.md) | config | in |  |  |
| [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | config | in |  |  |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | config | in |  |  |
| [AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) | config | in |  |  |
| [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | config | in |  |  |
| [AD_USERMAIL](../../../source/data-model/ad/ad_usermail.md) | config | in |  |  |
| [AD_USERPREFERENCE](../../../source/data-model/ad/ad_userpreference.md) | config | in |  |  |
| [AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) | config | in |  |  |
| [AD_USER_ORGACCESS](../../../source/data-model/ad/ad_user_orgaccess.md) | config | in |  |  |
| [AD_USER_ROLES](../../../source/data-model/ad/ad_user_roles.md) | config | in |  |  |
| [AD_USER_SUBSTITUTE](../../../source/data-model/ad/ad_user_substitute.md) | config | in |  |  |
| [AD_VAL_RULE](../../../source/data-model/ad/ad_val_rule.md) | config | in |  |  |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | config | in |  |  |
| [AD_VIEWCOLUMN](../../../source/data-model/ad/ad_viewcolumn.md) | config | in |  |  |
| [AD_VIEWCOMPONENT](../../../source/data-model/ad/ad_viewcomponent.md) | config | in |  |  |
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | config | in |  |  |
| [AD_WF_ACTIVITYAPPROVER](../../../source/data-model/ad/ad_wf_activityapprover.md) | config | in |  |  |
| [AD_WF_ACTIVITYRESULT](../../../source/data-model/ad/ad_wf_activityresult.md) | config | in |  |  |
| [AD_WF_BLOCK](../../../source/data-model/ad/ad_wf_block.md) | config | in |  |  |
| [AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) | config | in |  |  |
| [AD_WF_NEXTCONDITION](../../../source/data-model/ad/ad_wf_nextcondition.md) | config | in |  |  |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | config | in |  |  |
| [AD_WF_NODENEXT](../../../source/data-model/ad/ad_wf_nodenext.md) | config | in |  |  |
| [AD_WF_NODE_PARA](../../../source/data-model/ad/ad_wf_node_para.md) | config | in |  |  |
| [AD_WF_NODE_TRL](../../../source/data-model/ad/ad_wf_node_trl.md) | translation | in |  |  |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | config | in |  |  |
| [AD_WF_PROCESSDATA](../../../source/data-model/ad/ad_wf_processdata.md) | config | in |  |  |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | config | in |  |  |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | config | in |  |  |
| [AD_WINDOW_ACCESS](../../../source/data-model/ad/ad_window_access.md) | config | in |  |  |
| [AD_WINDOW_TRL](../../../source/data-model/ad/ad_window_trl.md) | translation | in |  |  |
| [AD_WIZARDPROCESS](../../../source/data-model/ad/ad_wizardprocess.md) | config | in |  |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../../source/data-model/ad/ad_wlistbox_customization.md) | config | in |  |  |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | config | in |  |  |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | config | in |  |  |
| [AD_WORKBENCH_TRL](../../../source/data-model/ad/ad_workbench_trl.md) | translation | in |  |  |
| [AD_WORKFLOW](../../../source/data-model/ad/ad_workflow.md) | config | in |  |  |
| [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) | config | in |  |  |
| `AD_WORKFLOWPROCESSORLOG` | log | out |  |  |
| [AD_WORKFLOW_ACCESS](../../../source/data-model/ad/ad_workflow_access.md) | config | in |  |  |
| [AD_WORKFLOW_TRL](../../../source/data-model/ad/ad_workflow_trl.md) | translation | in |  |  |
| [AD_ZOOMCONDITION](../../../source/data-model/ad/ad_zoomcondition.md) | config | in |  |  |
