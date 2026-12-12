---
title: "Data dictionary — AD (4 of 5)"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.f07153
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — AD (4 of 5)

Every column of area **AD**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `ad_sequence_id` | numeric(10,0) | no | identifier | Sequence | Document Sequence | → [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `documentno` | character varying(30) | no | identifier | Document No | Document sequence number of the document |  |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_SEQUENCE_AUDIT](../../source/data-model/ad/ad_sequence_audit.md) | `ad_sequence_audit_uu` | character varying(36) | yes | text | AD_Sequence_Audit_UU | AD_Sequence_Audit_UU |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `ad_sequence_id` | numeric(10,0) | no | identifier | Sequence | Document Sequence | → [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md) |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `calendaryearmonth` | character varying(6) | no | identifier |  |  |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `currentnext` | numeric(10,0) | no | number | Current Next | The next number to be used |  |
| [AD_SEQUENCE_NO](../../source/data-model/ad/ad_sequence_no.md) | `ad_sequence_no_uu` | character varying(36) | yes | text | AD_Sequence_No_UU | AD_Sequence_No_UU |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `ad_session_id` | numeric(10,0) | no | identifier | Session | User Session Online or Web |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `websession` | character varying(40) | yes | text | Web Session | Web Session ID |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `remote_addr` | character varying(60) | yes | text | Remote Addr | Remote Address |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `remote_host` | character varying(120) | yes | text | Remote Host | Remote host Info |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N` |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `description` | character varying(2000) | yes | text | Description | Optional short description of the record |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `logindate` | timestamp without time zone | yes | timestamp | Login date | Login date |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `ad_session_uu` | character varying(36) | yes | text | AD_Session_UU | AD_Session_UU |  |
| [AD_SESSION](../../source/data-model/ad/ad_session.md) | `servername` | character varying(80) | yes | text | Server Name | Server Name |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `ad_smtp_id` | numeric(10,0) | no | identifier | SMTP Server | SMTP Server |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `ad_smtp_uu` | character varying(36) | yes | text | AD_SMTP_UU | AD_SMTP_UU |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `emailtest` | character(1) | yes | text | EMail Test | Test EMail |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `issecuresmtp` | character(1) | no | flag | SMTP SSL/TLS | Use SSL/TLS for SMTP | `Y`, `N`<br>check `issecuresmtp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `issmtpauthorization` | character(1) | no | flag | SMTP Authentication | Your mail server requires Authentication | `Y`, `N`<br>check `issmtpauthorization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `requestuser` | character varying(60) | yes | text | Request User | User Name (ID) of the email owner |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `requestuserpw` | character varying(255) | yes | text | Request User Password | Password of the user name (ID) for mail processing |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `smtphost` | character varying(60) | yes | text | Mail Host | Hostname of Mail Server for SMTP and IMAP |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `smtpport` | numeric(10,0) | yes | number | SMTP Port | SMTP Port Number |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SMTP](../../source/data-model/ad/ad_smtp.md) | `usedbyemailordomain` | character varying(255) | yes | text | Used by email or domain | Used by email or domain |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `ad_statusline_id` | numeric(10,0) | no | identifier | Status Line | Status Line |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `ad_statusline_uu` | character varying(36) | yes | text | AD_StatusLine_UU | AD_StatusLine_UU |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `ad_message_id` | numeric(10,0) | no | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `sqlstatement` | character varying(2000) | no | text | SQL Expression/Statement | SQL Expression/Statement |  |
| [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) | `ad_style_id` | numeric(10,0) | yes | identifier | Style | CSS style for field and label | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_statuslineusedin_id` | numeric(10,0) | no | identifier | AD_StatusLineUsedIn | AD_StatusLineUsedIn |  |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_statuslineusedin_uu` | character varying(36) | yes | text | AD_StatusLineUsedIn_UU | AD_StatusLineUsedIn_UU |  |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_statusline_id` | numeric(10,0) | no | identifier | Status Line | Status Line | → [AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `createdby` | numeric(10,0) | no | identifier | Created By | User who created this records | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `isstatusline` | character(1) | no | flag | Status Line | Defines if this record refers to a status line or to a help widget | `Y`, `N`<br>check `isstatusline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `entitytype` | character varying(40) | yes | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `ad_storageprovider_id` | numeric(10,0) | no | identifier | Storage Provider | Storage Provider |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `ad_storageprovider_uu` | character varying(36) | yes | text | AD_StorageProvider_UU | AD_StorageProvider_UU |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `folder` | character varying(255) | yes | text | Folder | A folder on a local or remote system to store data into |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `method` | character varying(60) | yes | code | Method | Method | `DB` = Database; `DB_LOB` = Database with Large Object Support; `FileSystem` = File System |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `password` | character varying(255) | yes | text |  |  |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `url` | character varying(225) | yes | text | URL | Full URL address - e.g. http://www.idempiere.org |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `username` | character varying(60) | yes | text | User Name | User Name |  |
| [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N`<br>check `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `ad_style_id` | numeric(10,0) | no | identifier | Style | CSS style for field and label |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `ad_style_uu` | character varying(36) | no | text | Style | CSS Style for field and label |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_STYLE](../../source/data-model/ad/ad_style.md) | `iswrapwithspan` | character(1) | no | flag | Wrap With Span | Wrap content in Span and apply the Style to it. | `Y`, `N`<br>check `iswrapwithspan = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `ad_style_id` | numeric(10,0) | no | identifier | Style | CSS style for field and label | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `ad_styleline_id` | numeric(10,0) | no | identifier | Style Line | CSS Style Line |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `ad_styleline_uu` | character varying(36) | no | text | Style Line | CSS Style Line |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `inlinestyle` | character varying(2000) | no | text | Inline Style | CSS Inline Style |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `line` | numeric(10,0) | no | number | Line No | Unique line for this document |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `theme` | character varying(60) | yes | text | Theme | Theme name |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_STYLELINE](../../source/data-model/ad/ad_styleline.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `ad_sysconfig_id` | numeric(10,0) | no | identifier | System Configurator | System Configurator |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `name` | character varying(50) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `value` | character varying(4000) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `configurationlevel` | character(1) | yes | code | Configuration Level | Configuration Level for this parameter | `C` = Client; `O` = Organization; `S` = System |
| [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md) | `ad_sysconfig_uu` | character varying(36) | yes | text | AD_SysConfig_UU | AD_SysConfig_UU |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `ad_system_id` | numeric(10,0) | no | identifier | System | System Definition |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `username` | character varying(60) | no | text | User Name | User Name |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `info` | character varying(255) | yes | text | Info | Information |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `version` | character varying(20) | yes | text | Version | Version of the table definition |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `releaseno` | character varying(10) | yes | text | Release No | Internal Release Number |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `supportunits` | numeric(10,0) | yes | number | Internal Users | Number of Internal Users for iDempiere Support |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `password` | character varying(20) | yes | text |  |  |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `replicationtype` | character(1) | no | code | Replication Type | Type of Data Replication | `B` = Broadcast; `L` = Local; `M` = Merge; `R` = Reference |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `idrangestart` | numeric | yes | number | ID Range Start | Start of the ID Range used |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `idrangeend` | numeric | yes | number | ID Range End | End if the ID Range used |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `ldaphost` | character varying(60) | yes | text | LDAP URL | Connection String to LDAP server starting with ldap:// |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `customprefix` | character varying(60) | yes | text | Custom Prefix | Prefix for Custom entities |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `isjustmigrated` | character(1) | yes | flag | Just Migrated | Value set by Migration for post-Migration tasks. | `Y`, `N` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `dbinstance` | character varying(60) | yes | text | Database Name | Database Name |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `dbaddress` | character varying(255) | yes | text | DB Address | JDBC URL of the database server |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `noprocessors` | numeric(10,0) | yes | number | Processors | Number of Database Processors |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `summary` | character varying(255) | yes | text | Summary | Textual summary of this request |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `encryptionkey` | character varying(255) | yes | text | Encryption Class | Encryption Class used for securing data content |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `ldapdomain` | character varying(255) | yes | text | LDAP Domain | Directory service domain name - e.g. idempiere.org |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `isautoerrorreport` | character(1) | no | flag | Error Reporting | Automatically report Errors | `Y`, `N` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `supportexpdate` | timestamp without time zone | yes | timestamp | Support Expires | Date when the iDempiere support expires |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `supportemail` | character varying(60) | yes | text | Support EMail | EMail address to send support information and updates to |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `isallowstatistics` | character(1) | no | flag | Maintain Statistics | Maintain general statistics | `Y`, `N` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `statisticsinfo` | character varying(60) | yes | text | Statistics | Information to help profiling the system for solving support issues |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `profileinfo` | character varying(4000) | yes | text | Profile | Information to help profiling the system for solving support issues |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `oldname` | character varying(60) | yes | text | Old Name | Old Name |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `systemstatus` | character(1) | no | code | System Status | Status of the system - Support priority depends on system status | `E` = Evaluation; `I` = Implementation; `P` = Production |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `isfailonmissingmodelvalidator` | character(1) | no | flag | Fail on Missing Model Validator | Fail on Missing Model Validator | `Y`, `N`<br>check `isfailonmissingmodelvalidator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `lastbuildinfo` | character varying(255) | yes | text | Last Build Info | Last Build Info |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `isfailonbuilddiffer` | character(1) | no | flag | Fail if Build Differ | Fail if Build Differ | `Y`, `N`<br>check `isfailonbuilddiffer = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `ad_system_uu` | character varying(36) | yes | text | AD_System_UU | AD_System_UU |  |
| [AD_SYSTEM](../../source/data-model/ad/ad_system.md) | `lastmigrationscriptapplied` | character varying(255) | yes | text | Last Migration Script Applied | Register of the filename for the last migration script applied on this database |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_tab_id` | numeric(10,0) | no | identifier | Tab | Tab within a Window |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_window_id` | numeric(10,0) | no | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `tablevel` | numeric(10,0) | no | number | Tab Level | Hierarchical Tab Level (0 = top) |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `issinglerow` | character(1) | no | flag | Single Row Layout | Default for toggle between Single- and Multi-Row (Grid) Layout | `Y`, `N`<br>check `issinglerow = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `isinfotab` | character(1) | yes | flag | Accounting Tab | This Tab contains accounting information | `Y`, `N`<br>check `isinfotab = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `istranslationtab` | character(1) | no | flag | Translation Tab | This Tab contains translation information | `Y`, `N`<br>check `istranslationtab = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `hastree` | character(1) | no | flag | Has Tree | Window has Tree Graph | `Y`, `N`<br>check `hastree = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `orderbyclause` | character varying(2000) | yes | text | Sql ORDER BY | Fully qualified ORDER BY clause |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `commitwarning` | character varying(2000) | yes | text | Commit Warning | Warning displayed when saving |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `importfields` | character(1) | yes | text | Import Fields | Create Fields from Table Columns |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_columnsortorder_id` | numeric(10,0) | yes | identifier | Order Column | Column determining the order | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_columnsortyesno_id` | numeric(10,0) | yes | identifier | Included Column | Column determining if a Table Column is included in Ordering | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `issorttab` | character(1) | no | flag | Order Tab | The Tab determines the Order | `Y`, `N` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `included_tab_id` | numeric(10,0) | yes | identifier | Included Tab | Included Tab in this Tab (Master Detail) | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `isinsertrecord` | character(1) | no | flag | Insert Record | The user can insert a new Record | `Y`, `N` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `isadvancedtab` | character(1) | no | flag | Advanced Tab | This Tab contains advanced Functionality | `Y`, `N` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `parent_column_id` | numeric(10,0) | yes | identifier | Parent Column | The link column on the parent tab. | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_tab_uu` | character varying(36) | yes | text | AD_Tab_UU | AD_Tab_UU |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `treedisplayedon` | character(1) | no | code | Tree displayed | The tree can be displayed on master tab, detail tab or both | `B` = Both; `D` = Detail Tab; `M` = Master Tab |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `maxqueryrecords` | numeric(10,0) | yes | number | Max Query Records | If defined, you cannot query more records as defined - the query criteria needs to be changed to query less records |  |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `islookuponlyselection` | character(1) | yes | flag | Lookup Only Selection Columns | When defined to true Lookup panel will display only selection columns. Default to false. | `Y`, `N`<br>check `islookuponlyselection = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `isallowadvancedlookup` | character(1) | yes | flag | Allow Advanced Lookup | Allow Advanced Lookup | `Y`, `N`<br>check `isallowadvancedlookup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ad_tabtype` | character varying(40) | yes | code | Tab Type | Defines Tab Type | `FORM` = Form; `SORT` = Sort |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `ishighvolume` | character(1) | yes | code | High Volume | Use Search instead of Pick list | `N` = No; `Y` = Yes |
| [AD_TAB](../../source/data-model/ad/ad_tab.md) | `deleteconfirmationlogic` | character varying(255) | yes | text | Delete Confirmation Logic | Delete Confirmation Logic |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `tablename` | character varying(60) | no | text | DB Table Name | Name of the table in the database |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `isview` | character(1) | no | flag | View | This is a view | `Y`, `N`<br>check `isview = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `accesslevel` | character(1) | no | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `loadseq` | numeric(10,0) | yes | number | Sequence | Sequence |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `issecurityenabled` | character(1) | no | flag | Security enabled | If security is enabled, user access to data can be restricted via Roles | `Y`, `N`<br>check `issecurityenabled = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `isdeleteable` | character(1) | no | flag | Records deletable | Indicates if records can be deleted from the database | `Y`, `N`<br>check `isdeleteable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ishighvolume` | character(1) | no | flag | High Volume | Use Search instead of Pick list | `Y`, `N`<br>check `ishighvolume = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `importtable` | character(1) | yes | text | Import Table | Import Table Columns from Database |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ischangelog` | character(1) | no | flag | Maintain Change Log | Maintain a log of changes | `Y`, `N` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `replicationtype` | character(1) | no | code | Replication Type | Type of Data Replication | `B` = Broadcast; `L` = Local; `M` = Merge; `R` = Reference |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `po_window_id` | numeric(10,0) | yes | identifier | PO Window | Purchase Order Window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `copycolumnsfromtable` | character varying(1) | yes | text | Copy Columns From Table | Copy Columns From Table |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `iscentrallymaintained` | character(1) | yes | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ad_table_uu` | character varying(36) | yes | text | AD_Table_UU | AD_Table_UU |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `databaseviewdrop` | character(1) | yes | text | Drop view | Drop view |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `copycomponentsfromview` | character(1) | yes | text | Copy Components From View | Copy Components From View |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `createwindowfromtable` | character(1) | yes | text | Create Window From Table | Create Window From Table |  |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `isshowindrilloptions` | character(1) | yes | flag | Show In Drill Options | This parameter enables the table to be displayed in Drill Assistant - Table tab | `Y`, `N`<br>check `isshowindrilloptions = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `ispartition` | character(1) | no | flag | Partition | This is a partitioned table | `Y`, `N`<br>check `ispartition = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE](../../source/data-model/ad/ad_table.md) | `createpartition` | character(1) | yes | text | Create/update partition | Process which create or update table partitions based on the table and column records |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `AD_Client_ID` | NUMERIC(10) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `AD_Org_ID` | NUMERIC(10) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `AD_Table_ID` | NUMERIC(10) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `AD_TableAttribute_ID` | NUMERIC(10) | no | identifier | AD_TableAttribute_ID | AD_TableAttribute_ID |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `AD_TableAttribute_UU` | VARCHAR(36) | yes | text | AD_TableAttribute_UU | AD_TableAttribute_UU |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `Created` | TIMESTAMP | yes | timestamp | Created | Date this record was created |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `CreatedBy` | NUMERIC(10) | yes | number | Created By | User who created this records |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `IsActive` | CHAR(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `IsActive IN ('Y', 'N')` |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `M_Attribute_ID` | NUMERIC(10) | yes | identifier | Attribute | Product Attribute | → [M_ATTRIBUTE](../../source/data-model/m/m_attribute.md) |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `M_AttributeValue_ID` | NUMERIC(10) | yes | identifier | Attribute Value | Product Attribute Value | → [M_ATTRIBUTEVALUE](../../source/data-model/m/m_attributevalue.md) |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `Record_ID` | NUMERIC(10) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `Updated` | TIMESTAMP | yes | timestamp | Updated | Date this record was updated |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `UpdatedBy` | NUMERIC(10) | yes | number | Updated By | User who updated this records |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `Value` | VARCHAR(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `ValueDate` | TIMESTAMP | yes | timestamp | Value Date | Value Date |  |
| [AD_TABLEATTRIBUTE](../../source/data-model/ad/ad_tableattribute.md) | `ValueNumber` | NUMERIC | yes | number | Value | Numeric Value |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `AD_Table_ID` | NUMERIC(10) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `AD_TableAttributeSet_ID` | NUMERIC(10) | no | identifier | Table Attribute Set | Table Attribute Set |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `AD_TableAttributeSet_UU` | VARCHAR(36) | yes | text | AD_TableAttributeSet_UU | AD_TableAttributeSet_UU |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `Created` | TIMESTAMP | no | timestamp | Created | Date this record was created |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `CreatedBy` | NUMERIC(10) | no | number | Created By | User who created this records |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `IsActive` | CHAR(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `IsActive IN ('Y', 'N')` |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `M_AttributeSet_ID` | NUMERIC(10) | no | identifier | Attribute Set | Product Attribute Set | → [M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md) |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `Updated` | TIMESTAMP | no | timestamp | Updated | Date this record was updated |  |
| [AD_TABLEATTRIBUTESET](../../source/data-model/ad/ad_tableattributeset.md) | `UpdatedBy` | NUMERIC(10) | no | number | Updated By | User who updated this records |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `ad_tableindex_id` | numeric(10,0) | no | identifier | Table Index | Table Index |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `ad_tableindex_uu` | character varying(36) | yes | text | AD_TableIndex_UU | AD_TableIndex_UU |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `iscreateconstraint` | character(1) | no | flag | Create Constraint | Create Constraint | `Y`, `N`<br>check `iscreateconstraint = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `isunique` | character(1) | no | flag | Unique | Unique | `Y`, `N`<br>check `isunique = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `name` | character varying(63) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `ad_message_id` | numeric(10,0) | yes | identifier | Message | System Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `tableindexdrop` | character(1) | yes | text | Drop table index | Drop table index |  |
| [AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md) | `iskey` | character(1) | no | flag | Key column | This column is the key in this table | `Y`, `N`<br>check `iskey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ad_client_id` | numeric(10,0) | yes | identifier | Tenant | Tenant for this installation. |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ad_org_id` | numeric(10,0) | yes | identifier | Organization | Organizational entity within tenant |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ad_tablepartition_id` | numeric(10,0) | no | identifier | Table Partition | Database Table Partition information |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ad_tablepartition_uu` | character varying(36) | yes | text | AD_TablePartition_UU | AD_TablePartition_UU |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `expressionpartition` | character varying(250) | no | text | Expression | SQL clause for partition |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `name` | character varying(63) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ad_column_id` | numeric(10,0) | no | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `ispartitionattached` | character(1) | no | flag | Attached | Partition attached to table | `Y`, `N`<br>check `ispartitionattached = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) | `parent_tablepartition_id` | numeric(10,0) | yes | identifier | Parent Partition | Parent table partition | → [AD_TABLEPARTITION](../../source/data-model/ad/ad_tablepartition.md) |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `ad_tablevalrule_uu` | character varying(36) | yes | text | AD_TableValRule_UU | AD_TableValRule_UU |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `code` | character varying(4000) | no | text | Validation code | Validation Code |  |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_TABLEVALRULE](../../source/data-model/ad/ad_tablevalrule.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `accesstyperule` | character(1) | no | identifier | Access Type | The type of access for this rule | `A` = Accessing; `E` = Exporting; `R` = Reporting |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `iscanreport` | character(1) | no | text |  |  | check `iscanreport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `iscanexport` | character(1) | no | text |  |  | check `iscanexport = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `isexclude` | character(1) | no | flag | Exclude | Exclude access to the data - if not selected Include access to the data | `Y`, `N`<br>check `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md) | `ad_table_access_uu` | character varying(36) | yes | text | AD_Table_Access_UU | AD_Table_Access_UU |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `ad_rule_id` | numeric(10,0) | no | identifier | Rule | Rule | → [AD_RULE](../../source/data-model/ad/ad_rule.md) |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `ad_table_scriptvalidator_id` | numeric(10,0) | no | identifier | Table Script Validator | Table Script Validator |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `eventmodelvalidator` | character varying(4) | no | code | Event Model Validator | Event Model Validator | `DAAC` = Document After Reactivate; `DACL` = Document After Close; `DACO` = Document After Complete; `DAPO` = Document After Post; `DAPR` = Document After Prepare; `DARA` = Document After Reverse Accrual; `DARC` = Document After Reverse Correct; `DAVO` = Document After Void; [and 17 more](../../source/data-model/ad/ad_table_scriptvalidator.md#codes) |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TABLE_SCRIPTVALIDATOR](../../source/data-model/ad/ad_table_scriptvalidator.md) | `ad_table_scriptvalidator_uu` | character varying(36) | yes | text | AD_Table_ScriptValidator_UU | AD_Table_ScriptValidator_UU |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `ad_table_id` | numeric(10,0) | no | identifier |  |  | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TABLE_TRL](../../source/data-model/ad/ad_table_trl.md) | `ad_table_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `ad_tab_customization_id` | numeric(10,0) | no | identifier | Tab Customization | Tab Customization |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `custom` | character varying(2000) | no | text | Custom | Custom |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `ad_tab_customization_uu` | character varying(36) | yes | text | AD_Tab_Customization_UU | AD_Tab_Customization_UU |  |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `isdisplayedgrid` | character(1) | yes | code | Show in Grid | Show in Grid | `N` = No; `Y` = Yes |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `isquickform` | character(1) | yes | flag | Quick Form | Display in Quick Form | `Y`, `N`<br>check `isquickform = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md) | `isautohideemptycolumn` | character(1) | yes | code | Auto Hide Empty Column | Auto Hide Empty Column | `N` = No; `Y` = Yes |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `ad_tab_id` | numeric(10,0) | no | identifier |  |  | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `commitwarning` | character varying(2000) | yes | text |  |  |  |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TAB_TRL](../../source/data-model/ad/ad_tab_trl.md) | `ad_tab_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `ad_task_id` | numeric(10,0) | no | identifier | OS Task | Operation System Task |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `accesslevel` | character(1) | no | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `os_command` | character varying(2000) | no | text | OS Command | Operating System Command |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `isserverprocess` | character(1) | yes | text |  |  |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `ad_task_uu` | character varying(36) | yes | text | AD_Task_UU | AD_Task_UU |  |
| [AD_TASK](../../source/data-model/ad/ad_task.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `ad_taskinstance_id` | numeric(10,0) | no | identifier | Task Instance | Task Instance |  |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `updatedby` | numeric(10,0) | yes | number | Updated By | User who updated this records |  |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `ad_task_id` | numeric(10,0) | no | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md) | `ad_taskinstance_uu` | character varying(36) | yes | text | AD_TaskInstance_UU | AD_TaskInstance_UU |  |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `ad_task_id` | numeric(10,0) | no | identifier | OS Task | Operation System Task | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `isreadwrite` | character(1) | no | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TASK_ACCESS](../../source/data-model/ad/ad_task_access.md) | `ad_task_access_uu` | character varying(36) | yes | text | AD_Task_Access_UU | AD_Task_Access_UU |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `ad_task_id` | numeric(10,0) | no | identifier |  |  | → [AD_TASK](../../source/data-model/ad/ad_task.md) |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TASK_TRL](../../source/data-model/ad/ad_task_trl.md) | `ad_task_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `actionclassname` | character varying(255) | yes | text | Service Component Name | The service component name that implements the interface for toolbar actions |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `actionname` | character varying(60) | yes | text | Action Name | Action name on the toolbar |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `ad_toolbarbutton_id` | numeric(10,0) | no | identifier | ToolBar Button | ToolBar Button |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `classname` | character varying(255) | yes | text |  |  |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `componentname` | character varying(255) | no | text | Component Name | Component Name |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `iscustomization` | character(1) | no | flag | Customization | The change is a customization of the data dictionary and can be applied after Migration | `Y`, `N`<br>check `iscustomization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `keystroke_keycode` | numeric(10,0) | yes | number | Key Code | Key Code for shortcuts |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `keystroke_modifiers` | numeric(10,0) | yes | number | Keystroke Modifiers | Keystroke Modifiers for shortcuts |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `ad_toolbarbutton_uu` | character varying(36) | yes | text | AD_ToolBarButton_UU | AD_ToolBarButton_UU |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `action` | character(1) | no | code | Action | Indicates the Action to be performed | `B` = Workbench; `D` = Detail; `F` = WorkFlow; `I` = Info; `P` = Process; `R` = Report; `T` = Task; `W` = Window; [and 1 more](../../source/data-model/ad/ad_toolbarbutton.md#codes) |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `isadvancedbutton` | character(1) | no | flag | Advanced Button | This Button contains advanced Functionality | `Y`, `N`<br>check `isadvancedbutton = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `isaddseparator` | character(1) | no | flag | Add Separator | Add Separator | `Y`, `N`<br>check `isaddseparator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `isshowmore` | character(1) | yes | flag | Group in show more | Group in show more | `Y`, `N`<br>check `isshowmore = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) | `pressedlogic` | character varying(2000) | yes | text | Pressed Logic | Pressed Logic |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `action` | character(1) | no | code | Action | Indicates the Action to be performed | `B` = Workbench; `D` = Detail; `F` = WorkFlow; `I` = Info; `P` = Process; `R` = Report; `T` = Task; `W` = Window; [and 1 more](../../source/data-model/ad/ad_toolbarbuttonrestrict.md#codes) |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_toolbarbutton_id` | numeric(10,0) | yes | identifier | ToolBar Button | ToolBar Button | → [AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md) |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_toolbarbuttonrestrict_id` | numeric(10,0) | no | identifier | ToolBar Button Restrict | ToolBar Button Restrict |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_toolbarbuttonrestrict_uu` | character varying(36) | yes | text | AD_ToolBarButtonRestrict_UU | AD_ToolBarButtonRestrict_UU |  |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `isexclude` | character(1) | no | flag | Exclude | Exclude access to the data - if not selected Include access to the data | `Y`, `N`<br>check `isexclude = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | `ad_tab_id` | numeric(10,0) | yes | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `treetype` | character(2) | no | code | Type \| Area | Element this tree is built on (i.e Product, Business Partner) | `AY` = Activity; `BB` = BoM; `BP` = BPartner; `CC` = CM Container; `CM` = CM Media; `CS` = CM Container Stage; `CT` = CM Template; `EV` = Element Value; [and 12 more](../../source/data-model/ad/ad_tree.md#codes) |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `isallnodes` | character(1) | no | flag | All Nodes | All Nodes are included (Complete Tree) | `Y`, `N`<br>check `isallnodes = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `ad_tree_uu` | character varying(36) | yes | text | AD_Tree_UU | AD_Tree_UU |  |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `istreedrivenbyvalue` | character(1) | no | flag | Driven by Search Key | Driven by Search Key | `Y`, `N`<br>check `istreedrivenbyvalue = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `isloadallnodesimmediately` | character(1) | no | flag | Loads directly all nodes | If checked, all nodes are loaded before tree is displayed | `Y`, `N`<br>check `isloadallnodesimmediately = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `isvaluedisplayed` | character(1) | no | flag | Display Value | Displays Value column with the Display column | `Y`, `N`<br>check `isvaluedisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE](../../source/data-model/ad/ad_tree.md) | `parent_column_id` | numeric(10,0) | yes | identifier | Parent Column | The link column on the parent tab. | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `node_id` | numeric(10,0) | no | identifier | Node |  |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `ad_client_id` | numeric(10,0) | no | identifier | Client | Client/Tenant for this installation. |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within client |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `ad_treebar_uu` | character varying(36) | yes | text | AD_TreeBar_UU |  |  |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `isfavourite` | character(1) | no | flag | Favourite | This record is a favourite | `Y`, `N`<br>check `isfavourite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREEBAR](../../source/data-model/ad/ad_treebar.md) | `loginopenseqno` | numeric(10,0) | yes | number | Login automatic open sequence | Determine the order items will be automatically opened when user logs in |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `parent_id` | numeric(10,0) | yes | identifier | Parent | Parent of Entity |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODE](../../source/data-model/ad/ad_treenode.md) | `ad_treenode_uu` | character varying(36) | yes | text | AD_TreeNode_UU | AD_TreeNode_UU |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `parent_id` | numeric(10,0) | yes | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEBP](../../source/data-model/ad/ad_treenodebp.md) | `ad_treenodebp_uu` | character varying(36) | yes | text | AD_TreeNodeBP_UU | AD_TreeNodeBP_UU |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODECMC](../../source/data-model/ad/ad_treenodecmc.md) | `ad_treenodecmc_uu` | character varying(36) | yes | text | AD_TreeNodeCMC_UU | AD_TreeNodeCMC_UU |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md) | `ad_treenodecmm_uu` | character varying(36) | yes | text | AD_TreeNodeCMM_UU | AD_TreeNodeCMM_UU |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODECMS](../../source/data-model/ad/ad_treenodecms.md) | `ad_treenodecms_uu` | character varying(36) | yes | text | AD_TreeNodeCMS_UU | AD_TreeNodeCMS_UU |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODECMT](../../source/data-model/ad/ad_treenodecmt.md) | `ad_treenodecmt_uu` | character varying(36) | yes | text | AD_TreeNodeCMT_UU | AD_TreeNodeCMT_UU |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `parent_id` | numeric(10,0) | yes | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEMM](../../source/data-model/ad/ad_treenodemm.md) | `ad_treenodemm_uu` | character varying(36) | yes | text | AD_TreeNodeMM_UU | AD_TreeNodeMM_UU |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `parent_id` | numeric(10,0) | yes | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEPR](../../source/data-model/ad/ad_treenodepr.md) | `ad_treenodepr_uu` | character varying(36) | yes | text | AD_TreeNodePR_UU | AD_TreeNodePR_UU |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEU1](../../source/data-model/ad/ad_treenodeu1.md) | `ad_treenodeu1_uu` | character varying(36) | yes | text | AD_TreeNodeU1_UU | AD_TreeNodeU1_UU |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEU2](../../source/data-model/ad/ad_treenodeu2.md) | `ad_treenodeu2_uu` | character varying(36) | yes | text | AD_TreeNodeU2_UU | AD_TreeNodeU2_UU |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEU3](../../source/data-model/ad/ad_treenodeu3.md) | `ad_treenodeu3_uu` | character varying(36) | yes | text | AD_TreeNodeU3_UU | AD_TreeNodeU3_UU |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `ad_tree_id` | numeric(10,0) | no | identifier | Tree | Identifies a Tree | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `node_id` | numeric(10,0) | no | identifier | Node | Node |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `parent_id` | numeric(10,0) | no | identifier | Parent | Parent of Entity |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREENODEU4](../../source/data-model/ad/ad_treenodeu4.md) | `ad_treenodeu4_uu` | character varying(36) | yes | text | AD_TreeNodeU4_UU | AD_TreeNodeU4_UU |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `ad_tree_favorite_id` | numeric(10,0) | no | identifier | Favorite Tree | Favorite Tree |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `ad_tree_favorite_uu` | character varying(36) | yes | text | Favorite Tree | Favorite Tree |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `created` | timestamp without time zone | yes | timestamp | Created | Date this record was created |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `createdby` | numeric(10,0) | yes | number | Created By | User who created this records |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `updated` | timestamp without time zone | yes | timestamp | Updated | Date this record was updated |  |
| [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `ad_menu_id` | numeric(10,0) | yes | identifier | Menu | Identifies a Menu | → [AD_MENU](../../source/data-model/ad/ad_menu.md) |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `ad_tree_favorite_id` | numeric(10,0) | no | identifier | Favorite Tree | Favorite Tree | → [AD_TREE_FAVORITE](../../source/data-model/ad/ad_tree_favorite.md) |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `ad_tree_favorite_node_id` | numeric(10,0) | no | identifier | Favorite Node Tree | Favorite Node Tree |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `ad_tree_favorite_node_uu` | character varying(36) | yes | text | Favorite Node Tree | Favorite Node Tree |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `iscollapsible` | character(1) | no | flag | Collapsible | Flag to indicate the state of the dashboard panel | `Y`, `N`<br>check `iscollapsible = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `issummary` | character(1) | no | flag | Summary Level | This is a summary entity | `Y`, `N`<br>check `issummary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `name` | character varying(120) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `parent_id` | numeric(10,0) | yes | identifier | Parent | Parent of Entity | → [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `isfavourite` | character(1) | no | flag | Favourite | This record is a favourite | `Y`, `N`<br>check `isfavourite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md) | `loginopenseqno` | numeric(10,0) | yes | number | Login automatic open sequence | Determine the order items will be automatically opened when user logs in |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `password` | character varying(1024) | yes | text |  |  | check `isnopasswordreset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `email` | character varying(60) | yes | text | EMail Address | Electronic Mail Address |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `supervisor_id` | numeric(10,0) | yes | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `emailuser` | character varying(60) | yes | text | EMail User ID | User Name (ID) in the Mail System |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `emailuserpw` | character varying(255) | yes | text | EMail User Password | Password of your email user id |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `c_bpartner_location_id` | numeric(10,0) | yes | identifier | Partner Location | Identifies the (ship to) address for this Business Partner | → [C_BPARTNER_LOCATION](../../source/data-model/c/c_bpartner_location.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `c_greeting_id` | numeric(10,0) | yes | identifier | Greeting | Greeting to print on correspondence | → [C_GREETING](../../source/data-model/c/c_greeting.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `title` | character varying(40) | yes | text | Title | Name this entity is referred to as |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `comments` | character varying(2000) | yes | text | Comments | Comments or additional information |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `phone` | character varying(40) | yes | text | Phone | Identifies a telephone number |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `phone2` | character varying(40) | yes | text | 2nd Phone | Identifies an alternate telephone number. |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `fax` | character varying(40) | yes | text | Fax | Facsimile number |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `lastcontact` | timestamp without time zone | yes | timestamp | Last Contact | Date this individual was last contacted |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `lastresult` | character varying(255) | yes | text | Last Result | Result of last contact |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `birthday` | timestamp without time zone | yes | timestamp | Birthday | Birthday or Anniversary day |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ad_orgtrx_id` | numeric(10,0) | yes | identifier | Trx Organization | Performing or initiating organization |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `emailverify` | character varying(40) | yes | text | Verification Info | Verification information of EMail Address |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `emailverifydate` | timestamp without time zone | yes | timestamp | EMail Verify | Date Email was verified |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `notificationtype` | character(1) | no | code | Notification Type | Type of Notifications | `B` = EMail+Notice; `E` = EMail; `N` = Notice; `X` = None |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isfullbpaccess` | character(1) | no | flag | Full BP Access | The user/contact has full access to Business Partner information and resources | `Y`, `N` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `c_job_id` | numeric(10,0) | yes | identifier | Position | Job Position | → [C_JOB](../../source/data-model/c/c_job.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ldapuser` | character varying(60) | yes | text | LDAP User Name | User Name used for authorization via LDAP (directory) services |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `connectionprofile` | character(1) | yes | text |  |  |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `value` | character varying(40) | yes | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `userpin` | character varying(20) | yes | text | User PIN | User PIN |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isinpayroll` | character(1) | no | flag | Is In Payroll | Defined if any User Contact will be used for Calculate Payroll | `Y`, `N`<br>check `isinpayroll = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ad_user_uu` | character varying(36) | yes | text | AD_User_UU | AD_User_UU |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ismenuautoexpand` | character(1) | yes | code | Auto expand menu | If ticked, the menu is automatically expanded | `N` = No; `Y` = Yes<br>check `ismenuautoexpand = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `salt` | character varying(16) | yes | text | Salt | Random data added to improve password hash effectiveness |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `islocked` | character(1) | no | flag | Locked | Locked | `Y`, `N`<br>check `islocked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `dateaccountlocked` | timestamp without time zone | yes | timestamp | Date Account Locked | Date Account Locked |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `failedlogincount` | numeric(10,0) | no | number | Failed Login Count | Failed Login Count |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `datepasswordchanged` | timestamp without time zone | yes | timestamp | Date Password Changed | Date Password Changed |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `datelastlogin` | timestamp without time zone | yes | timestamp | Date Last Login | Date Last Login |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isnopasswordreset` | character(1) | no | flag | No Password Reset | No Password Reset | `Y`, `N`<br>check `isnopasswordreset = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isexpired` | character(1) | no | flag | Expired | Expired | `Y`, `N`<br>check `isexpired = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `securityquestion` | character varying(1024) | yes | text | Security Question | Security Question |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `answer` | character varying(1024) | yes | text | Answer | Answer |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `issaleslead` | character(1) | no | flag | Sales Lead | This contact is a sales lead | `Y`, `N`<br>check `issaleslead = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `c_location_id` | numeric(10,0) | yes | identifier | Address | Location or Address | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `leadsource` | character varying(10) | yes | code | Lead Source | The source of this lead/opportunity | `CC` = Cold Call; `CN` = Conference; `EC` = Existing Customer; `EL` = Email; `EM` = Employee; `PT` = Partner; `TS` = Trade Show; `WM` = Word of Mouth; [and 1 more](../../source/data-model/ad/ad_user.md#codes) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `leadstatus` | character varying(10) | yes | code | Lead Status | The status of this lead/opportunity in the sales cycle | `C` = Converted; `E` = Expired; `N` = New; `R` = Recycled; `W` = Working |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `leadsourcedescription` | character varying(255) | yes | text | Lead Source Description | Additional information on the source of this lead/opportunity |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `leadstatusdescription` | character varying(255) | yes | text | Lead Status Description | Additional information on the status of this lead/opportunity |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `c_campaign_id` | numeric(10,0) | yes | identifier | Campaign | Marketing Campaign | → [C_CAMPAIGN](../../source/data-model/c/c_campaign.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `salesrep_id` | numeric(10,0) | yes | identifier | Sales Representative | Sales Representative or Company Agent | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `bpname` | character varying(60) | yes | text | BP Name | BP Name |  |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `bp_location_id` | numeric(10,0) | yes | identifier | BP Address | Address of the Business Partner | → [C_LOCATION](../../source/data-model/c/c_location.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isaddmailtextautomatically` | character(1) | no | flag | Add Mail Text Automatically | The selected mail template will be automatically inserted when creating an email | `Y`, `N`<br>check `isaddmailtextautomatically = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `r_defaultmailtext_id` | numeric(10,0) | yes | identifier | Default mail template | Default mail template | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isnoexpire` | character(1) | no | flag | No Expire | No Expire | `Y`, `N`<br>check `isnoexpire = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `issupportuser` | character(1) | no | flag | Support User | Support User | `Y`, `N`<br>check `issupportuser = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isbillto` | character(1) | no | flag | Invoice Address | Business Partner Invoice/Bill Address | `Y`, `N`<br>check `isbillto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isshipto` | character(1) | no | flag | Ship Address | Business Partner Shipment Address | `Y`, `N`<br>check `isshipto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `isvendorlead` | character(1) | no | flag | Vendor Lead | This contact is a vendor lead | `Y`, `N`<br>check `isvendorlead = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USER](../../source/data-model/ad/ad_user.md) | `authenticationtype` | character varying(10) | yes | code | Authentication Type | Authentication Type | `AAS` = Application and SSO; `APO` = Application Only; `SSO` = SSO Only |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `ad_userbpaccess_id` | numeric(10,0) | no | identifier | User BP Access | User/contact access to Business Partner information and resources |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `bpaccesstype` | character(1) | no | code | Access Type | Type of Access of the user/contact to Business Partner information and resources | `A` = Assets, Download; `B` = Business Documents; `R` = Requests |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `r_requesttype_id` | numeric(10,0) | yes | identifier | Request Type | Type of request (e.g. Inquiry, Complaint, ..) | → [R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md) |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `docbasetype` | character varying(10) | yes | code | Document Base Type | Logical type of document | `APC` = AP Credit Memo; `API` = AP Invoice; `APP` = AP Payment; `ARC` = AR Credit Memo; `ARF` = AR Pro Forma Invoice; `ARI` = AR Invoice; `ARR` = AR Receipt; `CMA` = Payment Allocation; [and 24 more](../../source/data-model/ad/ad_userbpaccess.md#codes) |
| [AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md) | `ad_userbpaccess_uu` | character varying(36) | yes | text | AD_UserBPAccess_UU | AD_UserBPAccess_UU |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_userdef_field_id` | numeric(10,0) | no | identifier | User defined Field | User defined Field |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_userdef_tab_id` | numeric(10,0) | no | identifier | User defined Tab | User defined Tab | → [AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_field_id` | numeric(10,0) | no | identifier | Field | Field on a database table | → [AD_FIELD](../../source/data-model/ad/ad_field.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isdisplayed` | character(1) | yes | code | Displayed | Determines, if this field is displayed | `N` = No; `Y` = Yes<br>check `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isreadonly` | character(1) | yes | code | Read Only | Field is read only | `N` = No; `Y` = Yes<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `issameline` | character(1) | yes | code | Same Line | Displayed on same line as previous field | `N` = No; `Y` = Yes<br>check `issameline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isupdateable` | character(1) | yes | code | Updatable | Determines, if the field can be updated | `N` = No; `Y` = Yes<br>check `isupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `displaylength` | numeric(10,0) | no | number | Display Length | Length of the display in characters |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `sortno` | numeric(10,0) | no | number | Record Sort No | Determines in what order the records are displayed |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_userdef_field_uu` | character varying(36) | yes | text | AD_UserDef_Field_UU | AD_UserDef_Field_UU |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isalwaysupdateable` | character(1) | yes | code | Always Updatable | The column is always updateable, even if the record is not active or processed | `N` = No; `Y` = Yes |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `mandatorylogic` | character varying(2000) | yes | text | Mandatory Logic | Mandatory Logic |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ismandatory` | character(1) | yes | code | Mandatory | Data entry is required in this column | `N` = No; `Y` = Yes |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `xposition` | numeric(10,0) | yes | number | X Position | Absolute X (horizontal) position in 1/72 of an inch |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `numlines` | numeric(10,0) | yes | number | Number of Lines | Number of lines for a field |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `columnspan` | numeric(10,0) | yes | number | Column Span | Number of column for a box of field |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `istoolbarbutton` | character(1) | yes | code | Toolbar Button | Show the button on the toolbar, the window, or both | `B` = Both; `N` = Window; `Y` = Toolbar |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `vformat` | character varying(255) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_labelstyle_id` | numeric(10,0) | yes | identifier | Label Style | Label CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_fieldstyle_id` | numeric(10,0) | yes | identifier | Field Style | Field CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `pa_dashboardcontent_id` | numeric(10,0) | yes | identifier | Dashboard Content | Dashboard Content | → [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isautocomplete` | character(1) | yes | code | Auto complete | Automatic completion for text fields | `N` = No; `Y` = Yes<br>check `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_val_rule_lookup_id` | numeric(10,0) | yes | identifier | Dynamic Validation (Lookup) | Override Dynamic Validation Rule for Lookup Window | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_fieldgroup_id` | numeric(10,0) | yes | identifier | Field Group | Logical grouping of fields | → [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `seqnogrid` | numeric(10,0) | no | number | Grid Sequence No | Grid Sequence No |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `isdisplayedgrid` | character(1) | yes | code | Show in Grid | Show in Grid | `N` = No; `Y` = Yes |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ad_chart_id` | numeric(10,0) | yes | identifier | Chart | Chart | → [AD_CHART](../../source/data-model/ad/ad_chart.md) |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `alwaysupdatablelogic` | character varying(2000) | yes | text | Always Updatable Logic | Logic to determine if field is Updatable irrespective if record&#039;s active status or processed status. This logic Applicable only if Always Updatable is N. |  |
| [AD_USERDEF_FIELD](../../source/data-model/ad/ad_userdef_field.md) | `ishtml` | character(1) | yes | code | HTML | Text has HTML tags | `N` = No; `Y` = Yes |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_Form_ID` | NUMERIC(10) | no | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_Language` | VARCHAR(6) | yes | text | Language | Language for this entity |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_Role_ID` | NUMERIC(10) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_User_ID` | NUMERIC(10) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_UserDef_Form_ID` | NUMERIC(10) | no | identifier | User defined Form | User defined Form |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `AD_UserDef_Form_UU` | UUID | yes | other | AD_UserDef_Form_UU | AD_UserDef_Form_UU |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `Created` | TIMESTAMP | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `CreatedBy` | NUMERIC(10) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `Description` | VARCHAR(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `Help` | VARCHAR(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `ImageURL` | VARCHAR(120) | yes | text | Image URL | URL of  image |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `IsActive` | CHAR(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `IsActive IN ('Y', 'N')` |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `Name` | VARCHAR(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `Updated` | TIMESTAMP | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_FORM](../../source/data-model/ad/ad_userdef_form.md) | `UpdatedBy` | NUMERIC(10) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_userdef_info_id` | numeric(10,0) | no | identifier | User defined Info Window | User defined Info Window |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_infowindow_id` | numeric(10,0) | no | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_language` | character varying(6) | yes | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_userdef_info_uu` | character varying(36) | yes | text | AD_UserDef_Info_UU | AD_UserDef_Info_UU |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `isshowindashboard` | character(1) | yes | code | Show in Dashboard | Show the dashlet in the dashboard | `N` = No; `Y` = Yes<br>check `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `seqno` | numeric(10,0) | no | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `ad_window_id` | numeric(10,0) | yes | identifier | Window | Data entry or display window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) | `po_window_id` | numeric(10,0) | yes | identifier | PO Window | Purchase Order Window | → [AD_WINDOW](../../source/data-model/ad/ad_window.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_userdef_info_column_id` | numeric(10,0) | no | identifier | User defined Info Column | User defined Info Column |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_infocolumn_id` | numeric(10,0) | no | identifier | Info Column | Info Window Column | → [AD_INFOCOLUMN](../../source/data-model/ad/ad_infocolumn.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_userdef_info_column_uu` | character varying(36) | yes | text | AD_UserDef_Info_Column_UU | AD_UserDef_Info_Column_UU |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `isdisplayed` | character(1) | yes | code | Displayed | Determines, if this field is displayed | `N` = No; `Y` = Yes |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `isquerycriteria` | character(1) | yes | code | Query Criteria | The column is also used as a query criteria | `N` = No; `Y` = Yes |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `queryoperator` | character varying(10) | yes | code | Query Operator | Operator for database query | `!=` = !=; `<` = &lt;; `<=` = &lt;=; `=` = =; `>` = &gt;; `>=` = &gt;=; `LIKE` = Full Like; `Like` = Like |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `queryfunction` | character varying(2000) | yes | text | Query Function | Database function for query |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `seqnoselection` | numeric(10,0) | yes | number | Selection Column Sequence | Selection Column Sequence |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ismandatory` | character(1) | yes | code | Mandatory | Data entry is required in this column | `N` = No; `Y` = Yes |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `isreadonly` | character(1) | yes | code | Read Only | Field is read only | `N` = No; `Y` = Yes |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `inputfieldvalidation` | character varying(2000) | yes | text | Input field validation | Input field validation query |  |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_fieldstyle_id` | numeric(10,0) | yes | identifier | Field Style | Field CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `isautocomplete` | character(1) | yes | code | Auto complete | Automatic completion for text fields | `N` = No; `Y` = Yes |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `ad_userdef_info_id` | numeric(10,0) | no | identifier | User defined Info Window | User defined Info Window | → [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) |
| [AD_USERDEF_INFO_COLUMN](../../source/data-model/ad/ad_userdef_info_column.md) | `isqueryafterchange` | character(1) | yes | code | Query After Change | Issues a query request after the user has made changes to the field | `N` = No; `Y` = Yes |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `ad_userdef_info_related_id` | numeric(10,0) | no | identifier | User defined Info Related | User defined Info Related |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `ad_userdef_info_id` | numeric(10,0) | no | identifier | User defined Info Window | User defined Info Window | → [AD_USERDEF_INFO](../../source/data-model/ad/ad_userdef_info.md) |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `ad_inforelated_id` | numeric(10,0) | no | identifier | Info Related | Info Related | → [AD_INFORELATED](../../source/data-model/ad/ad_inforelated.md) |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `ad_userdef_info_related_uu` | character varying(36) | yes | text | AD_UserDef_Info_Related_UU | AD_UserDef_Info_Related_UU |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_USERDEF_INFO_RELATED](../../source/data-model/ad/ad_userdef_info_related.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_userdef_proc_id` | numeric(10,0) | no | identifier | User defined Process | Primary Key : User defined Process |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_userdef_proc_uu` | character varying(36) | yes | text | AD_UserDef_Proc_UU | AD_UserDef_Proc_UU |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_language` | character varying(6) | yes | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `isuserupdateable` | character(1) | yes | flag | User updatable | The field can be updated by the user | `Y`, `N`<br>check `isuserupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) | `ad_process_id` | numeric(10,0) | no | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_userdef_proc_parameter_id` | numeric(10,0) | no | identifier | AD_UserDef_Proc_Parameter_ID | Primary Key : User defined Process Parameter |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_userdef_proc_parameter_uu` | character varying(36) | yes | text | AD_UserDef_Proc_Parameter_UU | AD_UserDef_Proc_Parameter_UU |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_userdef_proc_id` | numeric(10,0) | no | identifier | User defined Process | Primary Key : User defined Process | → [AD_USERDEF_PROC](../../source/data-model/ad/ad_userdef_proc.md) |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `isdisplayed` | character(1) | yes | code | Displayed | Determines, if this field is displayed | `N` = No; `Y` = Yes<br>check `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_process_para_id` | numeric(10,0) | no | identifier | Process Parameter | Process Parameter | → [AD_PROCESS_PARA](../../source/data-model/ad/ad_process_para.md) |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `mandatorylogic` | character varying(2000) | yes | text | Mandatory Logic | Mandatory Logic |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `defaultvalue2` | character varying(2000) | yes | text | Default Logic 2 | Default value hierarchy, separated by ; |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `placeholder2` | character varying(255) | yes | text | Placeholder2 | Placeholder2 |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `isrange` | character(1) | yes | flag | Range | The parameter is a range of values | `Y`, `N`<br>check `isrange = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ismandatory` | character(1) | yes | code | Mandatory | Data entry is required in this column | `N` = No; `Y` = Yes |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `valuemin` | character varying(20) | yes | text | Min. Value | Minimum Value for a field |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `valuemax` | character varying(20) | yes | text | Max. Value | Maximum Value for a field |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `vformat` | character varying(40) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md) | `ad_fieldgroup_id` | numeric(10,0) | yes | identifier | Field Group | Logical grouping of fields | → [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) |
