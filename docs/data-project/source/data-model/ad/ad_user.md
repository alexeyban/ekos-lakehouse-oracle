---
title: "AD_USER"
order: 211
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.338c15
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_User`, access level 7 - System - Client - Org.

## Columns

69 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_user_id` | User/Contact | numeric(10,0) | PK | yes |  | User within the system - Internal or Business Partner Contact |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `password` |  | character varying(1024) |  |  |  | ⚠️ may hold personal data (credential) |
| `email` | EMail Address | character varying(60) |  |  |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `supervisor_id` | Supervisor | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Supervisor for this user/organization - used for escalation and approval |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `emailuser` | EMail User ID | character varying(60) |  |  |  | User Name (ID) in the Mail System; ⚠️ may hold personal data (email) |
| `emailuserpw` | EMail User Password | character varying(255) |  |  |  | Password of your email user id; ⚠️ may hold personal data (email) |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  | Identifies the (ship to) address for this Business Partner |
| `c_greeting_id` | Greeting | numeric(10,0) | → [C_GREETING](../../../source/data-model/c/c_greeting.md) |  |  | Greeting to print on correspondence |
| `title` | Title | character varying(40) |  |  |  | Name this entity is referred to as |
| `comments` | Comments | character varying(2000) |  |  |  | Comments or additional information |
| `phone` | Phone | character varying(40) |  |  |  | Identifies a telephone number; ⚠️ may hold personal data (phone) |
| `phone2` | 2nd Phone | character varying(40) |  |  |  | Identifies an alternate telephone number.; ⚠️ may hold personal data (phone) |
| `fax` | Fax | character varying(40) |  |  |  | Facsimile number |
| `lastcontact` | Last Contact | timestamp without time zone |  |  |  | Date this individual was last contacted |
| `lastresult` | Last Result | character varying(255) |  |  |  | Result of last contact |
| `birthday` | Birthday | timestamp without time zone |  |  |  | Birthday or Anniversary day; ⚠️ may hold personal data (date of birth) |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `emailverify` | Verification Info | character varying(40) |  |  |  | Verification information of EMail Address; ⚠️ may hold personal data (email) |
| `emailverifydate` | EMail Verify | timestamp without time zone |  |  |  | Date Email was verified; ⚠️ may hold personal data (email) |
| `notificationtype` | Notification Type | character(1) |  | yes | `B` EMail+Notice, `E` EMail, `N` Notice, [1 more](#codes) | Type of Notifications; default `'X'::bpchar` |
| `isfullbpaccess` | Full BP Access | character(1) |  | yes | `Y` yes, `N` no | The user/contact has full access to Business Partner information and resources; default `'Y'::bpchar` |
| `c_job_id` | Position | numeric(10,0) | → [C_JOB](../../../source/data-model/c/c_job.md) |  |  | Job Position |
| `ldapuser` | LDAP User Name | character varying(60) |  |  |  | User Name used for authorization via LDAP (directory) services |
| `connectionprofile` |  | character(1) |  |  |  |  |
| `value` | Search Key | character varying(40) |  |  |  | Search key for the record in the format required - must be unique |
| `userpin` | User PIN | character varying(20) |  |  |  | User PIN |
| `isinpayroll` | Is In Payroll | character(1) |  | yes | `Y` yes, `N` no | Defined if any User Contact will be used for Calculate Payroll; default `'N'::bpchar` |
| `ad_user_uu` | AD_User_UU | character varying(36) |  |  |  | AD_User_UU; default `NULL::character varying` |
| `ismenuautoexpand` | Auto expand menu | character(1) |  |  | `N` No, `Y` Yes | If ticked, the menu is automatically expanded |
| `salt` | Salt | character varying(16) |  |  |  | Random data added to improve password hash effectiveness; default `NULL::character varying` |
| `islocked` | Locked | character(1) |  | yes | `Y` yes, `N` no | Locked; default `'N'::bpchar` |
| `dateaccountlocked` | Date Account Locked | timestamp without time zone |  |  |  | Date Account Locked |
| `failedlogincount` | Failed Login Count | numeric(10,0) |  | yes |  | Failed Login Count; default `(0)::numeric` |
| `datepasswordchanged` | Date Password Changed | timestamp without time zone |  |  |  | Date Password Changed; ⚠️ may hold personal data (credential) |
| `datelastlogin` | Date Last Login | timestamp without time zone |  |  |  | Date Last Login |
| `isnopasswordreset` | No Password Reset | character(1) |  | yes | `Y` yes, `N` no | No Password Reset; named like personal data (credential) but a yes/no flag; default `'N'::bpchar` |
| `isexpired` | Expired | character(1) |  | yes | `Y` yes, `N` no | Expired; default `'N'::bpchar` |
| `securityquestion` | Security Question | character varying(1024) |  |  |  | Security Question |
| `answer` | Answer | character varying(1024) |  |  |  | Answer; default `NULL::character varying` |
| `issaleslead` | Sales Lead | character(1) |  | yes | `Y` yes, `N` no | This contact is a sales lead; default `'N'::bpchar` |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) (code) |  |  | Location or Address; default `NULL::numeric` |
| `leadsource` | Lead Source | character varying(10) |  |  | `CC` Cold Call, `CN` Conference, `EC` Existing Customer, [6 more](#codes) | The source of this lead/opportunity; default `NULL::character varying` |
| `leadstatus` | Lead Status | character varying(10) |  |  | `C` Converted, `E` Expired, `N` New, [2 more](#codes) | The status of this lead/opportunity in the sales cycle; default `NULL::character varying` |
| `leadsourcedescription` | Lead Source Description | character varying(255) |  |  |  | Additional information on the source of this lead/opportunity; default `NULL::character varying` |
| `leadstatusdescription` | Lead Status Description | character varying(255) |  |  |  | Additional information on the status of this lead/opportunity; default `NULL::character varying` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign; default `NULL::numeric` |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent; default `NULL::numeric` |
| `bpname` | BP Name | character varying(60) |  |  |  | BP Name; default `NULL::character varying` |
| `bp_location_id` | BP Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Address of the Business Partner; default `NULL::numeric` |
| `isaddmailtextautomatically` | Add Mail Text Automatically | character(1) |  | yes | `Y` yes, `N` no | The selected mail template will be automatically inserted when creating an email; default `'N'::bpchar` |
| `r_defaultmailtext_id` | Default mail template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  | Default mail template; default `NULL::numeric` |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Image or Icon; default `NULL::numeric` |
| `isnoexpire` | No Expire | character(1) |  | yes | `Y` yes, `N` no | No Expire; default `'N'::bpchar` |
| `issupportuser` | Support User | character(1) |  | yes | `Y` yes, `N` no | Support User; default `'N'::bpchar` |
| `isbillto` | Invoice Address | character(1) |  | yes | `Y` yes, `N` no | Business Partner Invoice/Bill Address; default `'N'::bpchar` |
| `isshipto` | Ship Address | character(1) |  | yes | `Y` yes, `N` no | Business Partner Shipment Address; default `'N'::bpchar` |
| `isvendorlead` | Vendor Lead | character(1) |  | yes | `Y` yes, `N` no | This contact is a vendor lead; default `'N'::bpchar` |
| `authenticationtype` | Authentication Type | character varying(10) |  |  | `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only | Authentication Type; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_user.ad_user_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isaddmailtextautomatically_check` | `isaddmailtextautomatically = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isbillto_check` | `isbillto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isexpired_check` | `isexpired = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isinpayroll_check` | `isinpayroll = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_islocked_check` | `islocked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_ismenuautoexpand_check` | `ismenuautoexpand = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isnoexpire_check` | `isnoexpire = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isnopasswordreset_check` | `isnopasswordreset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_issaleslead_check` | `issaleslead = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isshipto_check` | `isshipto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_issupportuser_check` | `issupportuser = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_user.ad_user_isvendorlead_check` | `isvendorlead = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_user.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_user.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_user.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | ad_user.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | ad_user.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | ad_user.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_GREETING](../../../source/data-model/c/c_greeting.md) | ad_user.c_greeting_id → c_greeting.c_greeting_id | NO ACTION |
| [C_JOB](../../../source/data-model/c/c_job.md) | ad_user.c_job_id → c_job.c_job_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | ad_user.bp_location_id → c_location.c_location_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | ad_user.r_defaultmailtext_id → r_mailtext.r_mailtext_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ALERTPROCESSOR](../../../source/data-model/ad/ad_alertprocessor.md) | ad_alertprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [AD_ALERTRECIPIENT](../../../source/data-model/ad/ad_alertrecipient.md) | ad_alertrecipient.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_ATTACHMENTNOTE](../../../source/data-model/ad/ad_attachmentnote.md) | ad_attachmentnote.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_AUTHORIZATIONACCOUNT](../../../source/data-model/ad/ad_authorizationaccount.md) | ad_authorizationaccount.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_BROADCASTMESSAGE](../../../source/data-model/ad/ad_broadcastmessage.md) | ad_broadcastmessage.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_BROADCASTMESSAGE_TRL](../../../source/data-model/ad/ad_broadcastmessage_trl.md) | ad_broadcastmessage_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_CHART_TRL](../../../source/data-model/ad/ad_chart_trl.md) | ad_chart_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_COLOR_TRL](../../../source/data-model/ad/ad_color_trl.md) | ad_color_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_CTXHELPSUGGESTION](../../../source/data-model/ad/ad_ctxhelpsuggestion.md) | ad_ctxhelpsuggestion.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_FIELDSUGGESTION](../../../source/data-model/ad/ad_fieldsuggestion.md) | ad_fieldsuggestion.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) | ad_importtemplate.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) | ad_importtemplateaccess.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_INFORELATED](../../../source/data-model/ad/ad_inforelated.md) | ad_inforelated.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_LABELCATEGORY_TRL](../../../source/data-model/ad/ad_labelcategory_trl.md) | ad_labelcategory_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_LABEL_TRL](../../../source/data-model/ad/ad_label_trl.md) | ad_label_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_LDAPACCESS](../../../source/data-model/ad/ad_ldapaccess.md) | ad_ldapaccess.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_LDAPPROCESSOR](../../../source/data-model/ad/ad_ldapprocessor.md) | ad_ldapprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [AD_MODELGENERATORTEMPLATE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | ad_modelgeneratortemplate.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_NOTE](../../../source/data-model/ad/ad_note.md) | ad_note.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.supervisor_id → ad_user.ad_user_id | SET NULL |
| [AD_PASSWORD_HISTORY](../../../source/data-model/ad/ad_password_history.md) | ad_password_history.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_pinstance.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_POSTIT](../../../source/data-model/ad/ad_postit.md) | ad_postit.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_PRINTCOLOR_TRL](../../../source/data-model/ad/ad_printcolor_trl.md) | ad_printcolor_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_PRIVATE_ACCESS](../../../source/data-model/ad/ad_private_access.md) | ad_private_access.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_RECENTITEM](../../../source/data-model/ad/ad_recentitem.md) | ad_recentitem.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_REPORTVIEW_COLUMN](../../../source/data-model/ad/ad_reportview_column.md) | ad_reportview_column.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_role.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_scheduler.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [AD_SCHEDULERRECIPIENT](../../../source/data-model/ad/ad_schedulerrecipient.md) | ad_schedulerrecipient.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statusline.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_STATUSLINEUSEDIN](../../../source/data-model/ad/ad_statuslineusedin.md) | ad_statuslineusedin.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_TABLEVALRULE](../../../source/data-model/ad/ad_tablevalrule.md) | ad_tablevalrule.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_TAB_CUSTOMIZATION](../../../source/data-model/ad/ad_tab_customization.md) | ad_tab_customization.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_TREEBAR](../../../source/data-model/ad/ad_treebar.md) | ad_treebar.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_TREE_FAVORITE](../../../source/data-model/ad/ad_tree_favorite.md) | ad_tree_favorite.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [AD_USERBPACCESS](../../../source/data-model/ad/ad_userbpaccess.md) | ad_userbpaccess.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) | ad_userdef_info.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_USERDEF_PROC](../../../source/data-model/ad/ad_userdef_proc.md) | ad_userdef_proc.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_USERDEF_THEME](../../../source/data-model/ad/ad_userdef_theme.md) | ad_userdef_theme.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_USERDEF_THEME_DETAIL](../../../source/data-model/ad/ad_userdef_theme_detail.md) | ad_userdef_theme_detail.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_USERDEF_WIN](../../../source/data-model/ad/ad_userdef_win.md) | ad_userdef_win.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_USERMAIL](../../../source/data-model/ad/ad_usermail.md) | ad_usermail.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_USERPREFERENCE](../../../source/data-model/ad/ad_userpreference.md) | ad_userpreference.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_USERQUERY](../../../source/data-model/ad/ad_userquery.md) | ad_userquery.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_USER_ORGACCESS](../../../source/data-model/ad/ad_user_orgaccess.md) | ad_user_orgaccess.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_USER_ROLES](../../../source/data-model/ad/ad_user_roles.md) | ad_user_roles.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_USER_SUBSTITUTE](../../../source/data-model/ad/ad_user_substitute.md) | ad_user_substitute.ad_user_id → ad_user.ad_user_id | CASCADE |
| [AD_VERIFYMIGRATION](../../../source/data-model/ad/ad_verifymigration.md) | ad_verifymigration.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_WF_ACTIVITY](../../../source/data-model/ad/ad_wf_activity.md) | ad_wf_activity.ad_user_id → ad_user.ad_user_id | SET NULL |
| [AD_WF_ACTIVITYAPPROVER](../../../source/data-model/ad/ad_wf_activityapprover.md) | ad_wf_activityapprover.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_EVENTAUDIT](../../../source/data-model/ad/ad_wf_eventaudit.md) | ad_wf_eventaudit.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_PROCESS](../../../source/data-model/ad/ad_wf_process.md) | ad_wf_process.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) | ad_wf_responsible.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WIZARDPROCESS](../../../source/data-model/ad/ad_wizardprocess.md) | ad_wizardprocess.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WLISTBOX_CUSTOMIZATION](../../../source/data-model/ad/ad_wlistbox_customization.md) | ad_wlistbox_customization.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WORKFLOWPROCESSOR](../../../source/data-model/ad/ad_workflowprocessor.md) | ad_workflowprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET_DELIVERY](../../../source/data-model/a/a_asset_delivery.md) | a_asset_delivery.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [A_ASSET_GROUP_TRL](../../../source/data-model/a/a_asset_group_trl.md) | a_asset_group_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [A_REGISTRATION](../../../source/data-model/a/a_registration.md) | a_registration.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_BID](../../../source/data-model/b/b_bid.md) | b_bid.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_BIDCOMMENT](../../../source/data-model/b/b_bidcomment.md) | b_bidcomment.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_BUYER](../../../source/data-model/b/b_buyer.md) | b_buyer.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) | b_buyerfunds.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_OFFER](../../../source/data-model/b/b_offer.md) | b_offer.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_SELLER](../../../source/data-model/b/b_seller.md) | b_seller.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) | b_sellerfunds.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [CM_CHATENTRY](../../../source/data-model/cm/cm_chatentry.md) | cm_chatentry.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [CM_CHATTYPEUPDATE](../../../source/data-model/cm/cm_chattypeupdate.md) | cm_chattypeupdate.ad_user_id → ad_user.ad_user_id | CASCADE |
| [CM_CHATUPDATE](../../../source/data-model/cm/cm_chatupdate.md) | cm_chatupdate.ad_user_id → ad_user.ad_user_id | CASCADE |
| `CM_WEBACCESSLOG` | cm_webaccesslog.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACCTPROCESSOR](../../../source/data-model/c/c_acctprocessor.md) | c_acctprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY_TRL](../../../source/data-model/c/c_activity_trl.md) | c_activity_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | c_addresstransaction.createdby → ad_user.ad_user_id | NO ACTION |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addressvalidation.createdby → ad_user.ad_user_id | NO ACTION |
| [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | c_addressvalidationcfg.createdby → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.salesrep_id → ad_user.ad_user_id | SET NULL |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_bp_bankaccount.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_CAMPAIGN_TRL](../../../source/data-model/c/c_campaign_trl.md) | c_campaign_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [C_CONTACTACTIVITY](../../../source/data-model/c/c_contactactivity.md) | c_contactactivity.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | c_countrygroup.createdby → ad_user.ad_user_id | NO ACTION |
| [C_COUNTRYGROUPCOUNTRY](../../../source/data-model/c/c_countrygroupcountry.md) | c_countrygroupcountry.createdby → ad_user.ad_user_id | NO ACTION |
| [C_COUNTRYGROUP_TRL](../../../source/data-model/c/c_countrygroup_trl.md) | c_countrygroup_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [C_DOCBASEGROUP](../../../source/data-model/c/c_docbasegroup.md) | c_docbasegroup.createdby → ad_user.ad_user_id | NO ACTION |
| [C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) | c_docbasegroupline.createdby → ad_user.ad_user_id | NO ACTION |
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunentry.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) | c_invoicebatch.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_JOBASSIGNMENT](../../../source/data-model/c/c_jobassignment.md) | c_jobassignment.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_opportunity.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ORDERSOURCE](../../../source/data-model/c/c_ordersource.md) | c_ordersource.createdby → ad_user.ad_user_id | NO ACTION |
| [C_ORGASSIGNMENT](../../../source/data-model/c/c_orgassignment.md) | c_orgassignment.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.ad_user_id → ad_user.ad_user_id | SET NULL |
| [C_RECURRINGGROUP](../../../source/data-model/c/c_recurringgroup.md) | c_recurringgroup.createdby → ad_user.ad_user_id | NO ACTION |
| [C_REGION_TRL](../../../source/data-model/c/c_region_trl.md) | c_region_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) | c_revenuerecog_service.createdby → ad_user.ad_user_id | NO ACTION |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | c_rfq.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponse.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_RFQ_TOPICSUBSCRIBER](../../../source/data-model/c/c_rfq_topicsubscriber.md) | c_rfq_topicsubscriber.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_SALESREGION](../../../source/data-model/c/c_salesregion.md) | c_salesregion.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [C_SALESREGION_TRL](../../../source/data-model/c/c_salesregion_trl.md) | c_salesregion_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [C_SALESSTAGE_TRL](../../../source/data-model/c/c_salesstage_trl.md) | c_salesstage_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) | c_taxprovider.createdby → ad_user.ad_user_id | NO ACTION |
| [C_TAXPROVIDERCFG](../../../source/data-model/c/c_taxprovidercfg.md) | c_taxprovidercfg.createdby → ad_user.ad_user_id | NO ACTION |
| [C_USERREMUNERATION](../../../source/data-model/c/c_userremuneration.md) | c_userremuneration.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) | gl_category_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [HR_JOB](../../../source/data-model/hr/hr_job.md) | hr_job.supervisor_id → ad_user.ad_user_id | NO ACTION |
| `I_BPARTNER` | i_bpartner.ad_user_id → ad_user.ad_user_id | SET NULL |
| `I_INVOICE` | i_invoice.ad_user_id → ad_user.ad_user_id | SET NULL |
| `I_MOVEMENT` | i_movement.ad_user_id → ad_user.ad_user_id | NO ACTION |
| `I_ORDER` | i_order.ad_user_id → ad_user.ad_user_id | SET NULL |
| `I_PRODUCTPLANNING` | i_productplanning.planner_id → ad_user.ad_user_id | NO ACTION |
| [MFA_REGISTEREDDEVICE](../../../source/data-model/mfa/mfa_registereddevice.md) | mfa_registereddevice.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [MFA_REGISTRATION](../../../source/data-model/mfa/mfa_registration.md) | mfa_registration.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [M_ATTRIBUTEINSTANCELINE](../../../source/data-model/m/m_attributeinstanceline.md) | m_attributeinstanceline.createdby → ad_user.ad_user_id | NO ACTION |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | m_forecastline.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) | m_locatortype.createdby → ad_user.ad_user_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [M_PRICELIST_TRL](../../../source/data-model/m/m_pricelist_trl.md) | m_pricelist_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [M_PRICELIST_VERSION_TRL](../../../source/data-model/m/m_pricelist_version_trl.md) | m_pricelist_version_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [M_PRODUCT_CATEGORY_TRL](../../../source/data-model/m/m_product_category_trl.md) | m_product_category_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | m_requisition.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.ad_user_id → ad_user.ad_user_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.createdby → ad_user.ad_user_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) | pa_dashboardcontent_access.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_DASHBOARDPREFERENCE](../../../source/data-model/pa/pa_dashboardpreference.md) | pa_dashboardpreference.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_DOCUMENTSTATUSACCESS](../../../source/data-model/pa/pa_documentstatusaccess.md) | pa_documentstatusaccess.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | pa_goal.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.planner_id → ad_user.ad_user_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.planner_id → ad_user.ad_user_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.planner_id → ad_user.ad_user_id | NO ACTION |
| [R_CATEGORYUPDATES](../../../source/data-model/r/r_categoryupdates.md) | r_categoryupdates.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_CONTACTINTEREST](../../../source/data-model/r/r_contactinterest.md) | r_contactinterest.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_GROUPUPDATES](../../../source/data-model/r/r_groupupdates.md) | r_groupupdates.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) | r_issueuser.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUESTPROCESSOR](../../../source/data-model/r/r_requestprocessor.md) | r_requestprocessor.supervisor_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUESTPROCESSOR_ROUTE](../../../source/data-model/r/r_requestprocessor_route.md) | r_requestprocessor_route.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUESTTYPEUPDATES](../../../source/data-model/r/r_requesttypeupdates.md) | r_requesttypeupdates.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [R_REQUESTUPDATES](../../../source/data-model/r/r_requestupdates.md) | r_requestupdates.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | s_resource.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [TESTUU](../../../source/data-model/other/testuu.md) | testuu.createdby → ad_user.ad_user_id | NO ACTION |
| [TESTUUDET](../../../source/data-model/other/testuudet.md) | testuudet.createdby → ad_user.ad_user_id | NO ACTION |
| [TESTUU_TRL](../../../source/data-model/testuu/testuu_trl.md) | testuu_trl.createdby → ad_user.ad_user_id | NO ACTION |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | u_posterminal.salesrep_id → ad_user.ad_user_id | NO ACTION |
| [W_ADVERTISEMENT](../../../source/data-model/w/w_advertisement.md) | w_advertisement.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [W_BASKET](../../../source/data-model/w/w_basket.md) | w_basket.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [W_CLICK](../../../source/data-model/w/w_click.md) | w_click.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [W_COUNTER](../../../source/data-model/w/w_counter.md) | w_counter.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store.salesrep_id → ad_user.ad_user_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_USER : ""
  AD_IMAGE ||--o{ AD_USER : ""
  AD_ORG ||--o{ AD_USER : ""
  AD_USER ||--o{ AD_ALERTPROCESSOR : ""
  AD_USER ||--o{ AD_ALERTRECIPIENT : ""
  AD_USER ||--o{ AD_ATTACHMENTNOTE : ""
  AD_USER ||--o{ AD_AUTHORIZATIONACCOUNT : ""
  AD_USER ||--o{ AD_BROADCASTMESSAGE : ""
  AD_USER ||--o{ AD_BROADCASTMESSAGE_TRL : ""
  AD_USER ||--o{ AD_CHART_TRL : ""
  AD_USER ||--o{ AD_COLOR_TRL : ""
  AD_USER ||--o{ AD_CTXHELPSUGGESTION : ""
  AD_USER ||--o{ AD_FIELDSUGGESTION : ""
  AD_USER ||--o{ AD_IMPORTTEMPLATE : ""
  AD_USER ||--o{ AD_IMPORTTEMPLATEACCESS : ""
  AD_USER ||--o{ AD_INFORELATED : ""
  AD_USER ||--o{ AD_LABELCATEGORY_TRL : ""
  AD_USER ||--o{ AD_LABEL_TRL : ""
  AD_USER ||--o{ AD_LDAPACCESS : ""
  AD_USER ||--o{ AD_LDAPPROCESSOR : ""
  AD_USER ||--o{ AD_MODELGENERATORTEMPLATE : ""
  AD_USER ||--o{ AD_NOTE : ""
  AD_USER ||--o{ AD_ORGINFO : ""
  AD_USER ||--o{ AD_PASSWORD_HISTORY : ""
  AD_USER ||--o{ AD_PINSTANCE : ""
  AD_USER ||--o{ AD_POSTIT : ""
  AD_USER ||--o{ AD_PREFERENCE : ""
  AD_USER ||--o{ AD_PRINTCOLOR_TRL : ""
  AD_USER ||--o{ AD_USER : ""
  AD_USER ||--o{ C_BPARTNER : ""
  C_BPARTNER ||--o{ AD_USER : ""
```

145 more neighbour(s) not drawn.

## Codes

The values the application's code names for 6 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AUTHENTICATIONTYPE` | `AAS` | Application and SSO |
| `AUTHENTICATIONTYPE` | `APO` | Application Only |
| `AUTHENTICATIONTYPE` | `SSO` | SSO Only |
| `ISMENUAUTOEXPAND` | `N` | No |
| `ISMENUAUTOEXPAND` | `Y` | Yes |
| `LEADSOURCE` | `CC` | Cold Call |
| `LEADSOURCE` | `CN` | Conference |
| `LEADSOURCE` | `EC` | Existing Customer |
| `LEADSOURCE` | `EL` | Email |
| `LEADSOURCE` | `EM` | Employee |
| `LEADSOURCE` | `PT` | Partner |
| `LEADSOURCE` | `TS` | Trade Show |
| `LEADSOURCE` | `WM` | Word of Mouth |
| `LEADSOURCE` | `WS` | Web Site |
| `LEADSTATUS` | `C` | Converted |
| `LEADSTATUS` | `E` | Expired |
| `LEADSTATUS` | `N` | New |
| `LEADSTATUS` | `R` | Recycled |
| `LEADSTATUS` | `W` | Working |
| `NOTIFICATIONTYPE` | `B` | EMail+Notice |
| `NOTIFICATIONTYPE` | `E` | EMail |
| `NOTIFICATIONTYPE` | `N` | Notice |
| `NOTIFICATIONTYPE` | `X` | None |
| `PASSWORDHASHALGORITHM` | `Argon2` | Argon2 |
| `PASSWORDHASHALGORITHM` | `PBKDF2` | PBKDF2 |
| `PASSWORDHASHALGORITHM` | `SHA-512` | SHA-512 |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 6 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui.zk` | read |
| component | `org.idempiere.webservices` | read |
| routine | `C_ORDER_HEADER_V` | read |
| routine | `C_ORDER_HEADER_VT` | read |
| routine | `M_INOUT_HEADER_V` | read |
| routine | `M_INOUT_HEADER_VT` | read |
| routine | `ad_allusers_v` | read |
| routine | `ad_changelog_v` | read |
| routine | `ad_sessioninfo_v` | read |
| routine | `ad_user_roles_v` | read |
| routine | `c_dunning_header_v` | read |
| routine | `c_dunning_header_vt` | read |
| routine | `c_invoice_header_v` | read |
| routine | `c_invoice_header_vt` | read |
| routine | `c_order_header_v` | read |
| routine | `c_order_header_vt` | read |
| routine | `c_project_header_v` | read |
| routine | `c_project_header_vt` | read |
| routine | `c_rfqresponse_v` | read |
| routine | `c_rfqresponse_vt` | read |
| routine | `c_salesdashboard` | read |
| routine | `dd_order_header_v` | read |
| routine | `dd_order_header_vt` | read |
| routine | `m_inout_header_v` | read |
| routine | `m_inout_header_vt` | read |
| routine | `pp_order_bom_header_v` | read |
| routine | `pp_order_bom_header_vt` | read |
| routine | `pp_order_header_v` | read |
| routine | `pp_order_header_vt` | read |
| routine | `pp_order_workflow_header_v` | read |
| routine | `pp_order_workflow_header_vt` | read |
| routine | `rv_bpartner` | read |
| routine | `rv_fact_adaxa` | read |
| routine | `rv_requestupdates` | read |

## Schema history

157 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-10-31T14:30 | iD12 | `add_column` | PasswordHashAlgorithm | IDEMPIERE-6712 |
| 2025-10-31T14:30 | iD12 | `add_column` | SaltAlgorithm | IDEMPIERE-6712 |
| 2025-10-31T14:30 | iD12 | `add_column` | PasswordHashAlgorithm | IDEMPIERE-6712 |
| 2025-10-31T14:30 | iD12 | `add_column` | SaltAlgorithm | IDEMPIERE-6712 |
| 2025-10-30T11:24 | iD12 | `modify_column` | Salt | IDEMPIERE-6712 |
| 2025-10-30T11:24 | iD12 | `modify_column` | Salt | IDEMPIERE-6712 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-28T15:10 | iD11 | `add_column` | AuthenticationType | IDEMPIERE-5346 |
| 2023-03-28T15:10 | iD11 | `add_column` | AuthenticationType | IDEMPIERE-5346 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.PasswordHashAlgorithm` | unexplained |
| `model_column_missing` | `columns.SaltAlgorithm` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_user.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
