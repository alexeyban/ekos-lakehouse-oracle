---
title: "ADEMPIERE.AD_USER"
order: 295
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.efb5e4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USER

<!-- ekos:manual id="source-adempiere.ad_user" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PASSWORD` | `VARCHAR2(1024 CHAR)` | null | yes |  |  |  | credential |  |
| 12 | `EMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 13 | `SUPERVISOR_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `EMAILUSER` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 17 | `EMAILUSERPW` | `VARCHAR2(255 CHAR)` | null |  |  |  |  | email |  |
| 18 | `C_BPARTNER_LOCATION_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER_LOCATION.C_BPARTNER_LOCATION_ID](../../source/tables/adempiere.c_bpartner_location.md) |  |  |  |
| 19 | `C_GREETING_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_GREETING.C_GREETING_ID](../../source/tables/adempiere.c_greeting.md) |  |  |  |
| 20 | `TITLE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 21 | `COMMENTS` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 22 | `PHONE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  | phone |  |
| 23 | `PHONE2` | `VARCHAR2(40 CHAR)` | null |  |  |  |  | phone |  |
| 24 | `FAX` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 25 | `LASTCONTACT` | `DATE` | null |  |  |  |  |  |  |
| 26 | `LASTRESULT` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 27 | `BIRTHDAY` | `DATE` | null |  |  |  |  | dateofbirth |  |
| 28 | `AD_ORGTRX_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 29 | `EMAILVERIFY` | `VARCHAR2(40 CHAR)` | null |  |  |  |  | email |  |
| 30 | `EMAILVERIFYDATE` | `DATE` | null |  |  |  |  | email |  |
| 31 | `NOTIFICATIONTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 32 | `ISFULLBPACCESS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 33 | `C_JOB_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_JOB.C_JOB_ID](../../source/tables/adempiere.c_job.md) |  |  |  |
| 34 | `LDAPUSER` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 35 | `CONNECTIONPROFILE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 36 | `VALUE` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  |  |  |
| 37 | `USERPIN` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 38 | `ISINPAYROLL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 39 | `AD_USER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 40 | `ISMENUAUTOEXPAND` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 41 | `SALT` | `VARCHAR2(16 CHAR)` | null | yes |  |  |  |  |  |
| 42 | `ISLOCKED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 43 | `DATEACCOUNTLOCKED` | `DATE` | null | yes |  |  |  |  |  |
| 44 | `FAILEDLOGINCOUNT` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 45 | `DATEPASSWORDCHANGED` | `DATE` | null | yes |  |  |  | credential |  |
| 46 | `DATELASTLOGIN` | `DATE` | null | yes |  |  |  |  |  |
| 47 | `ISNOPASSWORDRESET` | `CHAR(1)` | NOT NULL | yes |  |  |  | credential |  |
| 48 | `ISEXPIRED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 49 | `SECURITYQUESTION` | `VARCHAR2(1024 CHAR)` | null | yes |  |  |  |  |  |
| 50 | `ANSWER` | `VARCHAR2(1024 CHAR)` | null | yes |  |  |  |  |  |
| 51 | `ISSALESLEAD` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 52 | `C_LOCATION_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 53 | `LEADSOURCE` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 54 | `LEADSTATUS` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 55 | `LEADSOURCEDESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 56 | `LEADSTATUSDESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 57 | `C_CAMPAIGN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_CAMPAIGN.C_CAMPAIGN_ID](../../source/tables/adempiere.c_campaign.md) |  |  |  |
| 58 | `SALESREP_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 59 | `BPNAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 60 | `BP_LOCATION_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 61 | `ISADDMAILTEXTAUTOMATICALLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 62 | `R_DEFAULTMAILTEXT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 63 | `AD_IMAGE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 64 | `ISNOEXPIRE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 65 | `ISSUPPORTUSER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 66 | `ISBILLTO` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 67 | `ISSHIPTO` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 68 | `ISVENDORLEAD` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 69 | `AUTHENTICATIONTYPE` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | AD_IMAGE_ID → AD_IMAGE_ID | ADIMAGE_ADUSER |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORGTRX_ID → AD_ORG_ID | ADORGTRX_ADUSER |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_SUPERVISOR |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | AD_USER_CLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | AD_USER_ORG |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | BP_LOCATION_ID → C_LOCATION_ID | BPLOCATION_ADUSER |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_ADUSER |
| → references | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNER_LOCATION_ID → C_BPARTNER_LOCATION_ID | CBPLOCATION_ADUSER |
| → references | [ADEMPIERE.C_CAMPAIGN](../../source/tables/adempiere.c_campaign.md) | C_CAMPAIGN_ID → C_CAMPAIGN_ID | CCAMPAIGN_ADUSER |
| → references | [ADEMPIERE.C_GREETING](../../source/tables/adempiere.c_greeting.md) | C_GREETING_ID → C_GREETING_ID | CGREETING_ADUSER |
| → references | [ADEMPIERE.C_JOB](../../source/tables/adempiere.c_job.md) | C_JOB_ID → C_JOB_ID | CJOB_ADUSER |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCATION_ID → C_LOCATION_ID | CLOCATION_ADUSER |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | R_DEFAULTMAILTEXT_ID → R_MAILTEXT_ID | RDEFAULTMAILTEXT_ADUSER |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | SALESREP_ADUSER |
| ← referenced by | [ADEMPIERE.AD_ALERTPROCESSOR](../../source/tables/adempiere.ad_alertprocessor.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_CALERTPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_ALERTRECIPIENT](../../source/tables/adempiere.ad_alertrecipient.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADALERTRECIPIENT |
| ← referenced by | [ADEMPIERE.AD_ATTACHMENTNOTE](../../source/tables/adempiere.ad_attachmentnote.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADATTACHMENTNOTE |
| ← referenced by | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../source/tables/adempiere.ad_authorizationaccount.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADAUTHORIZATIONACCOUNT |
| ← referenced by | [ADEMPIERE.AD_BROADCASTMESSAGE](../../source/tables/adempiere.ad_broadcastmessage.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADBROADCASTMESSAGE |
| ← referenced by | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL](../../source/tables/adempiere.ad_broadcastmessage_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADBROADCASTMESSAGETR |
| ← referenced by | [ADEMPIERE.AD_BROADCASTMESSAGE_TRL](../../source/tables/adempiere.ad_broadcastmessage_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADBROADCASTMESSAGETR |
| ← referenced by | [ADEMPIERE.AD_CHART_TRL](../../source/tables/adempiere.ad_chart_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADCHARTTRL |
| ← referenced by | [ADEMPIERE.AD_CHART_TRL](../../source/tables/adempiere.ad_chart_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADCHARTTRL |
| ← referenced by | [ADEMPIERE.AD_COLOR_TRL](../../source/tables/adempiere.ad_color_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_COLOR_TRL](../../source/tables/adempiere.ad_color_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_CTXHELPSUGGESTION](../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADCTXHELPSUGGESTION |
| ← referenced by | [ADEMPIERE.AD_FIELDSUGGESTION](../../source/tables/adempiere.ad_fieldsuggestion.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADFIELDSUGGESTION |
| ← referenced by | [ADEMPIERE.AD_IMPORTTEMPLATE](../../source/tables/adempiere.ad_importtemplate.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADIMPORTTEMPLATE |
| ← referenced by | [ADEMPIERE.AD_IMPORTTEMPLATE](../../source/tables/adempiere.ad_importtemplate.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADIMPORTTEMPLATE |
| ← referenced by | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS](../../source/tables/adempiere.ad_importtemplateaccess.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADIMPORTTEMPLATEACCE |
| ← referenced by | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS](../../source/tables/adempiere.ad_importtemplateaccess.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADIMPORTTEMPLATEACCE |
| ← referenced by | [ADEMPIERE.AD_INFORELATED](../../source/tables/adempiere.ad_inforelated.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADINFORELATED |
| ← referenced by | [ADEMPIERE.AD_INFORELATED](../../source/tables/adempiere.ad_inforelated.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADINFORELATED |
| ← referenced by | [ADEMPIERE.AD_LABELCATEGORY_TRL](../../source/tables/adempiere.ad_labelcategory_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADLABELCATEGORYTRL |
| ← referenced by | [ADEMPIERE.AD_LABELCATEGORY_TRL](../../source/tables/adempiere.ad_labelcategory_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADLABELCATEGORYTRL |
| ← referenced by | [ADEMPIERE.AD_LABEL_TRL](../../source/tables/adempiere.ad_label_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADLABELTRL |
| ← referenced by | [ADEMPIERE.AD_LABEL_TRL](../../source/tables/adempiere.ad_label_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADLABELTRL |
| ← referenced by | [ADEMPIERE.AD_LDAPACCESS](../../source/tables/adempiere.ad_ldapaccess.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADLDAPACCESS |
| ← referenced by | [ADEMPIERE.AD_LDAPPROCESSOR](../../source/tables/adempiere.ad_ldapprocessor.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADLDAPPROCESSOR |
| ← referenced by | [ADEMPIERE.AD_MODELGENERATORTEMPLATE](../../source/tables/adempiere.ad_modelgeneratortemplate.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADMODELGENERATORTEMP |
| ← referenced by | [ADEMPIERE.AD_MODELGENERATORTEMPLATE](../../source/tables/adempiere.ad_modelgeneratortemplate.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADMODELGENERATORTEMP |
| ← referenced by | [ADEMPIERE.AD_NOTE](../../source/tables/adempiere.ad_note.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADNOTE |
| ← referenced by | [ADEMPIERE.AD_ORGINFO](../../source/tables/adempiere.ad_orginfo.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADORGINFO |
| ← referenced by | [ADEMPIERE.AD_PASSWORD_HISTORY](../../source/tables/adempiere.ad_password_history.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADPASSWORDHISTORY |
| ← referenced by | [ADEMPIERE.AD_PASSWORD_HISTORY](../../source/tables/adempiere.ad_password_history.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADPASSWORDHISTORY |
| ← referenced by | [ADEMPIERE.AD_PASSWORD_HISTORY](../../source/tables/adempiere.ad_password_history.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADPASSWORDHISTORY |
| ← referenced by | [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md) | AD_USER_ID → AD_USER_ID | ADUSER_PINSTANCE |
| ← referenced by | [ADEMPIERE.AD_POSTIT](../../source/tables/adempiere.ad_postit.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADPOSTIT |
| ← referenced by | [ADEMPIERE.AD_POSTIT](../../source/tables/adempiere.ad_postit.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADPOSTIT |
| ← referenced by | [ADEMPIERE.AD_PREFERENCE](../../source/tables/adempiere.ad_preference.md) | AD_USER_ID → AD_USER_ID | AD_USER_PREFERENCE |
| ← referenced by | [ADEMPIERE.AD_PRINTCOLOR_TRL](../../source/tables/adempiere.ad_printcolor_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADPRINTCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_PRINTCOLOR_TRL](../../source/tables/adempiere.ad_printcolor_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADPRINTCOLORTRL |
| ← referenced by | [ADEMPIERE.AD_PRIVATE_ACCESS](../../source/tables/adempiere.ad_private_access.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADPRIVATEACCESS |
| ← referenced by | [ADEMPIERE.AD_RECENTITEM](../../source/tables/adempiere.ad_recentitem.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADRECENTITEM |
| ← referenced by | [ADEMPIERE.AD_REPORTVIEW_COLUMN](../../source/tables/adempiere.ad_reportview_column.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADREPORTVIEWCOLUMN |
| ← referenced by | [ADEMPIERE.AD_REPORTVIEW_COLUMN](../../source/tables/adempiere.ad_reportview_column.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADREPORTVIEWCOLUMN |
| ← referenced by | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | SUPERVISOR_ID → AD_USER_ID | ADUSERSUPERVISOR_ADROLE |
| ← referenced by | [ADEMPIERE.AD_SCHEDULER](../../source/tables/adempiere.ad_scheduler.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADSCHEDULER |
| ← referenced by | [ADEMPIERE.AD_SCHEDULERRECIPIENT](../../source/tables/adempiere.ad_schedulerrecipient.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADSCHEDULERRECIPIENT |
| ← referenced by | [ADEMPIERE.AD_STATUSLINE](../../source/tables/adempiere.ad_statusline.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADSTATUSLINE |
| ← referenced by | [ADEMPIERE.AD_STATUSLINE](../../source/tables/adempiere.ad_statusline.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADSTATUSLINE |
| ← referenced by | [ADEMPIERE.AD_STATUSLINEUSEDIN](../../source/tables/adempiere.ad_statuslineusedin.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADSTATUSLINEUSEDIN |
| ← referenced by | [ADEMPIERE.AD_STATUSLINEUSEDIN](../../source/tables/adempiere.ad_statuslineusedin.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADSTATUSLINEUSEDIN |
| ← referenced by | [ADEMPIERE.AD_TABLEVALRULE](../../source/tables/adempiere.ad_tablevalrule.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTABLEVALRULE |
| ← referenced by | [ADEMPIERE.AD_TABLEVALRULE](../../source/tables/adempiere.ad_tablevalrule.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADTABLEVALRULE |
| ← referenced by | [ADEMPIERE.AD_TABLEVALRULE](../../source/tables/adempiere.ad_tablevalrule.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADTABLEVALRULE |
| ← referenced by | [ADEMPIERE.AD_TAB_CUSTOMIZATION](../../source/tables/adempiere.ad_tab_customization.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTABCUSTOMIZATION |
| ← referenced by | [ADEMPIERE.AD_TREEBAR](../../source/tables/adempiere.ad_treebar.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTREEBAR |
| ← referenced by | [ADEMPIERE.AD_TREE_FAVORITE](../../source/tables/adempiere.ad_tree_favorite.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADTREEFAVORITE |
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_SUPERVISOR |
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | SALESREP_ADUSER |
| ← referenced by | [ADEMPIERE.AD_USERBPACCESS](../../source/tables/adempiere.ad_userbpaccess.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERBPACCESS |
| ← referenced by | [ADEMPIERE.AD_USERDEF_INFO](../../source/tables/adempiere.ad_userdef_info.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFINFO |
| ← referenced by | [ADEMPIERE.AD_USERDEF_PROC](../../source/tables/adempiere.ad_userdef_proc.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFPROC |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME](../../source/tables/adempiere.ad_userdef_theme.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFTHEME |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME](../../source/tables/adempiere.ad_userdef_theme.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADUSERDEFTHEME |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME](../../source/tables/adempiere.ad_userdef_theme.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADUSERDEFTHEME |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../../source/tables/adempiere.ad_userdef_theme_detail.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADUSERDEFTHEMEDETAIL |
| ← referenced by | [ADEMPIERE.AD_USERDEF_THEME_DETAIL](../../source/tables/adempiere.ad_userdef_theme_detail.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADUSERDEFTHEMEDETAIL |
| ← referenced by | [ADEMPIERE.AD_USERDEF_WIN](../../source/tables/adempiere.ad_userdef_win.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERDEFWIN |
| ← referenced by | [ADEMPIERE.AD_USERMAIL](../../source/tables/adempiere.ad_usermail.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERMAIL |
| ← referenced by | [ADEMPIERE.AD_USERPREFERENCE](../../source/tables/adempiere.ad_userpreference.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERPREFERENCE |
| ← referenced by | [ADEMPIERE.AD_USERPREFERENCE](../../source/tables/adempiere.ad_userpreference.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADUSERPREFERENCE |
| ← referenced by | [ADEMPIERE.AD_USERPREFERENCE](../../source/tables/adempiere.ad_userpreference.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADUSERPREFERENCE |
| ← referenced by | [ADEMPIERE.AD_USERQUERY](../../source/tables/adempiere.ad_userquery.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERQUERY |
| ← referenced by | [ADEMPIERE.AD_USER_ORGACCESS](../../source/tables/adempiere.ad_user_orgaccess.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERORGACCESS |
| ← referenced by | [ADEMPIERE.AD_USER_ROLES](../../source/tables/adempiere.ad_user_roles.md) | AD_USER_ID → AD_USER_ID | ADUSER_USERROLES |
| ← referenced by | [ADEMPIERE.AD_USER_SUBSTITUTE](../../source/tables/adempiere.ad_user_substitute.md) | SUBSTITUTE_ID → AD_USER_ID | ADUSERSUB_AD_USERSUB |
| ← referenced by | [ADEMPIERE.AD_USER_SUBSTITUTE](../../source/tables/adempiere.ad_user_substitute.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADUSERSUB |
| ← referenced by | [ADEMPIERE.AD_VERIFYMIGRATION](../../source/tables/adempiere.ad_verifymigration.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADVERIFYMIGRATION |
| ← referenced by | [ADEMPIERE.AD_VERIFYMIGRATION](../../source/tables/adempiere.ad_verifymigration.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADVERIFYMIGRATION |
| ← referenced by | [ADEMPIERE.AD_WF_ACTIVITY](../../source/tables/adempiere.ad_wf_activity.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFACTIVITY |
| ← referenced by | [ADEMPIERE.AD_WF_ACTIVITYAPPROVER](../../source/tables/adempiere.ad_wf_activityapprover.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFACTIVITYAPPROVER |
| ← referenced by | [ADEMPIERE.AD_WF_EVENTAUDIT](../../source/tables/adempiere.ad_wf_eventaudit.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFEVENTAUDIT |
| ← referenced by | [ADEMPIERE.AD_WF_PROCESS](../../source/tables/adempiere.ad_wf_process.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFPROCESS |
| ← referenced by | [ADEMPIERE.AD_WF_RESPONSIBLE](../../source/tables/adempiere.ad_wf_responsible.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWFRESPONSIBLE |
| ← referenced by | [ADEMPIERE.AD_WIZARDPROCESS](../../source/tables/adempiere.ad_wizardprocess.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWIZARDPROCESS |
| ← referenced by | [ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION](../../source/tables/adempiere.ad_wlistbox_customization.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADWLISTBOXCUSTOMIZATION |
| ← referenced by | [ADEMPIERE.AD_WORKFLOWPROCESSOR](../../source/tables/adempiere.ad_workflowprocessor.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_ADWORKFLOWPROCESSOR |
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | AD_USER_ID → AD_USER_ID | ADUSER_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | AD_USER_ID → AD_USER_ID | ADUSER_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_DELIVERY](../../source/tables/adempiere.a_asset_delivery.md) | AD_USER_ID → AD_USER_ID | ADUSER_AASSETDELIVERY |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_TRL](../../source/tables/adempiere.a_asset_group_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_AASSETGROUPTRL |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP_TRL](../../source/tables/adempiere.a_asset_group_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_AASSETGROUPTRL |
| ← referenced by | [ADEMPIERE.A_REGISTRATION](../../source/tables/adempiere.a_registration.md) | AD_USER_ID → AD_USER_ID | ADUSER_AREGISTRATION |
| ← referenced by | [ADEMPIERE.B_BID](../../source/tables/adempiere.b_bid.md) | AD_USER_ID → AD_USER_ID | ADUSER_BBID |
| ← referenced by | [ADEMPIERE.B_BIDCOMMENT](../../source/tables/adempiere.b_bidcomment.md) | AD_USER_ID → AD_USER_ID | ADUSER_BIDCOMMENT |
| ← referenced by | [ADEMPIERE.B_BUYER](../../source/tables/adempiere.b_buyer.md) | AD_USER_ID → AD_USER_ID | ADUSER_BBUYER |
| ← referenced by | [ADEMPIERE.B_BUYERFUNDS](../../source/tables/adempiere.b_buyerfunds.md) | AD_USER_ID → AD_USER_ID | ADUSER_BBUYERFUNDS |
| ← referenced by | [ADEMPIERE.B_OFFER](../../source/tables/adempiere.b_offer.md) | AD_USER_ID → AD_USER_ID | ADUSER_BOFFER |
| ← referenced by | [ADEMPIERE.B_SELLER](../../source/tables/adempiere.b_seller.md) | AD_USER_ID → AD_USER_ID | ADUSER_BSELLER |
| ← referenced by | [ADEMPIERE.B_SELLERFUNDS](../../source/tables/adempiere.b_sellerfunds.md) | AD_USER_ID → AD_USER_ID | ADUSER_BSELLERFUNDS |
| ← referenced by | [ADEMPIERE.CM_CHATENTRY](../../source/tables/adempiere.cm_chatentry.md) | AD_USER_ID → AD_USER_ID | ADUSER_CMCHATENTRY |
| ← referenced by | [ADEMPIERE.CM_CHATTYPEUPDATE](../../source/tables/adempiere.cm_chattypeupdate.md) | AD_USER_ID → AD_USER_ID | ADUSER_CMCHATTYPEUPDATE |
| ← referenced by | [ADEMPIERE.CM_CHATUPDATE](../../source/tables/adempiere.cm_chatupdate.md) | AD_USER_ID → AD_USER_ID | ADUSER_CMCHATUPDATE |
| ← referenced by | [ADEMPIERE.C_ACCTPROCESSOR](../../source/tables/adempiere.c_acctprocessor.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_CACCTPROCESSOR |
| ← referenced by | [ADEMPIERE.C_ACTIVITY_TRL](../../source/tables/adempiere.c_activity_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CACTIVITYTRL |
| ← referenced by | [ADEMPIERE.C_ACTIVITY_TRL](../../source/tables/adempiere.c_activity_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CACTIVITYTRL |
| ← referenced by | [ADEMPIERE.C_ADDRESSTRANSACTION](../../source/tables/adempiere.c_addresstransaction.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CADDRESSTRANSACTION |
| ← referenced by | [ADEMPIERE.C_ADDRESSTRANSACTION](../../source/tables/adempiere.c_addresstransaction.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CADDRESSTRANSACTION |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATION](../../source/tables/adempiere.c_addressvalidation.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CADDRESSVALIDATION |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATION](../../source/tables/adempiere.c_addressvalidation.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CADDRESSVALIDATION |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../../source/tables/adempiere.c_addressvalidationcfg.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CADDRESSVALIDATIONCF |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../../source/tables/adempiere.c_addressvalidationcfg.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CADDRESSVALIDATIONCF |
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | SALESREP_ID → AD_USER_ID | ADUSERSALESREP_CBPARTNER |
| ← referenced by | [ADEMPIERE.C_BP_BANKACCOUNT](../../source/tables/adempiere.c_bp_bankaccount.md) | AD_USER_ID → AD_USER_ID | ADUSER_CBPBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_CAMPAIGN_TRL](../../source/tables/adempiere.c_campaign_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CCAMPAIGNTRL |
| ← referenced by | [ADEMPIERE.C_CAMPAIGN_TRL](../../source/tables/adempiere.c_campaign_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CCAMPAIGNTRL |
| ← referenced by | [ADEMPIERE.C_CONTACTACTIVITY](../../source/tables/adempiere.c_contactactivity.md) | AD_USER_ID → AD_USER_ID | ADUSER_CCONTACTACTIVITY |
| ← referenced by | [ADEMPIERE.C_CONTACTACTIVITY](../../source/tables/adempiere.c_contactactivity.md) | SALESREP_ID → AD_USER_ID | SALESREP_CCONTACTACTIVITY |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP](../../source/tables/adempiere.c_countrygroup.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CCOUNTRYGROUP |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP](../../source/tables/adempiere.c_countrygroup.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CCOUNTRYGROUP |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../../source/tables/adempiere.c_countrygroupcountry.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CCOUNTRYGROUPCOUNTRY |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../../source/tables/adempiere.c_countrygroupcountry.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CCOUNTRYGROUPCOUNTRY |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP_TRL](../../source/tables/adempiere.c_countrygroup_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CCOUNTRYGROUPTRL |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP_TRL](../../source/tables/adempiere.c_countrygroup_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CCOUNTRYGROUPTRL |
| ← referenced by | [ADEMPIERE.C_DOCBASEGROUP](../../source/tables/adempiere.c_docbasegroup.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CPERIODDOCGROUP |
| ← referenced by | [ADEMPIERE.C_DOCBASEGROUP](../../source/tables/adempiere.c_docbasegroup.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CPERIODDOCGROUP |
| ← referenced by | [ADEMPIERE.C_DOCBASEGROUPLINE](../../source/tables/adempiere.c_docbasegroupline.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CPERIODDOCGROUPLINE |
| ← referenced by | [ADEMPIERE.C_DOCBASEGROUPLINE](../../source/tables/adempiere.c_docbasegroupline.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CPERIODDOCGROUPLINE |
| ← referenced by | [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/tables/adempiere.c_dunningrunentry.md) | AD_USER_ID → AD_USER_ID | ADUSER_CDUNNINGRUNENTRY |
| ← referenced by | [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/tables/adempiere.c_dunningrunentry.md) | SALESREP_ID → AD_USER_ID | SALESREP_CDUNNINGRUNENTRY |
| ← referenced by | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | AD_USER_ID → AD_USER_ID | ADUSER_CINVOICE |
| ← referenced by | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | SALESREP_ID → AD_USER_ID | ADUSER_SR_CINVOICE |
| ← referenced by | [ADEMPIERE.C_INVOICEBATCH](../../source/tables/adempiere.c_invoicebatch.md) | SALESREP_ID → AD_USER_ID | ADUSER_CINVOICEBATCH |
| ← referenced by | [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md) | AD_USER_ID → AD_USER_ID | ADUSER_CINVOICEBATCHLINE |
| ← referenced by | [ADEMPIERE.C_JOBASSIGNMENT](../../source/tables/adempiere.c_jobassignment.md) | AD_USER_ID → AD_USER_ID | ADUSER_CJOBASSIGNMENT |
| ← referenced by | [ADEMPIERE.C_OPPORTUNITY](../../source/tables/adempiere.c_opportunity.md) | AD_USER_ID → AD_USER_ID | ADUSER_COPPORTUNITY |
| ← referenced by | [ADEMPIERE.C_OPPORTUNITY](../../source/tables/adempiere.c_opportunity.md) | SALESREP_ID → AD_USER_ID | SALESREP_COPPORTUNITY |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | BILL_USER_ID → AD_USER_ID | ADUSERBILL_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | AD_USER_ID → AD_USER_ID | ADUSER_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | SALESREP_ID → AD_USER_ID | ADUSER_SR_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | DROPSHIP_USER_ID → AD_USER_ID | DROPSHIPUSER_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDERSOURCE](../../source/tables/adempiere.c_ordersource.md) | CREATEDBY → AD_USER_ID | ADUSER1_CORDERSOURCE |
| ← referenced by | [ADEMPIERE.C_ORDERSOURCE](../../source/tables/adempiere.c_ordersource.md) | UPDATEDBY → AD_USER_ID | ADUSER2_CORDERSOURCE |
| ← referenced by | [ADEMPIERE.C_ORGASSIGNMENT](../../source/tables/adempiere.c_orgassignment.md) | AD_USER_ID → AD_USER_ID | ADUSER_CORGASSIGNMENT |
| ← referenced by | [ADEMPIERE.C_POS](../../source/tables/adempiere.c_pos.md) | SALESREP_ID → AD_USER_ID | ADUSER_CPOS |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | AD_USER_ID → AD_USER_ID | ADUSER_CPROJECT |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | SALESREP_ID → AD_USER_ID | ADUSER_SR_CPROJECT |
| ← referenced by | [ADEMPIERE.C_RECURRINGGROUP](../../source/tables/adempiere.c_recurringgroup.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CRECURRINGGROUP |
| ← referenced by | [ADEMPIERE.C_RECURRINGGROUP](../../source/tables/adempiere.c_recurringgroup.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CRECURRINGGROUP |
| ← referenced by | [ADEMPIERE.C_REGION_TRL](../../source/tables/adempiere.c_region_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CREGIONTRL |
| ← referenced by | [ADEMPIERE.C_REGION_TRL](../../source/tables/adempiere.c_region_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CREGIONTRL |
| ← referenced by | [ADEMPIERE.C_REVENUERECOG_SERVICE](../../source/tables/adempiere.c_revenuerecog_service.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CREVENUERECOGSERVICE |
| ← referenced by | [ADEMPIERE.C_REVENUERECOG_SERVICE](../../source/tables/adempiere.c_revenuerecog_service.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CREVENUERECOGSERVICE |
| ← referenced by | [ADEMPIERE.C_RFQ](../../source/tables/adempiere.c_rfq.md) | SALESREP_ID → AD_USER_ID | ADUSERSALESREP_CRFQ |
| ← referenced by | [ADEMPIERE.C_RFQ](../../source/tables/adempiere.c_rfq.md) | AD_USER_ID → AD_USER_ID | ADUSER_CRFQ |
| ← referenced by | [ADEMPIERE.C_RFQRESPONSE](../../source/tables/adempiere.c_rfqresponse.md) | AD_USER_ID → AD_USER_ID | ADUSER_CRFQRESPONSE |
| ← referenced by | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../../source/tables/adempiere.c_rfq_topicsubscriber.md) | AD_USER_ID → AD_USER_ID | ADUSER_ARFQTOPICSUBCR |
| ← referenced by | [ADEMPIERE.C_SALESREGION](../../source/tables/adempiere.c_salesregion.md) | SALESREP_ID → AD_USER_ID | SALESREP_CSALESREGION |
| ← referenced by | [ADEMPIERE.C_SALESREGION_TRL](../../source/tables/adempiere.c_salesregion_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CSALESREGIONTRL |
| ← referenced by | [ADEMPIERE.C_SALESREGION_TRL](../../source/tables/adempiere.c_salesregion_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CSALESREGIONTRL |
| ← referenced by | [ADEMPIERE.C_SALESSTAGE_TRL](../../source/tables/adempiere.c_salesstage_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CSALESSTAGETRL |
| ← referenced by | [ADEMPIERE.C_SALESSTAGE_TRL](../../source/tables/adempiere.c_salesstage_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CSALESSTAGETRL |
| ← referenced by | [ADEMPIERE.C_TAXPROVIDER](../../source/tables/adempiere.c_taxprovider.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_TAXPROVIDER](../../source/tables/adempiere.c_taxprovider.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_TAXPROVIDERCFG](../../source/tables/adempiere.c_taxprovidercfg.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_TAXPROVIDERCFG](../../source/tables/adempiere.c_taxprovidercfg.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADTAXPROVIDER |
| ← referenced by | [ADEMPIERE.C_USERREMUNERATION](../../source/tables/adempiere.c_userremuneration.md) | AD_USER_ID → AD_USER_ID | ADUSER_CUSERREMUNERATION |
| ← referenced by | [ADEMPIERE.DD_ORDER](../../source/tables/adempiere.dd_order.md) | AD_USER_ID → AD_USER_ID | ADUSER_DDORDER |
| ← referenced by | [ADEMPIERE.DD_ORDER](../../source/tables/adempiere.dd_order.md) | SALESREP_ID → AD_USER_ID | SALESREP_DDORDER |
| ← referenced by | [ADEMPIERE.GL_CATEGORY_TRL](../../source/tables/adempiere.gl_category_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_GLCATEGORYTRL |
| ← referenced by | [ADEMPIERE.GL_CATEGORY_TRL](../../source/tables/adempiere.gl_category_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_GLCATEGORYTRL |
| ← referenced by | [ADEMPIERE.HR_JOB](../../source/tables/adempiere.hr_job.md) | SUPERVISOR_ID → AD_USER_ID | SUPERVISOR_HRJOB |
| ← referenced by | [ADEMPIERE.MFA_REGISTEREDDEVICE](../../source/tables/adempiere.mfa_registereddevice.md) | AD_USER_ID → AD_USER_ID | ADUSER_MFAREGISTEREDDEVICE |
| ← referenced by | [ADEMPIERE.MFA_REGISTRATION](../../source/tables/adempiere.mfa_registration.md) | AD_USER_ID → AD_USER_ID | ADUSER_MFAREGISTRATION |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/tables/adempiere.m_attributeinstanceline.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MATTRIBUTEINSTANCELI |
| ← referenced by | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../source/tables/adempiere.m_attributeinstanceline.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MATTRIBUTEINSTANCELI |
| ← referenced by | [ADEMPIERE.M_FORECASTLINE](../../source/tables/adempiere.m_forecastline.md) | SALESREP_ID → AD_USER_ID | SALESREP_MFORECASTLINE |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | AD_USER_ID → AD_USER_ID | ADUSER_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | SALESREP_ID → AD_USER_ID | ADUSER_SR_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | DROPSHIP_USER_ID → AD_USER_ID | DROPSHIPUSER_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | RETURNUSER_ID → AD_USER_ID | RETURNUSER_MINOUT |
| ← referenced by | [ADEMPIERE.M_LOCATORTYPE](../../source/tables/adempiere.m_locatortype.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MLOCATORTYPE |
| ← referenced by | [ADEMPIERE.M_LOCATORTYPE](../../source/tables/adempiere.m_locatortype.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MLOCATORTYPE |
| ← referenced by | [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) | AD_USER_ID → AD_USER_ID | ADUSER_MMOVEMENT |
| ← referenced by | [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) | SALESREP_ID → AD_USER_ID | SALESREP_MMOVEMENT |
| ← referenced by | [ADEMPIERE.M_PRICELIST_TRL](../../source/tables/adempiere.m_pricelist_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MPRICELISTTRL |
| ← referenced by | [ADEMPIERE.M_PRICELIST_TRL](../../source/tables/adempiere.m_pricelist_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MPRICELISTTRL |
| ← referenced by | [ADEMPIERE.M_PRICELIST_VERSION_TRL](../../source/tables/adempiere.m_pricelist_version_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MPRICELISTVERSIONTRL |
| ← referenced by | [ADEMPIERE.M_PRICELIST_VERSION_TRL](../../source/tables/adempiere.m_pricelist_version_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MPRICELISTVERSIONTRL |
| ← referenced by | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | SALESREP_ID → AD_USER_ID | SALESREP_MPRODUCT |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_TRL](../../source/tables/adempiere.m_product_category_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MPRODUCTCATEGORYTRL |
| ← referenced by | [ADEMPIERE.M_PRODUCT_CATEGORY_TRL](../../source/tables/adempiere.m_product_category_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MPRODUCTCATEGORYTRL |
| ← referenced by | [ADEMPIERE.M_REQUISITION](../../source/tables/adempiere.m_requisition.md) | AD_USER_ID → AD_USER_ID | ADUSER_MREQUISITION |
| ← referenced by | [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md) | SALESREP_ID → AD_USER_ID | SALESREP_MRMA |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | AD_USER_ID → AD_USER_ID | ADUSER_MSHIPPINGTRANSACTION |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | RETURNUSER_ID → AD_USER_ID | RETURNUSER_MSHIPPINGTRANSACTIO |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | SALESREP_ID → AD_USER_ID | SALESREP_MSHIPPINGTRANSACTION |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADASHBOARDCONTENT |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../source/tables/adempiere.pa_dashboardcontent_access.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADASHBOARDCONTENTACCES |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../source/tables/adempiere.pa_dashboardcontent_access.md) | CREATEDBY → AD_USER_ID | CREATEDBY_PADASHBOARDCONTENTAC |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../source/tables/adempiere.pa_dashboardcontent_access.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_PADASHBOARDCONTENTAC |
| ← referenced by | [ADEMPIERE.PA_DASHBOARDPREFERENCE](../../source/tables/adempiere.pa_dashboardpreference.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADASHBOARDPREFERENCE |
| ← referenced by | [ADEMPIERE.PA_DOCUMENTSTATUS](../../source/tables/adempiere.pa_documentstatus.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADOCUMENTSTATUS |
| ← referenced by | [ADEMPIERE.PA_DOCUMENTSTATUSACCESS](../../source/tables/adempiere.pa_documentstatusaccess.md) | AD_USER_ID → AD_USER_ID | ADUSER_PADOCUMENTSTATUSACCESS |
| ← referenced by | [ADEMPIERE.PA_GOAL](../../source/tables/adempiere.pa_goal.md) | AD_USER_ID → AD_USER_ID | ADUSER_PAGOAL |
| ← referenced by | [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md) | AD_USER_ID → AD_USER_ID | ADUSER_PPCOSTCOLLECTOR |
| ← referenced by | [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md) | USER1_ID → AD_USER_ID | USER1_PPCOSTCOLLECTOR |
| ← referenced by | [ADEMPIERE.PP_COST_COLLECTOR](../../source/tables/adempiere.pp_cost_collector.md) | USER2_ID → AD_USER_ID | USER2_PPCOSTCOLLECTOR |
| ← referenced by | [ADEMPIERE.PP_MRP](../../source/tables/adempiere.pp_mrp.md) | PLANNER_ID → AD_USER_ID | PLANNER_PPMRP |
| ← referenced by | [ADEMPIERE.PP_ORDER](../../source/tables/adempiere.pp_order.md) | PLANNER_ID → AD_USER_ID | PLANNER_PPORDER |
| ← referenced by | [ADEMPIERE.PP_ORDER_BOMLINE](../../source/tables/adempiere.pp_order_bomline.md) | AD_USER_ID → AD_USER_ID | ADUSER_PPORDERBOMLINE |
| ← referenced by | [ADEMPIERE.PP_PRODUCT_PLANNING](../../source/tables/adempiere.pp_product_planning.md) | PLANNER_ID → AD_USER_ID | PLANNER_PPPRODUCTPLANNING |
| ← referenced by | [ADEMPIERE.R_CATEGORYUPDATES](../../source/tables/adempiere.r_categoryupdates.md) | AD_USER_ID → AD_USER_ID | ADUSER_RCATEGORYUPDATES |
| ← referenced by | [ADEMPIERE.R_CONTACTINTEREST](../../source/tables/adempiere.r_contactinterest.md) | AD_USER_ID → AD_USER_ID | ADUSER_RCONTACTINTEREST |
| ← referenced by | [ADEMPIERE.R_GROUPUPDATES](../../source/tables/adempiere.r_groupupdates.md) | AD_USER_ID → AD_USER_ID | ADUSER_RUSERUPDATES |
| ← referenced by | [ADEMPIERE.R_ISSUEUSER](../../source/tables/adempiere.r_issueuser.md) | AD_USER_ID → AD_USER_ID | ADUSER_RISSUEUSER |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | SALESREP_ID → AD_USER_ID | ADUSERSR_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | SALESREP_ID → AD_USER_ID | ADUSERSR_RREQUESTACTION |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUESTACTION |
| ← referenced by | [ADEMPIERE.R_REQUESTPROCESSOR](../../source/tables/adempiere.r_requestprocessor.md) | SUPERVISOR_ID → AD_USER_ID | ADUSER_RREQUESTPROCESSOR |
| ← referenced by | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE](../../source/tables/adempiere.r_requestprocessor_route.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUESTPROCESSORROUTE |
| ← referenced by | [ADEMPIERE.R_REQUESTTYPEUPDATES](../../source/tables/adempiere.r_requesttypeupdates.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUESTTYPEUPDATES |
| ← referenced by | [ADEMPIERE.R_REQUESTUPDATES](../../source/tables/adempiere.r_requestupdates.md) | AD_USER_ID → AD_USER_ID | ADUSER_RREQUESTUPDATES |
| ← referenced by | [ADEMPIERE.S_RESOURCE](../../source/tables/adempiere.s_resource.md) | AD_USER_ID → AD_USER_ID | ADUSER_SRESOURCE |
| ← referenced by | [ADEMPIERE.TESTUU](../../source/tables/adempiere.testuu.md) | CREATEDBY → AD_USER_ID | CREATEDBY_TESTUU |
| ← referenced by | [ADEMPIERE.TESTUU](../../source/tables/adempiere.testuu.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_TESTUU |
| ← referenced by | [ADEMPIERE.TESTUUDET](../../source/tables/adempiere.testuudet.md) | CREATEDBY → AD_USER_ID | CREATEDBY_TESTUUDET |
| ← referenced by | [ADEMPIERE.TESTUUDET](../../source/tables/adempiere.testuudet.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_TESTUUDET |
| ← referenced by | [ADEMPIERE.TESTUU_TRL](../../source/tables/adempiere.testuu_trl.md) | CREATEDBY → AD_USER_ID | CREATEDBY_TESTUUTRL |
| ← referenced by | [ADEMPIERE.TESTUU_TRL](../../source/tables/adempiere.testuu_trl.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_TESTUUTRL |
| ← referenced by | [ADEMPIERE.U_POSTERMINAL](../../source/tables/adempiere.u_posterminal.md) | SALESREP_ID → AD_USER_ID | SALESREP_UPOSTERMINAL |
| ← referenced by | [ADEMPIERE.W_ADVERTISEMENT](../../source/tables/adempiere.w_advertisement.md) | AD_USER_ID → AD_USER_ID | ADUSER_WADVERTISEMENT |
| ← referenced by | [ADEMPIERE.W_BASKET](../../source/tables/adempiere.w_basket.md) | AD_USER_ID → AD_USER_ID | ADUSER_WBASKET |
| ← referenced by | [ADEMPIERE.W_CLICK](../../source/tables/adempiere.w_click.md) | AD_USER_ID → AD_USER_ID | ADUSER_WCLICK |
| ← referenced by | [ADEMPIERE.W_COUNTER](../../source/tables/adempiere.w_counter.md) | AD_USER_ID → AD_USER_ID | ADUSER_WCOUNTER |
| ← referenced by | [ADEMPIERE.W_STORE](../../source/tables/adempiere.w_store.md) | SALESREP_ID → AD_USER_ID | SALESREP_WSTORE |

```mermaid
erDiagram
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 PASSWORD
    VARCHAR2 EMAIL
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    CHAR PROCESSING
    VARCHAR2 EMAILUSER
    VARCHAR2 EMAILUSERPW
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    VARCHAR2 TITLE
    VARCHAR2 COMMENTS
    VARCHAR2 PHONE
    VARCHAR2 PHONE2
    VARCHAR2 FAX
    DATE LASTCONTACT
    VARCHAR2 LASTRESULT
    DATE BIRTHDAY
    NUMBER AD_ORGTRX_ID FK
    VARCHAR2 EMAILVERIFY
    DATE EMAILVERIFYDATE
    CHAR NOTIFICATIONTYPE
    CHAR ISFULLBPACCESS
    NUMBER C_JOB_ID FK
    VARCHAR2 LDAPUSER
    CHAR CONNECTIONPROFILE
    VARCHAR2 VALUE
    VARCHAR2 USERPIN
    CHAR ISINPAYROLL
    VARCHAR2 AD_USER_UU
    CHAR ISMENUAUTOEXPAND
    VARCHAR2 SALT
    CHAR ISLOCKED
    DATE DATEACCOUNTLOCKED
    NUMBER FAILEDLOGINCOUNT
    DATE DATEPASSWORDCHANGED
    DATE DATELASTLOGIN
    CHAR ISNOPASSWORDRESET
    CHAR ISEXPIRED
    VARCHAR2 SECURITYQUESTION
    VARCHAR2 ANSWER
    CHAR ISSALESLEAD
    NUMBER C_LOCATION_ID FK
    VARCHAR2 LEADSOURCE
    VARCHAR2 LEADSTATUS
    VARCHAR2 LEADSOURCEDESCRIPTION
    VARCHAR2 LEADSTATUSDESCRIPTION
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    VARCHAR2 BPNAME
    NUMBER BP_LOCATION_ID FK
    CHAR ISADDMAILTEXTAUTOMATICALLY
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
    CHAR ISNOEXPIRE
    CHAR ISSUPPORTUSER
    CHAR ISBILLTO
    CHAR ISSHIPTO
    CHAR ISVENDORLEAD
    VARCHAR2 AUTHENTICATIONTYPE
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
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
  ADEMPIERE_C_CAMPAIGN {
    NUMBER C_CAMPAIGN_ID PK
    NUMBER C_CHANNEL_ID FK
  }
  ADEMPIERE_C_GREETING {
    NUMBER C_GREETING_ID PK
  }
  ADEMPIERE_C_JOB {
    NUMBER C_JOB_ID PK
    NUMBER C_JOBCATEGORY_ID FK
  }
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_AD_ALERTPROCESSOR {
    NUMBER AD_ALERTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_AD_ALERTRECIPIENT {
    NUMBER AD_ALERTRECIPIENT_ID PK
    NUMBER AD_ALERT_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
  }
  ADEMPIERE_AD_ATTACHMENTNOTE {
    NUMBER AD_ATTACHMENTNOTE_ID PK
    NUMBER AD_ATTACHMENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_AUTHORIZATIONACCOUNT {
    NUMBER AD_AUTHORIZATIONACCOUNT_ID PK
    NUMBER AD_AUTHORIZATIONCREDENTIAL_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_BROADCASTMESSAGE {
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_BROADCASTMESSAGE_ID PK
    NUMBER NOTIFICATION_CLIENT_ID FK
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
  ADEMPIERE_AD_COLOR_TRL {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_COLOR_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_CTXHELPSUGGESTION {
    NUMBER AD_CTXHELPSUGGESTION_ID PK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_USERCLIENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_FIELDSUGGESTION {
    NUMBER AD_FIELD_ID FK
    NUMBER AD_FIELDSUGGESTION_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_USERCLIENT_ID FK
    NUMBER AD_USER_ID FK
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
  ADEMPIERE_AD_LDAPACCESS {
    NUMBER AD_LDAPACCESS_ID PK
    NUMBER AD_LDAPPROCESSOR_ID FK
    NUMBER AD_USER_ID FK
    NUMBER R_INTERESTAREA_ID FK
  }
  ADEMPIERE_AD_LDAPPROCESSOR {
    NUMBER AD_LDAPPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
  }
  ADEMPIERE_AD_MODELGENERATORTEMPLATE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_MODELGENERATORTEMPLATE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_NOTE {
    NUMBER AD_NOTE_ID PK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WF_ACTIVITY_ID FK
    NUMBER AD_BROADCASTMESSAGE_ID FK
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
  ADEMPIERE_AD_PINSTANCE {
    NUMBER AD_PINSTANCE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_LANGUAGE_ID FK
    NUMBER AD_SESSION_ID FK
    NUMBER AD_TABLE_ID FK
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
  ADEMPIERE_AD_PRIVATE_ACCESS {
    NUMBER AD_USER_ID PK,FK
    NUMBER AD_TABLE_ID PK,FK
    NUMBER RECORD_ID PK
  }
  ADEMPIERE_AD_RECENTITEM {
    NUMBER AD_RECENTITEM_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_WINDOW_ID FK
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
  ADEMPIERE_AD_SCHEDULER {
    NUMBER AD_SCHEDULER_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_SCHEDULE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
  }
  ADEMPIERE_AD_SCHEDULERRECIPIENT {
    NUMBER AD_SCHEDULERRECIPIENT_ID PK
    NUMBER AD_SCHEDULER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_AUTHORIZATIONACCOUNT_ID FK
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
  ADEMPIERE_AD_TABLEVALRULE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_TAB_CUSTOMIZATION {
    NUMBER AD_TAB_CUSTOMIZATION_ID PK
    NUMBER AD_TAB_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_TREEBAR {
    NUMBER AD_TREE_ID PK,FK
    NUMBER AD_USER_ID PK,FK
    NUMBER NODE_ID PK
  }
  ADEMPIERE_AD_TREE_FAVORITE {
    NUMBER AD_TREE_FAVORITE_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_USERBPACCESS {
    NUMBER AD_USERBPACCESS_ID PK
    NUMBER AD_USER_ID FK
    NUMBER R_REQUESTTYPE_ID FK
  }
  ADEMPIERE_AD_USERDEF_INFO {
    NUMBER AD_USERDEF_INFO_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_USERDEF_PROC {
    NUMBER AD_USERDEF_PROC_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_PROCESS_ID FK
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
  ADEMPIERE_AD_USERDEF_WIN {
    NUMBER AD_USERDEF_WIN_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_WINDOW_ID FK
    VARCHAR2 AD_LANGUAGE FK
  }
  ADEMPIERE_AD_USERMAIL {
    NUMBER AD_USERMAIL_ID PK
    NUMBER AD_USER_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER W_MAILMSG_ID FK
  }
  ADEMPIERE_AD_USERPREFERENCE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_USERPREFERENCE_ID PK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_AD_USERQUERY {
    NUMBER AD_USERQUERY_ID PK
    NUMBER AD_USER_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_ROLE_ID FK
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
  ADEMPIERE_AD_USER_SUBSTITUTE {
    NUMBER AD_USER_SUBSTITUTE_ID PK
    NUMBER AD_USER_ID FK
    NUMBER SUBSTITUTE_ID FK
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
  ADEMPIERE_AD_WF_ACTIVITY {
    NUMBER AD_WF_ACTIVITY_ID PK
    NUMBER AD_WF_PROCESS_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_MESSAGE_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_AD_WF_ACTIVITYAPPROVER {
    NUMBER AD_WF_ACTIVITYAPPROVER_ID PK
    NUMBER AD_WF_ACTIVITY_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_WF_EVENTAUDIT {
    NUMBER AD_WF_EVENTAUDIT_ID PK
    NUMBER AD_WF_PROCESS_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_USER_ID FK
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
  ADEMPIERE_AD_WIZARDPROCESS {
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WIZARDPROCESS_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_WLISTBOX_CUSTOMIZATION {
    NUMBER AD_USER_ID FK
    NUMBER AD_WLISTBOX_CUSTOMIZATION_ID PK
  }
  ADEMPIERE_AD_WORKFLOWPROCESSOR {
    NUMBER AD_WORKFLOWPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_A_ASSET_CHANGE {
    NUMBER A_ASSET_CHANGE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER A_ASSET_RETIREMENT_ID FK
    NUMBER A_ASSET_ADDITION_ID FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
  }
  ADEMPIERE_A_ASSET_DELIVERY {
    NUMBER A_ASSET_DELIVERY_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_PRODUCTDOWNLOAD_ID FK
  }
  ADEMPIERE_A_ASSET_GROUP_TRL {
    NUMBER A_ASSET_GROUP_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_A_REGISTRATION {
    NUMBER A_REGISTRATION_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_B_BID {
    NUMBER B_BID_ID PK
    NUMBER B_TOPIC_ID FK
    NUMBER AD_USER_ID FK
    NUMBER B_BUYERFUNDS_ID FK
  }
  ADEMPIERE_B_BIDCOMMENT {
    NUMBER B_TOPIC_ID PK,FK
    NUMBER B_BIDCOMMENT_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_B_BUYER {
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_B_BUYERFUNDS {
    NUMBER B_BUYERFUNDS_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
  }
  ADEMPIERE_B_OFFER {
    NUMBER B_OFFER_ID PK
    NUMBER B_TOPIC_ID FK
    NUMBER AD_USER_ID FK
    NUMBER B_SELLERFUNDS_ID FK
  }
  ADEMPIERE_B_SELLER {
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_B_SELLERFUNDS {
    NUMBER B_SELLERFUNDS_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
  }
  ADEMPIERE_CM_CHATENTRY {
    NUMBER CM_CHATENTRY_ID PK
    NUMBER CM_CHAT_ID FK
    NUMBER CM_CHATENTRYPARENT_ID FK
    NUMBER CM_CHATENTRYGRANDPARENT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_CM_CHATTYPEUPDATE {
    NUMBER CM_CHATTYPE_ID PK,FK
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_CM_CHATUPDATE {
    NUMBER CM_CHAT_ID PK,FK
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_C_ACCTPROCESSOR {
    NUMBER C_ACCTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_SCHEDULE_ID FK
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
  ADEMPIERE_C_BP_BANKACCOUNT {
    NUMBER C_BP_BANKACCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BANK_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
  }
  ADEMPIERE_C_CAMPAIGN_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CAMPAIGN_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_CONTACTACTIVITY {
    NUMBER C_CONTACTACTIVITY_ID PK
    NUMBER SALESREP_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_OPPORTUNITY_ID FK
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
  ADEMPIERE_C_DUNNINGRUNENTRY {
    NUMBER C_DUNNINGRUNENTRY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_DUNNINGRUN_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_DUNNINGLEVEL_ID FK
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
  ADEMPIERE_C_INVOICEBATCH {
    NUMBER C_INVOICEBATCH_ID PK
    NUMBER SALESREP_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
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
  ADEMPIERE_C_JOBASSIGNMENT {
    NUMBER C_JOBASSIGNMENT_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_JOB_ID FK
  }
  ADEMPIERE_C_OPPORTUNITY {
    NUMBER C_OPPORTUNITY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_SALESSTAGE_ID FK
    NUMBER C_ORDER_ID FK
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
  ADEMPIERE_C_POS {
    NUMBER C_POS_ID PK
    NUMBER SALESREP_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_POSKEYLAYOUT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER OSK_KEYLAYOUT_ID FK
    NUMBER OSNP_KEYLAYOUT_ID FK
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
  ADEMPIERE_C_RFQ {
    NUMBER C_RFQ_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_RFQRESPONSE {
    NUMBER C_RFQRESPONSE_ID PK
    NUMBER C_RFQ_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER {
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_C_SALESREGION {
    NUMBER C_SALESREGION_ID PK
    NUMBER SALESREP_ID FK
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
  ADEMPIERE_C_USERREMUNERATION {
    NUMBER C_USERREMUNERATION_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_REMUNERATION_ID FK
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
  ADEMPIERE_GL_CATEGORY_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER GL_CATEGORY_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_HR_JOB {
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID PK
    NUMBER NEXT_JOB_ID FK
    NUMBER SUPERVISOR_ID FK
  }
  ADEMPIERE_MFA_REGISTEREDDEVICE {
    NUMBER MFA_REGISTEREDDEVICE_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_MFA_REGISTRATION {
    NUMBER MFA_REGISTRATION_ID PK
    NUMBER MFA_METHOD_ID FK
    NUMBER AD_USER_ID FK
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
  ADEMPIERE_M_FORECASTLINE {
    NUMBER M_FORECASTLINE_ID PK
    NUMBER M_FORECAST_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER SALESREP_ID FK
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
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER M_PRODUCT_CATEGORY_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_M_REQUISITION {
    NUMBER M_REQUISITION_ID PK
    NUMBER AD_USER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_M_RMA {
    NUMBER M_RMA_ID PK
    NUMBER INOUT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_RMATYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REF_RMA_ID FK
  }
  ADEMPIERE_M_SHIPPINGTRANSACTION {
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPINGTRANSACTION_ID PK
    NUMBER RETURNBPARTNER_ID FK
    NUMBER RETURNLOCATION_ID FK
    NUMBER RETURNUSER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER HOLDADDRESS_ID FK
  }
  ADEMPIERE_PA_DASHBOARDCONTENT {
    NUMBER PA_DASHBOARDCONTENT_ID PK
    NUMBER AD_WINDOW_ID FK
    NUMBER PA_GOAL_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER AD_STATUSLINE_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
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
  ADEMPIERE_PA_DASHBOARDPREFERENCE {
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER PA_DASHBOARDPREFERENCE_ID PK
  }
  ADEMPIERE_PA_DOCUMENTSTATUS {
    NUMBER PA_DOCUMENTSTATUS_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER NAME_PRINTCOLOR_ID FK
    NUMBER NAME_PRINTFONT_ID FK
    NUMBER NUMBER_PRINTCOLOR_ID FK
    NUMBER NUMBER_PRINTFONT_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS {
    NUMBER PA_DOCUMENTSTATUSACCESS_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER PA_DOCUMENTSTATUS_ID FK
  }
  ADEMPIERE_PA_GOAL {
    NUMBER PA_GOAL_ID PK
    NUMBER AD_USER_ID FK
    NUMBER PA_COLORSCHEMA_ID FK
    NUMBER PA_GOALPARENT_ID FK
    NUMBER PA_MEASURE_ID FK
    NUMBER AD_ROLE_ID FK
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
  ADEMPIERE_PP_MRP {
    NUMBER C_BPARTNER_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_FORECAST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_MRP_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER DD_ORDERLINE_ID FK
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
  ADEMPIERE_PP_ORDER_BOMLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_ORDER_BOMLINE_ID PK
    NUMBER PP_ORDER_BOM_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_PP_PRODUCT_PLANNING {
    NUMBER AD_WORKFLOW_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PP_PRODUCT_PLANNING_ID PK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_NETWORKDISTRIBUTION_ID FK
  }
  ADEMPIERE_R_CATEGORYUPDATES {
    NUMBER AD_USER_ID PK,FK
    NUMBER R_CATEGORY_ID PK,FK
  }
  ADEMPIERE_R_CONTACTINTEREST {
    NUMBER R_INTERESTAREA_ID PK,FK
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_R_GROUPUPDATES {
    NUMBER AD_USER_ID PK,FK
    NUMBER R_GROUP_ID PK,FK
  }
  ADEMPIERE_R_ISSUEUSER {
    NUMBER R_ISSUEUSER_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_R_REQUEST {
    NUMBER R_REQUEST_ID PK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER R_REQUESTRELATED_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER R_STANDARDRESPONSE_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_INVOICEREQUEST_ID FK
    NUMBER M_CHANGEREQUEST_ID FK
    NUMBER M_FIXCHANGENOTICE_ID FK
  }
  ADEMPIERE_R_REQUESTACTION {
    NUMBER R_REQUESTACTION_ID PK
    NUMBER R_REQUEST_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
  }
  ADEMPIERE_R_REQUESTPROCESSOR {
    NUMBER R_REQUESTPROCESSOR_ID PK
    NUMBER SUPERVISOR_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER AD_SCHEDULE_ID FK
  }
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE {
    NUMBER R_REQUESTPROCESSOR_ROUTE_ID PK
    NUMBER R_REQUESTPROCESSOR_ID FK
    NUMBER AD_USER_ID FK
    NUMBER R_REQUESTTYPE_ID FK
  }
  ADEMPIERE_R_REQUESTTYPEUPDATES {
    NUMBER AD_USER_ID PK,FK
    NUMBER R_REQUESTTYPE_ID PK,FK
  }
  ADEMPIERE_R_REQUESTUPDATES {
    NUMBER AD_USER_ID PK,FK
    NUMBER R_REQUEST_ID PK,FK
  }
  ADEMPIERE_S_RESOURCE {
    NUMBER S_RESOURCE_ID PK
    NUMBER S_RESOURCETYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_USER_ID FK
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
  ADEMPIERE_U_POSTERMINAL {
    NUMBER CARD_BANKACCOUNT_ID FK
    NUMBER CARDTRANSFERBANKACCOUNT_ID FK
    NUMBER CARDTRANSFERCASHBOOK_ID FK
    NUMBER CASHTRANSFERBANKACCOUNT_ID FK
    NUMBER CASHTRANSFERCASHBOOK_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_CASHBPARTNER_ID FK
    NUMBER CHECK_BANKACCOUNT_ID FK
    NUMBER CHECKTRANSFERBANKACCOUNT_ID FK
    NUMBER CHECKTRANSFERCASHBOOK_ID FK
    NUMBER C_TEMPLATEBPARTNER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER SALESREP_ID FK
    NUMBER SO_PRICELIST_ID FK
    NUMBER U_POSTERMINAL_ID PK
  }
  ADEMPIERE_W_ADVERTISEMENT {
    NUMBER W_ADVERTISEMENT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER W_COUNTERCOUNT_ID FK
  }
  ADEMPIERE_W_BASKET {
    NUMBER W_BASKET_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_CLICK {
    NUMBER W_CLICK_ID PK
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_COUNTER {
    NUMBER W_COUNTER_ID PK
    NUMBER W_COUNTERCOUNT_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_STORE {
    NUMBER W_STORE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "BP_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_GREETING : "C_GREETING_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_R_MAILTEXT : "R_DEFAULTMAILTEXT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_ADDRESSVALIDATION : "C_ADDRESSVALIDATION_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_ORG : "AD_ORGBP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_GREETING : "C_GREETING_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_IMAGE : "LOGO_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--o| ADEMPIERE_C_SALESREGION : "C_SALESREGION_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ALERTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ALERTRECIPIENT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_ALERTRECIPIENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_ATTACHMENTNOTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_AUTHORIZATIONACCOUNT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE }o--o| ADEMPIERE_AD_CLIENT : "NOTIFICATION_CLIENT_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_BROADCASTMESSAGE : "AD_BROADCASTMESSAGE_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_BROADCASTMESSAGE_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_CHART_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_COLOR_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CLIENT : "AD_USERCLIENT_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_FIELDSUGGESTION }o--|| ADEMPIERE_AD_CLIENT : "AD_USERCLIENT_ID"
  ADEMPIERE_AD_FIELDSUGGESTION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_IMPORTTEMPLATE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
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
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_LABELCATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_LABEL_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_LDAPACCESS }o--|| ADEMPIERE_AD_LDAPPROCESSOR : "AD_LDAPPROCESSOR_ID"
  ADEMPIERE_AD_LDAPACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_LDAPPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_MODELGENERATORTEMPLATE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_BROADCASTMESSAGE : "AD_BROADCASTMESSAGE_ID"
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_NOTE }o--o| ADEMPIERE_AD_WF_ACTIVITY : "AD_WF_ACTIVITY_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_ORG : "PARENT_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_ORGINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGO_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_PASSWORD_HISTORY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_PINSTANCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_POSTIT }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_PREFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PREFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PREFERENCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_PRINTCOLOR_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_PRIVATE_ACCESS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_RECENTITEM }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_RECENTITEM }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_REPORTVIEW_COLUMN }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ROLE }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_SCHEDULER }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_SCHEDULER }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_AD_SCHEDULERRECIPIENT }o--o| ADEMPIERE_AD_AUTHORIZATIONACCOUNT : "AD_AUTHORIZATIONACCOUNT_ID"
  ADEMPIERE_AD_SCHEDULERRECIPIENT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_SCHEDULERRECIPIENT }o--|| ADEMPIERE_AD_SCHEDULER : "AD_SCHEDULER_ID"
  ADEMPIERE_AD_SCHEDULERRECIPIENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_STATUSLINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_STATUSLINE : "AD_STATUSLINE_ID"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_STATUSLINEUSEDIN }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_TABLEVALRULE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_TAB_CUSTOMIZATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_TREEBAR }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_TREE_FAVORITE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERBPACCESS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_INFO }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERDEF_PROC }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_PROC }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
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
  ADEMPIERE_AD_USERDEF_WIN }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERDEF_WIN }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERMAIL }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERMAIL }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_USERPREFERENCE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_USERQUERY }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USERQUERY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER_ORGACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER_ORGACCESS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER_ROLES }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER_SUBSTITUTE }o--|| ADEMPIERE_AD_USER : "SUBSTITUTE_ID"
  ADEMPIERE_AD_USER_SUBSTITUTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_PINSTANCE : "AD_PINSTANCE_ID"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_VERIFYMIGRATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_WF_ACTIVITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_ACTIVITY }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_ACTIVITY }o--o| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_ACTIVITYAPPROVER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_ACTIVITYAPPROVER }o--|| ADEMPIERE_AD_WF_ACTIVITY : "AD_WF_ACTIVITY_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_EVENTAUDIT }o--|| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_PROCESS : "AD_WF_PROCESS_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_WF_RESPONSIBLE : "AD_WF_RESPONSIBLE_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_PROCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_WF_RESPONSIBLE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WIZARDPROCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WLISTBOX_CUSTOMIZATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_WORKFLOWPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "LEASE_BPARTNER_ID"
  ADEMPIERE_A_ASSET }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_A_ASSET_DELIVERY }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_DELIVERY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_A_ASSET_GROUP_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_B_BID }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_BID }o--|| ADEMPIERE_B_BUYERFUNDS : "B_BUYERFUNDS_ID"
  ADEMPIERE_B_BID }o--|| ADEMPIERE_B_BUYER : "AD_USER_ID"
  ADEMPIERE_B_BIDCOMMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_BUYER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_BUYERFUNDS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_BUYERFUNDS }o--|| ADEMPIERE_B_BUYER : "AD_USER_ID"
  ADEMPIERE_B_BUYERFUNDS }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_SELLERFUNDS : "B_SELLERFUNDS_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_SELLER : "AD_USER_ID"
  ADEMPIERE_B_SELLER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_SELLERFUNDS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_SELLERFUNDS }o--|| ADEMPIERE_B_SELLER : "AD_USER_ID"
  ADEMPIERE_B_SELLERFUNDS }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_CM_CHATENTRY : "CM_CHATENTRYGRANDPARENT_ID"
  ADEMPIERE_CM_CHATENTRY }o--o| ADEMPIERE_CM_CHATENTRY : "CM_CHATENTRYPARENT_ID"
  ADEMPIERE_CM_CHATTYPEUPDATE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_CM_CHATUPDATE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_ACCTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_C_ACTIVITY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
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
  ADEMPIERE_C_BP_BANKACCOUNT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_BP_BANKACCOUNT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_CAMPAIGN_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_CONTACTACTIVITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_CONTACTACTIVITY }o--o| ADEMPIERE_C_OPPORTUNITY : "C_OPPORTUNITY_ID"
  ADEMPIERE_C_CONTACTACTIVITY }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--o| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_DOCBASEGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_C_DOCBASEGROUP : "C_DOCBASEGROUP_ID"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_DOCBASEGROUPLINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REF_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "RELATEDINVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REVERSAL_ID"
  ADEMPIERE_C_INVOICEBATCH }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_INVOICEBATCH : "C_INVOICEBATCH_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_JOBASSIGNMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_JOBASSIGNMENT }o--|| ADEMPIERE_C_JOB : "C_JOB_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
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
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_OPPORTUNITY : "C_OPPORTUNITY_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_POS : "C_POS_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDERSOURCE : "C_ORDERSOURCE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "DROPSHIP_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_ORGASSIGNMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORGASSIGNMENT }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_POS }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_POS }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERCASHTRX_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_RECURRINGGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_REGION_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_REVENUERECOG_SERVICE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_RFQ }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQRESPONSE }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--|| ADEMPIERE_C_RFQ : "C_RFQ_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_SALESREGION }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_C_SALESREGION : "C_SALESREGION_ID"
  ADEMPIERE_C_SALESREGION_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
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
  ADEMPIERE_C_USERREMUNERATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_GL_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_HR_JOB : "NEXT_JOB_ID"
  ADEMPIERE_HR_JOB }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_MFA_REGISTEREDDEVICE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_MFA_REGISTRATION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_FORECASTLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_FORECASTLINE }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "DROPSHIP_LOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_INOUT : "REF_INOUT_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER : "RETURNBPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "RETURNLOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "RETURNUSER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_INOUT : "REVERSAL_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_MOVEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_DD_ORDER : "DD_ORDER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_MOVEMENT : "REVERSAL_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_PRICELIST_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_PRICELIST_VERSION_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_PRODUCT_CATEGORY_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_M_REQUISITION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_RMA }o--|| ADEMPIERE_M_INOUT : "INOUT_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_M_RMA : "REF_RMA_ID"
  ADEMPIERE_M_RMA }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "BILL_LOCATION_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "HOLDADDRESS_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER : "RETURNBPARTNER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "RETURNLOCATION_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_AD_USER : "RETURNUSER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_STATUSLINE : "AD_STATUSLINE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT }o--o| ADEMPIERE_PA_GOAL : "PA_GOAL_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
  ADEMPIERE_PA_DASHBOARDCONTENT_ACCESS }o--o| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_PA_DASHBOARDPREFERENCE }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DASHBOARDPREFERENCE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DASHBOARDPREFERENCE }o--|| ADEMPIERE_PA_DASHBOARDCONTENT : "PA_DASHBOARDCONTENT_ID"
  ADEMPIERE_PA_DOCUMENTSTATUS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DOCUMENTSTATUS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DOCUMENTSTATUS }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_DOCUMENTSTATUSACCESS }o--o| ADEMPIERE_PA_DOCUMENTSTATUS : "PA_DOCUMENTSTATUS_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_PA_GOAL : "PA_GOALPARENT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_PP_ORDER_BOMLINE : "PP_ORDER_BOMLINE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_PP_COST_COLLECTOR : "REVERSAL_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--|| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "USER1_ID"
  ADEMPIERE_PP_COST_COLLECTOR }o--o| ADEMPIERE_AD_USER : "USER2_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_DD_ORDER : "DD_ORDER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_FORECASTLINE : "M_FORECASTLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_REQUISITION : "M_REQUISITION_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_PP_ORDER_BOMLINE : "PP_ORDER_BOMLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_ORDER }o--|| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_ORDER_BOMLINE }o--|| ADEMPIERE_PP_ORDER : "PP_ORDER_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--o| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
  ADEMPIERE_R_CATEGORYUPDATES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_CONTACTINTEREST }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_GROUPUPDATES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_ISSUEUSER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_R_REQUEST }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_CAMPAIGN : "C_CAMPAIGN_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_INVOICE : "C_INVOICEREQUEST_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCTSPENT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_R_REQUESTACTION }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_R_REQUESTPROCESSOR }o--|| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTPROCESSOR_ROUTE }o--|| ADEMPIERE_R_REQUESTPROCESSOR : "R_REQUESTPROCESSOR_ID"
  ADEMPIERE_R_REQUESTTYPEUPDATES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTUPDATES }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTUPDATES }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_S_RESOURCE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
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
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_TESTUU : "TESTUU_UU"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_U_POSTERMINAL }o--|| ADEMPIERE_C_BPARTNER : "C_CASHBPARTNER_ID"
  ADEMPIERE_U_POSTERMINAL }o--o| ADEMPIERE_C_BPARTNER : "C_TEMPLATEBPARTNER_ID"
  ADEMPIERE_U_POSTERMINAL }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_BASKET }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_BASKET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_CLICK }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_COUNTER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_STORE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_W_STORE }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USER` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 9 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_USER](../../target/silver/tables/adempiere__ad_user.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USER_ID` | `ADEMPIERE__AD_USER.AD_USER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_USER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USER.DESCRIPTION` |  |  |
| `PASSWORD` | `ADEMPIERE__AD_USER.PASSWORD` |  |  |
| `EMAIL` | `ADEMPIERE__AD_USER.EMAIL` |  |  |
| `SUPERVISOR_ID` | `ADEMPIERE__AD_USER.SUPERVISOR_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__AD_USER.C_BPARTNER_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__AD_USER.PROCESSING` |  |  |
| `EMAILUSER` | `ADEMPIERE__AD_USER.EMAILUSER` |  |  |
| `EMAILUSERPW` | `ADEMPIERE__AD_USER.EMAILUSERPW` |  |  |
| `C_BPARTNER_LOCATION_ID` | `ADEMPIERE__AD_USER.C_BPARTNER_LOCATION_ID` |  |  |
| `C_GREETING_ID` | `ADEMPIERE__AD_USER.C_GREETING_ID` |  |  |
| `TITLE` | `ADEMPIERE__AD_USER.TITLE` |  |  |
| `COMMENTS` | `ADEMPIERE__AD_USER.COMMENTS` |  |  |
| `PHONE` | `ADEMPIERE__AD_USER.PHONE` |  |  |
| `PHONE2` | `ADEMPIERE__AD_USER.PHONE2` |  |  |
| `FAX` | `ADEMPIERE__AD_USER.FAX` |  |  |
| `LASTCONTACT` | `ADEMPIERE__AD_USER.LASTCONTACT` |  |  |
| `LASTRESULT` | `ADEMPIERE__AD_USER.LASTRESULT` |  |  |
| `BIRTHDAY` | `ADEMPIERE__AD_USER.BIRTHDAY` |  |  |
| `AD_ORGTRX_ID` | `ADEMPIERE__AD_USER.AD_ORGTRX_ID` |  |  |
| `EMAILVERIFY` | `ADEMPIERE__AD_USER.EMAILVERIFY` |  |  |
| `EMAILVERIFYDATE` | `ADEMPIERE__AD_USER.EMAILVERIFYDATE` |  |  |
| `NOTIFICATIONTYPE` | `ADEMPIERE__AD_USER.NOTIFICATIONTYPE` |  |  |
| `ISFULLBPACCESS` | `ADEMPIERE__AD_USER.ISFULLBPACCESS` |  |  |
| `C_JOB_ID` | `ADEMPIERE__AD_USER.C_JOB_ID` |  |  |
| `LDAPUSER` | `ADEMPIERE__AD_USER.LDAPUSER` |  |  |
| `CONNECTIONPROFILE` | `ADEMPIERE__AD_USER.CONNECTIONPROFILE` |  |  |
| `VALUE` | `ADEMPIERE__AD_USER.VALUE` |  |  |
| `USERPIN` | `ADEMPIERE__AD_USER.USERPIN` |  |  |
| `ISINPAYROLL` | `ADEMPIERE__AD_USER.ISINPAYROLL` |  |  |
| `AD_USER_UU` | `ADEMPIERE__AD_USER.AD_USER_UU` |  |  |
| `ISMENUAUTOEXPAND` | `ADEMPIERE__AD_USER.ISMENUAUTOEXPAND` |  |  |
| `SALT` | `ADEMPIERE__AD_USER.SALT` |  |  |
| `ISLOCKED` | `ADEMPIERE__AD_USER.ISLOCKED` |  |  |
| `DATEACCOUNTLOCKED` | `ADEMPIERE__AD_USER.DATEACCOUNTLOCKED` |  |  |
| `FAILEDLOGINCOUNT` | `ADEMPIERE__AD_USER.FAILEDLOGINCOUNT` |  |  |
| `DATEPASSWORDCHANGED` | `ADEMPIERE__AD_USER.DATEPASSWORDCHANGED` |  |  |
| `DATELASTLOGIN` | `ADEMPIERE__AD_USER.DATELASTLOGIN` |  |  |
| `ISNOPASSWORDRESET` | `ADEMPIERE__AD_USER.ISNOPASSWORDRESET` |  |  |
| `ISEXPIRED` | `ADEMPIERE__AD_USER.ISEXPIRED` |  |  |
| `SECURITYQUESTION` | `ADEMPIERE__AD_USER.SECURITYQUESTION` |  |  |
| `ANSWER` | `ADEMPIERE__AD_USER.ANSWER` |  |  |
| `ISSALESLEAD` | `ADEMPIERE__AD_USER.ISSALESLEAD` |  |  |
| `C_LOCATION_ID` | `ADEMPIERE__AD_USER.C_LOCATION_ID` |  |  |
| `LEADSOURCE` | `ADEMPIERE__AD_USER.LEADSOURCE` |  |  |
| `LEADSTATUS` | `ADEMPIERE__AD_USER.LEADSTATUS` |  |  |
| `LEADSOURCEDESCRIPTION` | `ADEMPIERE__AD_USER.LEADSOURCEDESCRIPTION` |  |  |
| `LEADSTATUSDESCRIPTION` | `ADEMPIERE__AD_USER.LEADSTATUSDESCRIPTION` |  |  |
| `C_CAMPAIGN_ID` | `ADEMPIERE__AD_USER.C_CAMPAIGN_ID` |  |  |
| `SALESREP_ID` | `ADEMPIERE__AD_USER.SALESREP_ID` |  |  |
| `BPNAME` | `ADEMPIERE__AD_USER.BPNAME` |  |  |
| `BP_LOCATION_ID` | `ADEMPIERE__AD_USER.BP_LOCATION_ID` |  |  |
| `ISADDMAILTEXTAUTOMATICALLY` | `ADEMPIERE__AD_USER.ISADDMAILTEXTAUTOMATICALLY` |  |  |
| `R_DEFAULTMAILTEXT_ID` | `ADEMPIERE__AD_USER.R_DEFAULTMAILTEXT_ID` |  |  |
| `AD_IMAGE_ID` | `ADEMPIERE__AD_USER.AD_IMAGE_ID` |  |  |
| `ISNOEXPIRE` | `ADEMPIERE__AD_USER.ISNOEXPIRE` |  |  |
| `ISSUPPORTUSER` | `ADEMPIERE__AD_USER.ISSUPPORTUSER` |  |  |
| `ISBILLTO` | `ADEMPIERE__AD_USER.ISBILLTO` |  |  |
| `ISSHIPTO` | `ADEMPIERE__AD_USER.ISSHIPTO` |  |  |
| `ISVENDORLEAD` | `ADEMPIERE__AD_USER.ISVENDORLEAD` |  |  |
| `AUTHENTICATIONTYPE` | `ADEMPIERE__AD_USER.AUTHENTICATIONTYPE` |  |  |
