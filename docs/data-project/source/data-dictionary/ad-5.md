---
title: "Data dictionary — AD (5 of 5)"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.0f00c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — AD (5 of 5)

Every column of area **AD**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_userdef_tab_id` | numeric(10,0) | no | identifier | User defined Tab | User defined Tab |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_userdef_win_id` | numeric(10,0) | no | identifier | User defined Window | User defined Window | → [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_tab_id` | numeric(10,0) | no | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ismultirowonly` | character(1) | no | flag | Multi Row Only | This applies to Multi-Row view only | `Y`, `N`<br>check `ismultirowonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `isreadonly` | character(1) | yes | code | Read Only | Field is read only | `N` = No; `Y` = Yes<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `issinglerow` | character(1) | yes | code | Single Row Layout | Default for toggle between Single- and Multi-Row (Grid) Layout | `N` = No; `Y` = Yes<br>check `issinglerow = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_userdef_tab_uu` | character varying(36) | yes | text | AD_UserDef_Tab_UU | AD_UserDef_Tab_UU |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `orderbyclause` | character varying(2000) | yes | text | Sql ORDER BY | Fully qualified ORDER BY clause |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `islookuponlyselection` | character(1) | yes | code | Lookup Only Selection Columns | When defined to true Lookup panel will display only selection columns. Default to false. | `N` = No; `Y` = Yes |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `isallowadvancedlookup` | character(1) | yes | code | Allow Advanced Lookup | Allow Advanced Lookup | `N` = No; `Y` = Yes |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `ishighvolume` | character(1) | yes | code | High Volume | Use Search instead of Pick list | `N` = No; `Y` = Yes |
| [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) | `deleteconfirmationlogic` | character varying(255) | yes | text | Delete Confirmation Logic | Delete Confirmation Logic |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `ad_userdef_theme_id` | numeric(10,0) | no | identifier | Theme Customization | Theme Customization |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `ad_userdef_theme_uu` | character varying(36) | yes | text | AD_UserDef_Theme_UU | AD_UserDef_Theme_UU |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `theme` | character varying(60) | no | text | Theme | Theme name |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) | `stylesheet` | character varying(512) | yes | text | Stylesheet | CSS (Stylesheet) used |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `ad_userdef_theme_detail_id` | numeric(10,0) | no | identifier | Theme Customization Detail | Theme Customization Detail |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `ad_userdef_theme_detail_uu` | character varying(36) | yes | text | AD_UserDef_Theme_Detail_UU | AD_UserDef_Theme_Detail_UU |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `ad_userdef_theme_id` | numeric(10,0) | no | identifier | Theme Customization | Theme Customization | → [AD_USERDEF_THEME](../../source/data-model/ad/ad_userdef_theme.md) |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `currentvalue` | character varying(255) | no | text | Current Value | Current Value |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `newvalue` | character varying(255) | no | text | New Value | New field value |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_THEME_DETAIL](../../source/data-model/ad/ad_userdef_theme_detail.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_userdef_win_id` | numeric(10,0) | no | identifier | User defined Window | User defined Window |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_language` | character varying(6) | yes | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `isuserupdateable` | character(1) | no | flag | User updatable | The field can be updated by the user | `Y`, `N`<br>check `isuserupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_WIN](../../source/data-model/ad/ad_userdef_win.md) | `ad_userdef_win_uu` | character varying(36) | yes | text | AD_UserDef_Win_UU | AD_UserDef_Win_UU |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `ad_usermail_id` | numeric(10,0) | no | identifier | User Mail | Mail sent to the user |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `r_mailtext_id` | numeric(10,0) | yes | identifier | Mail Template | Text templates for mailings | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `w_mailmsg_id` | numeric(10,0) | yes | identifier |  |  | → [W_MAILMSG](../../source/data-model/w/w_mailmsg.md) |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `messageid` | character varying(120) | yes | text | Message ID | EMail Message ID |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `deliveryconfirmation` | character varying(120) | yes | text | Delivery Confirmation | EMail Delivery confirmation |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `isdelivered` | character(1) | yes | code | Delivered | Delivered | `N` = No; `Y` = Yes |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `subject` | character varying(255) | yes | text | Subject | Email Message Subject |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `mailtext` | character varying(2000) | yes | text | Mail Text | Text used for Mail message |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `ad_usermail_uu` | character varying(36) | yes | text | AD_UserMail_UU | AD_UserMail_UU |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `emailfrom` | character varying(255) | yes | text | EMail sent from | EMail sent from |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `recipientbcc` | character varying(2000) | yes | text | Bcc | Bcc |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `recipientcc` | character varying(2000) | yes | text | Cc | Cc |  |
| [AD_USERMAIL](../../source/data-model/ad/ad_usermail.md) | `recipientto` | character varying(2000) | yes | text | To | To |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `ad_userpreference_id` | numeric(10,0) | no | identifier | AD_UserPreference_ID | AD_UserPreference_ID |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `ad_userpreference_uu` | character varying(36) | yes | text | AD_UserPreference_UU | AD_UserPreference_UU |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `autocommit` | character(1) | yes | flag | Save on Navigate | Automatically save changes to the current record upon user navigation. | `Y`, `N`<br>check `autocommit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `autonew` | character(1) | yes | flag | Automatic New Record | Automatic New Record | `Y`, `N`<br>check `autonew = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `automaticdecimalplacesforamoun` | numeric(10,0) | yes | number | Automatic Decimal Places For Amounts | Automatically insert a decimal point |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `toggleondoubleclick` | character(1) | yes | flag | Toggle on Double Click | Defines if double click in a field on grid mode switch to form view | `Y`, `N`<br>check `toggleondoubleclick = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `isdetailedzoomacross` | character(1) | yes | flag | Detailed Zoom Across | Detailed Zoom Across | `Y`, `N`<br>check `isdetailedzoomacross = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `isusesimilarto` | character(1) | yes | flag | Use Similar To | Use Similar To | `Y`, `N`<br>check `isusesimilarto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `viewfindresult` | character(1) | no | code | View find result | Does the system must switch to grid mode after the Find panel closes | `0` = Default; `1` = Always in Grid View; `2` = According to threshold |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `gridafterfindthreshold` | numeric(10,0) | yes | number | Threshold | Force grid view when Find panel closes if number of records exceed threshold |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `migrationscriptcomment` | character varying(255) | yes | text | Migration Script Comment | Migration Script Comment |  |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `isreadonlysession` | character(1) | no | flag | Read Only Session | Read Only Session | `Y`, `N`<br>check `isreadonlysession = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERPREFERENCE](../../source/data-model/ad/ad_userpreference.md) | `isshowtechnicalinfonhelp` | character(1) | no | flag | Show Technical Information on Help | Show Technical Information on Help | `Y`, `N`<br>check `isshowtechnicalinfonhelp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_userquery_id` | numeric(10,0) | no | identifier | User Query | Saved User Query |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `code` | character varying(4000) | yes | text | Validation code | Validation Code |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_userquery_uu` | character varying(36) | yes | text | AD_UserQuery_UU | AD_UserQuery_UU |  |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USERQUERY](../../source/data-model/ad/ad_userquery.md) | `isdefault` | character(1) | yes | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N` |
| [AD_USER_ORGACCESS](../../source/data-model/ad/ad_user_orgaccess.md) | `ad_user_orgaccess_uu` | character varying(36) | yes | text | AD_User_OrgAccess_UU | AD_User_OrgAccess_UU |  |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USER_ROLES](../../source/data-model/ad/ad_user_roles.md) | `ad_user_roles_uu` | character varying(36) | yes | text | AD_User_Roles_UU | AD_User_Roles_UU |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `ad_user_substitute_id` | numeric(10,0) | no | identifier | User Substitute | Substitute of the user |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `substitute_id` | numeric(10,0) | no | identifier | Substitute | Entity which can be used in place of this entity | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [AD_USER_SUBSTITUTE](../../source/data-model/ad/ad_user_substitute.md) | `ad_user_substitute_uu` | character varying(36) | yes | text | AD_User_Substitute_UU | AD_User_Substitute_UU |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `ad_val_rule_id` | numeric(10,0) | no | identifier | Dynamic Validation | Dynamic Validation Rule |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `type` | character(1) | yes | code | Type | Type of Validation (SQL, Java Script, Java Language) | `E` = Java Script; `J` = Java Language; `S` = SQL |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `code` | character varying(4000) | yes | text | Validation code | Validation Code |  |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) | `ad_val_rule_uu` | character varying(36) | yes | text | AD_Val_Rule_UU | AD_Val_Rule_UU |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_verifymigration_id` | numeric(10,0) | no | identifier | Verify Migration | Verify Migration Helper |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_verifymigration_uu` | character varying(36) | yes | text | AD_VerifyMigration_UU | AD_VerifyMigration_UU |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_pinstance_id` | numeric(10,0) | no | identifier | Process Instance | Instance of the process | → [AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md) |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `manualnote` | character varying(4000) | yes | text | Note | Note for manual entry |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `expectedvalue` | character varying(4000) | yes | text | Expected Value | Expected Value |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `currentvalue` | character varying(4000) | yes | text | Current Value | Current Value |  |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `priorityrule` | character(1) | yes | code | Priority | Priority of a document | `1` = Urgent; `3` = High; `5` = Medium; `7` = Low; `9` = Minor |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `isignore` | character(1) | no | flag | Ignore | Ignore | `Y`, `N`<br>check `isignore = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md) | `ad_changelog_id` | numeric(10,0) | yes | identifier | Change Log | Log of data changes | → `AD_CHANGELOG` |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `ad_viewcolumn_id` | numeric(10,0) | no | identifier | Database View Column | Database View Column |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `ad_viewcolumn_uu` | character varying(36) | yes | text | AD_ViewColumn_UU | AD_ViewColumn_UU |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `ad_viewcomponent_id` | numeric(10,0) | no | identifier | Database View Component | Database View Component | → [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `columnname` | character varying(63) | no | text | DB Column Name | Name of the column in the database |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `columnsql` | character varying(2000) | yes | text | Column SQL | Virtual Column (r/o) |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `dbdatatype` | character(1) | yes | code | Database Data Type | Database Data Type | `B` = Binary LOB; `C` = Character Fixed; `D` = Decimal; `I` = Integer; `L` = Character LOB; `N` = Number; `T` = Timestamp; `V` = Character Variable |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_VIEWCOLUMN](../../source/data-model/ad/ad_viewcolumn.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `ad_viewcomponent_id` | numeric(10,0) | no | identifier | Database View Component | Database View Component |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `ad_viewcomponent_uu` | character varying(36) | yes | text | AD_ViewComponent_UU | AD_ViewComponent_UU |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `fromclause` | character varying(4000) | no | text | Sql FROM | SQL FROM clause |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `name` | character varying(50) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `otherclause` | character varying(2000) | yes | text | Other SQL Clause | Other SQL Clause |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `referenced_table_id` | numeric(10,0) | yes | identifier | Referenced Table | Referenced Table | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `isunionall` | character(1) | no | flag | Is UNION ALL | The component view is UNION ALL | `Y`, `N`<br>check `isunionall = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md) | `isdistinct` | character(1) | no | flag | Distinct | Select Distinct | `Y`, `N`<br>check `isdistinct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_wf_activity_id` | numeric(10,0) | no | identifier | Workflow Activity | Workflow Activity |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_wf_process_id` | numeric(10,0) | no | identifier | Workflow Process | Actual Workflow Process Instance | → [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_wf_responsible_id` | numeric(10,0) | yes | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `wfstate` | character(2) | no | code | Workflow State | State of the execution of the workflow | `CA` = Aborted; `CC` = Completed; `CT` = Terminated; `ON` = Not Started; `OR` = Running; `OS` = Suspended |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_message_id` | numeric(10,0) | yes | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `priority` | numeric(10,0) | yes | number | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `endwaittime` | timestamp without time zone | yes | timestamp | End Wait | End of sleep time |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `datelastalert` | timestamp without time zone | yes | timestamp | Last Alert | Date when last alert were sent |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `dynprioritystart` | numeric(10,0) | yes | number | Dyn Priority Start | Starting priority before changed dynamically |  |
| [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) | `ad_wf_activity_uu` | character varying(36) | yes | text | AD_WF_Activity_UU | AD_WF_Activity_UU |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `ad_wf_activityapprover_id` | numeric(10,0) | no | identifier | Workflow Activity Approver | Workflow Activity Approver |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `ad_wf_activityapprover_uu` | character varying(36) | yes | text | AD_WF_ActivityApprover_UU | AD_WF_ActivityApprover_UU |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `ad_wf_activity_id` | numeric(10,0) | no | identifier | Workflow Activity | Workflow Activity | → [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) |
| [AD_WF_ACTIVITYAPPROVER](../../source/data-model/ad/ad_wf_activityapprover.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `ad_wf_activityresult_id` | numeric(10,0) | no | identifier | Workflow Activity Result | Result of the Workflow Process Activity |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `ad_wf_activity_id` | numeric(10,0) | no | identifier | Workflow Activity | Workflow Activity | → [AD_WF_ACTIVITY](../../source/data-model/ad/ad_wf_activity.md) |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `attributename` | character varying(60) | no | text | Attribute Name | Name of the Attribute |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `attributevalue` | character varying(2000) | yes | text | Attribute Value | Value of the Attribute |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_WF_ACTIVITYRESULT](../../source/data-model/ad/ad_wf_activityresult.md) | `ad_wf_activityresult_uu` | character varying(36) | yes | text | AD_WF_ActivityResult_UU | AD_WF_ActivityResult_UU |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `ad_wf_block_id` | numeric(10,0) | no | identifier | Workflow Block | Workflow Transaction Execution Block |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) | `ad_wf_block_uu` | character varying(36) | yes | text | AD_WF_Block_UU | AD_WF_Block_UU |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_wf_eventaudit_id` | numeric(10,0) | no | identifier | Workflow Event Audit | Workflow Process Activity Event Audit Information |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `eventtype` | character(2) | no | code | Event Type | Type of Event | `PC` = Process Created; `PX` = Process Completed; `SC` = State Changed |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `wfstate` | character(2) | no | code | Workflow State | State of the execution of the workflow | `CA` = Aborted; `CC` = Completed; `CT` = Terminated; `ON` = Not Started; `OR` = Running; `OS` = Suspended |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_wf_process_id` | numeric(10,0) | no | identifier | Workflow Process | Actual Workflow Process Instance | → [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_wf_responsible_id` | numeric(10,0) | no | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `elapsedtimems` | numeric | no | number | Elapsed Time ms | Elapsed Time in milli seconds |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `attributename` | character varying(60) | yes | text | Attribute Name | Name of the Attribute |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `oldvalue` | character varying(2000) | yes | text | Old Value | The old file data |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `newvalue` | character varying(2000) | yes | text | New Value | New field value |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [AD_WF_EVENTAUDIT](../../source/data-model/ad/ad_wf_eventaudit.md) | `ad_wf_eventaudit_uu` | character varying(36) | yes | text | AD_WF_EventAudit_UU | AD_WF_EventAudit_UU |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `ad_wf_nextcondition_id` | numeric(10,0) | no | identifier | Transition Condition | Workflow Node Transition Condition |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `ad_wf_nodenext_id` | numeric(10,0) | no | identifier | Node Transition | Workflow Node Transition | → [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `andor` | character(1) | no | code | And/Or | Logical operation: AND or OR | `A` = And; `O` = Or |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `operation` | character(2) | no | code | Operation | Compare Operation | `!=` = !=; `<<` = &lt;; `<=` = &lt;=; `==` = =; `>=` = &gt;=; `>>` = &gt;; `AB` = \|&lt;x&gt;\|; `SQ` = sql; [and 1 more](../../source/data-model/ad/ad_wf_nextcondition.md#codes) |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `value2` | character varying(40) | yes | text | Value To | Value To |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `ad_wf_nextcondition_uu` | character varying(36) | yes | text | AD_WF_NextCondition_UU | AD_WF_NextCondition_UU |  |
| [AD_WF_NEXTCONDITION](../../source/data-model/ad/ad_wf_nextcondition.md) | `sqlstatement` | character varying(4000) | yes | text | SQL Expression/Statement | SQL Expression/Statement |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `help` | text | yes | text | Comment/Help | Comment or Hint |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `iscentrallymaintained` | character(1) | no | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `action` | character(1) | no | code | Action | Indicates the Action to be performed | `B` = User Workbench; `C` = User Choice; `D` = Document Action; `F` = Sub Workflow; `I` = User Info; `M` = EMail; `P` = Apps Process; `R` = Apps Report; [and 5 more](../../source/data-model/ad/ad_wf_node.md#codes) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `workflow_id` | numeric(10,0) | yes | identifier | Workflow | Workflow or tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_task_id` | numeric(10,0) | yes | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_form_id` | numeric(10,0) | yes | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `xposition` | numeric(10,0) | no | number | X Position | Absolute X (horizontal) position in 1/72 of an inch |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `yposition` | numeric(10,0) | no | number | Y Position | Absolute Y (vertical) position in 1/72 of an inch |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_wf_block_id` | numeric(10,0) | yes | identifier | Workflow Block | Workflow Transaction Execution Block | → [AD_WF_BLOCK](../../source/data-model/ad/ad_wf_block.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `subflowexecution` | character(1) | yes | code | Subflow Execution | Mode how the sub-workflow is executed | `A` = Asynchronously; `S` = Synchronously |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `startmode` | character(1) | yes | code | Start Mode | Workflow Activity Start Mode | `A` = Automatic; `M` = Manual |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `finishmode` | character(1) | yes | code | Finish Mode | Workflow Activity Finish Mode | `A` = Automatic; `M` = Manual |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `limit` | numeric(10,0) | no | number | Duration Limit | Maximum Duration in Duration Unit |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `priority` | numeric(10,0) | yes | number | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `duration` | numeric(10,0) | no | number | Duration | Normal Duration in Duration Unit |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `cost` | numeric | no | amount | Cost | Cost information |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `workingtime` | numeric(10,0) | yes | number | Working Time | Workflow Simulation Execution Time |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `waitingtime` | numeric(10,0) | no | number | Waiting Time | Workflow Simulation Waiting time |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_wf_responsible_id` | numeric(10,0) | yes | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `joinelement` | character(1) | no | code | Join Element | Semantics for multiple incoming Transitions | `A` = AND; `X` = XOR |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `splitelement` | character(1) | no | code | Split Element | Semantics for multiple outgoing Transitions | `A` = AND; `X` = XOR |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `waittime` | numeric(10,0) | yes | number | Wait Time | Time in minutes to wait (sleep) |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `attributename` | character varying(60) | yes | text | Attribute Name | Name of the Attribute |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `attributevalue` | character varying(60) | yes | text | Attribute Value | Value of the Attribute |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `docaction` | character(2) | yes | code | Document Action | The targeted status of the document | `--` = &lt;None&gt;; `AP` = Approve; `CL` = Close; `CO` = Complete; `IN` = Invalidate; `PO` = Post; `PR` = Prepare; `RA` = Reverse - Accrual; [and 6 more](../../source/data-model/ad/ad_wf_node.md#codes) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `dynpriorityunit` | character(1) | yes | code | Dynamic Priority Unit | Change of priority when Activity is suspended waiting for user | `D` = Day; `H` = Hour; `M` = Minute |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `dynprioritychange` | numeric | yes | number | Dynamic Priority Change | Change of priority when Activity is suspended waiting for user |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `emailrecipient` | character(1) | yes | code | EMail Recipient | Recipient of the EMail | `B` = Document Business Partner; `D` = Document Owner; `R` = WF Responsible |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `email` | character varying(60) | yes | text | EMail Address | Electronic Mail Address | check `isattacheddocumenttoemail = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `r_mailtext_id` | numeric(10,0) | yes | identifier | Mail Template | Text templates for mailings | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ismilestone` | character(1) | yes | flag | Is Milestone | Is Milestone | `Y`, `N`<br>check `ismilestone = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `issubcontracting` | character(1) | yes | flag | Is Subcontracting | Is Subcontracting | `Y`, `N`<br>check `issubcontracting = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `unitscycles` | numeric | yes | number | Units by Cycles | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `movingtime` | numeric(10,0) | yes | number | Moving Time | Moving Time |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `overlapunits` | numeric(10,0) | yes | number | Overlap Units | Overlap Units are number of units that must be completed before they are moved the next activity |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `queuingtime` | numeric(10,0) | yes | number | Queuing Time | Queue time is the time a job waits at a work center before begin handled. |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `s_resource_id` | numeric(10,0) | yes | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `setuptime` | numeric(10,0) | yes | number | Setup Time | Setup time before starting Production |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `yield` | numeric(10,0) | yes | number | Yield % | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_wf_node_uu` | character varying(36) | yes | text | AD_WF_Node_UU | AD_WF_Node_UU |  |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) | `isattacheddocumenttoemail` | character(1) | no | flag | Attached Document | Attached document to Email | `Y`, `N`<br>check `isattacheddocumenttoemail = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `ad_wf_nodenext_id` | numeric(10,0) | no | identifier | Node Transition | Workflow Node Transition |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `ad_wf_next_id` | numeric(10,0) | no | identifier | Next Node | Next Node in workflow | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `transitioncode` | character varying(2000) | yes | text | Transition Code | Code resulting in TRUE of FALSE |  |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `isstduserworkflow` | character(1) | no | flag | Std User Workflow | Standard Manual User Approval Workflow | `Y`, `N` |
| [AD_WF_NODENEXT](../../source/data-model/ad/ad_wf_nodenext.md) | `ad_wf_nodenext_uu` | character varying(36) | yes | text | AD_WF_NodeNext_UU | AD_WF_NodeNext_UU |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `ad_wf_node_para_id` | numeric(10,0) | no | identifier | Workflow Node Parameter | Workflow Node Execution Parameter |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `attributename` | character varying(60) | yes | text | Attribute Name | Name of the Attribute |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `ad_process_para_id` | numeric(10,0) | yes | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `attributevalue` | character varying(60) | yes | text | Attribute Value | Value of the Attribute |  |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WF_NODE_PARA](../../source/data-model/ad/ad_wf_node_para.md) | `ad_wf_node_para_uu` | character varying(36) | yes | text | AD_WF_Node_Para_UU | AD_WF_Node_Para_UU |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier |  |  | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `help` | text | yes | text |  |  |  |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_NODE_TRL](../../source/data-model/ad/ad_wf_node_trl.md) | `ad_wf_node_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_wf_process_id` | numeric(10,0) | no | identifier | Workflow Process | Actual Workflow Process Instance | → [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_wf_responsible_id` | numeric(10,0) | no | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `wfstate` | character(2) | no | code | Workflow State | State of the execution of the workflow | `CA` = Aborted; `CC` = Completed; `CT` = Terminated; `ON` = Not Started; `OR` = Running; `OS` = Suspended |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_message_id` | numeric(10,0) | yes | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `priority` | numeric(10,0) | yes | number | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) | `ad_wf_process_uu` | character varying(36) | yes | text | AD_WF_Process_UU | AD_WF_Process_UU |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `ad_wf_processdata_id` | numeric(10,0) | no | identifier | Workflow Process Data | Workflow Process Context |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `ad_wf_process_id` | numeric(10,0) | no | identifier | Workflow Process | Actual Workflow Process Instance | → [AD_WF_PROCESS](../../source/data-model/ad/ad_wf_process.md) |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `attributename` | character varying(60) | no | text | Attribute Name | Name of the Attribute |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `attributevalue` | character varying(60) | yes | text | Attribute Value | Value of the Attribute |  |
| [AD_WF_PROCESSDATA](../../source/data-model/ad/ad_wf_processdata.md) | `ad_wf_processdata_uu` | character varying(36) | yes | text | AD_WF_ProcessData_UU | AD_WF_ProcessData_UU |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `ad_wf_responsible_id` | numeric(10,0) | no | identifier | Workflow Responsible | Responsible for Workflow Execution |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `responsibletype` | character(1) | no | code | Responsible Type | Type of the Responsibility for a workflow | `H` = Human; `M` = Manual; `O` = Organization; `R` = Role; `S` = System Resource |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) | `ad_wf_responsible_uu` | character varying(36) | yes | text | AD_WF_Responsible_UU | AD_WF_Responsible_UU |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `windowtype` | character(1) | yes | code | Window Type | Type or classification of a Window | `M` = Maintain; `Q` = Query Only; `S` = Single Record; `T` = Transaction |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `issotrx` | character(1) | no | flag | Sales Transaction | This is a Sales Transaction | `Y`, `N`<br>check `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `ad_color_id` | numeric(10,0) | yes | identifier | System Color | Color for backgrounds or indicators | → [AD_COLOR](../../source/data-model/ad/ad_color.md) |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `winheight` | numeric(10,0) | yes | number | Window Height | Window Height |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `winwidth` | numeric(10,0) | yes | number | Window Width | Window Width |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `isbetafunctionality` | character(1) | no | flag | Beta Functionality | This functionality is considered Beta | `Y`, `N` |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `ad_window_uu` | character varying(36) | yes | text | AD_Window_UU | AD_Window_UU |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `titlelogic` | character varying(255) | yes | text | Title Logic | The result determines the title to be displayed for this window |  |
| [AD_WINDOW](../../source/data-model/ad/ad_window.md) | `predefinedcontextvariables` | character varying(4000) | yes | text | Predefined Context Variables | Predefined context variables to inject when opening a menu entry or a window |  |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `isreadwrite` | character(1) | no | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WINDOW_ACCESS](../../source/data-model/ad/ad_window_access.md) | `ad_window_access_uu` | character varying(36) | yes | text | AD_Window_Access_UU | AD_Window_Access_UU |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `ad_window_id` | numeric(10,0) | no | identifier |  |  | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WINDOW_TRL](../../source/data-model/ad/ad_window_trl.md) | `ad_window_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `ad_wf_node_id` | numeric(10,0) | no | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `ad_wizardprocess_id` | numeric(10,0) | no | identifier | Wizard Process | Wizard Process |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `ad_wizardprocess_uu` | character varying(36) | yes | text | AD_WizardProcess_UU | AD_WizardProcess_UU |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `note` | character varying(2000) | yes | text | Note | Optional additional user defined information |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `wizardstatus` | character(1) | yes | code | Wizard Status | Wizard Status | `D` = Delayed; `F` = Finished; `I` = In-Progress; `N` = New; `P` = Pending; `S` = Skipped |
| [AD_WIZARDPROCESS](../../source/data-model/ad/ad_wizardprocess.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `ad_wlistbox_customization_id` | numeric(10,0) | no | identifier | Customization of the Wlistbox | Customization of the Wlistbox |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `ad_wlistbox_customization_uu` | character varying(36) | yes | text | AD_Wlistbox_Customization_UU | AD_Wlistbox_Customization_UU |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `custom` | character varying(4000) | no | text | Custom | Custom |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WLISTBOX_CUSTOMIZATION](../../source/data-model/ad/ad_wlistbox_customization.md) | `wlistboxname` | character varying(80) | no | text | WlistboxName | WlistboxName |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_workbench_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_column_id` | numeric(10,0) | no | identifier |  |  | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_image_id` | numeric(10,0) | yes | identifier |  |  | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_color_id` | numeric(10,0) | yes | identifier |  |  | → [AD_COLOR](../../source/data-model/ad/ad_color.md) |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `entitytype` | character varying(40) | no | identifier |  |  | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) | `ad_workbench_uu` | character varying(36) | yes | text |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_workbenchwindow_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_workbench_id` | numeric(10,0) | no | identifier |  |  | → [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `seqno` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `isprimary` | character(1) | no | text |  |  | check `isprimary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_window_id` | numeric(10,0) | yes | identifier |  |  | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_form_id` | numeric(10,0) | yes | identifier |  |  | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_process_id` | numeric(10,0) | yes | identifier |  |  | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_task_id` | numeric(10,0) | yes | identifier |  |  | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `entitytype` | character varying(40) | no | identifier |  |  | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WORKBENCHWINDOW](../../source/data-model/ad/ad_workbenchwindow.md) | `ad_workbenchwindow_uu` | character varying(36) | yes | text |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `ad_workbench_id` | numeric(10,0) | no | identifier |  |  | → [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKBENCH_TRL](../../source/data-model/ad/ad_workbench_trl.md) | `ad_workbench_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `help` | text | yes | text | Comment/Help | Comment or Hint |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `accesslevel` | character(1) | no | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_wf_node_id` | numeric(10,0) | yes | identifier | Node | Workflow Node (activity), step or process | → [AD_WF_NODE](../../source/data-model/ad/ad_wf_node.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `durationunit` | character(1) | yes | code | Duration Unit | Unit of Duration | `D` = Day; `M` = Month; `Y` = Year; `h` = hour; `m` = minute; `s` = second |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `author` | character varying(20) | no | text | Author | Author/Creator of the Entity |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `version` | numeric(10,0) | no | number | Version | Version of the table definition |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `validfrom` | timestamp without time zone | yes | timestamp | Valid from | Valid from including this date (first day) |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `validto` | timestamp without time zone | yes | timestamp | Valid to | Valid to including this date (last day) |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `priority` | numeric(10,0) | yes | number | Priority | Indicates if this request is of a high, medium or low priority. |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `limit` | numeric(10,0) | yes | number | Duration Limit | Maximum Duration in Duration Unit |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `duration` | numeric(10,0) | no | number | Duration | Normal Duration in Duration Unit |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `cost` | numeric | no | amount | Cost | Cost information |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `workingtime` | numeric(10,0) | no | number | Working Time | Workflow Simulation Execution Time |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `waitingtime` | numeric(10,0) | no | number | Waiting Time | Workflow Simulation Waiting time |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_wf_responsible_id` | numeric(10,0) | yes | identifier | Workflow Responsible | Responsible for Workflow Execution | → [AD_WF_RESPONSIBLE](../../source/data-model/ad/ad_wf_responsible.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `publishstatus` | character(1) | no | code | Publication Status | Status of Publication | `R` = Released; `T` = Test; `U` = Under Revision; `V` = Void |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_workflowprocessor_id` | numeric(10,0) | yes | identifier | Workflow Processor | Workflow Processor Server | → [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `validateworkflow` | character(1) | yes | text | Validate Workflow | Validate Workflow |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `workflowtype` | character(1) | no | code | Workflow Type | Type of Workflow | `G` = General; `M` = Manufacturing; `P` = Document Process; `Q` = Quality; `V` = Document Value; `W` = Wizard |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `docvaluelogic` | character varying(2000) | yes | text | Document Value Logic | Logic to determine Workflow Start - If true, a workflow process is started for the document |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N` |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `s_resource_id` | numeric(10,0) | yes | identifier | Resource | Resource | → [S_RESOURCE](../../source/data-model/s/s_resource.md) |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `setuptime` | numeric(10,0) | yes | number | Setup Time | Setup time before starting Production |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `movingtime` | numeric(10,0) | yes | number | Moving Time | Moving Time |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `processtype` | character(2) | yes | code | Process Type | Process Type | `BF` = Batch Flow; `CF` = Continuous Flow; `DR` = Dedicate Repetititive Flow; `JS` = Job Shop; `MR` = Mixed Repetitive Flow; `PL` = Plant |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `documentno` | character varying(30) | yes | text | Document No | Document sequence number of the document |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `qtybatchsize` | numeric | yes | quantity | Qty Batch Size | Qty Batch Size |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `queuingtime` | numeric(10,0) | yes | number | Queuing Time | Queue time is the time a job waits at a work center before begin handled. |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `isbetafunctionality` | character(1) | no | flag | Beta Functionality | This functionality is considered Beta | `Y`, `N`<br>check `isbetafunctionality = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `yield` | numeric(10,0) | yes | number | Yield % | The Yield is the percentage of a lot that is expected to be of acceptable wuality may fall below 100 percent |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `unitscycles` | numeric | yes | number | Units by Cycles | The Units by Cycles are defined for process type  Flow Repetitive Dedicated and  indicated the product to be manufactured on a production line for duration unit. |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `overlapunits` | numeric | yes | number | Overlap Units | Overlap Units are number of units that must be completed before they are moved the next activity |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_workflow_uu` | character varying(36) | yes | text | AD_Workflow_UU | AD_Workflow_UU |  |
| [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `ad_workflowprocessor_id` | numeric(10,0) | no | identifier | Workflow Processor | Workflow Processor Server |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `frequencytype` | character(1) | yes | text |  |  |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `frequency` | numeric(10,0) | yes | number |  |  |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `datenextrun` | timestamp without time zone | yes | timestamp | Date Next Run | Date the process will run next |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `supervisor_id` | numeric(10,0) | no | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `keeplogdays` | numeric(10,0) | no | number | Days to keep Log | Number of days to keep the log entries |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `inactivityalertdays` | numeric(10,0) | yes | number | Inactivity Alert Days | Send Alert when there is no activity after days (0= no alert) |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `reminddays` | numeric(10,0) | yes | number | Reminder Days | Days between sending Reminder Emails for a due or inactive Document |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `alertoverpriority` | numeric(10,0) | yes | number | Alert over Priority | Send alert email when over priority |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `ad_workflowprocessor_uu` | character varying(36) | yes | text | AD_WorkflowProcessor_UU | AD_WorkflowProcessor_UU |  |
| [AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md) | `ad_schedule_id` | numeric(10,0) | no | identifier | Schedule | Schedule | → [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `ad_workflow_id` | numeric(10,0) | no | identifier | Workflow | Workflow or combination of tasks | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `isreadwrite` | character(1) | no | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKFLOW_ACCESS](../../source/data-model/ad/ad_workflow_access.md) | `ad_workflow_access_uu` | character varying(36) | yes | text | AD_Workflow_Access_UU | AD_Workflow_Access_UU |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `ad_workflow_id` | numeric(10,0) | no | identifier |  |  | → [AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md) |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `help` | text | yes | text |  |  |  |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_WORKFLOW_TRL](../../source/data-model/ad/ad_workflow_trl.md) | `ad_workflow_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `ad_zoomcondition_id` | numeric(10,0) | no | identifier | Zoom condition | Zoom condition |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `ad_zoomcondition_uu` | character varying(36) | yes | text | AD_ZoomCondition_UU | AD_ZoomCondition_UU |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `zoomlogic` | character varying(2000) | yes | text | Zoom Logic | the result determines if the zoom condition is applied |  |
| [AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
