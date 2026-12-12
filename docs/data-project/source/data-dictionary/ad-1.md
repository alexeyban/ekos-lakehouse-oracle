---
title: "Data dictionary — AD (1 of 5)"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.068c0d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — AD (1 of 5)

Every column of area **AD**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `ad_alert_id` | numeric(10,0) | no | identifier | Alert | iDempiere Alert |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `alertsubject` | character varying(255) | no | text | Alert Subject | Subject of the Alert |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `alertmessage` | character varying(2000) | no | text | Alert Message | Message of the Alert |  |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `enforceclientsecurity` | character(1) | no | flag | Enforce Tenant Security | Send alerts to recipient only if the tenant security rules of the role allows | `Y`, `N`<br>check `enforceclientsecurity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `enforcerolesecurity` | character(1) | no | flag | Enforce Role Security | Send alerts to recipient only if the data security rules of the role allows | `Y`, `N`<br>check `enforcerolesecurity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `ad_alertprocessor_id` | numeric(10,0) | yes | identifier | Alert Processor | Alert Processor/Server Parameter | → [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N` |
| [AD_ALERT](../../source/data-model/ad/ad_alert.md) | `ad_alert_uu` | character varying(36) | yes | text | AD_Alert_UU | AD_Alert_UU |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `ad_alertprocessor_id` | numeric(10,0) | no | identifier | Alert Processor | Alert Processor/Server Parameter |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `frequencytype` | character(1) | yes | text |  |  |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `frequency` | numeric(10,0) | yes | number |  |  |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `datelastrun` | timestamp without time zone | yes | timestamp | Date Last Run | Date the process was last run. |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `datenextrun` | timestamp without time zone | yes | timestamp | Date Next Run | Date the process will run next |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `supervisor_id` | numeric(10,0) | no | identifier | Supervisor | Supervisor for this user/organization - used for escalation and approval | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `keeplogdays` | numeric(10,0) | no | number | Days to keep Log | Number of days to keep the log entries |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `ad_alertprocessor_uu` | character varying(36) | yes | text | AD_AlertProcessor_UU | AD_AlertProcessor_UU |  |
| [AD_ALERTPROCESSOR](../../source/data-model/ad/ad_alertprocessor.md) | `ad_schedule_id` | numeric(10,0) | no | identifier | Schedule | Schedule | → [AD_SCHEDULE](../../source/data-model/ad/ad_schedule.md) |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_alertrecipient_id` | numeric(10,0) | no | identifier | Alert Recipient | Recipient of the Alert Notification |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_alert_id` | numeric(10,0) | no | identifier | Alert | iDempiere Alert | → [AD_ALERT](../../source/data-model/ad/ad_alert.md) |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_ALERTRECIPIENT](../../source/data-model/ad/ad_alertrecipient.md) | `ad_alertrecipient_uu` | character varying(36) | yes | text | AD_AlertRecipient_UU | AD_AlertRecipient_UU |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `ad_alertrule_id` | numeric(10,0) | no | identifier | Alert Rule | Definition of the alert element |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `ad_alert_id` | numeric(10,0) | no | identifier | Alert | iDempiere Alert | → [AD_ALERT](../../source/data-model/ad/ad_alert.md) |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `selectclause` | character varying(2000) | no | text | Sql SELECT | SQL SELECT clause |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `fromclause` | character varying(2000) | no | text | Sql FROM | SQL FROM clause |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `preprocessing` | character varying(2000) | yes | text | Pre Processing | Process SQL before executing the query |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `postprocessing` | character varying(2000) | yes | text | Post Processing | Process SQL after executing the query |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N` |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `errormsg` | character varying(2000) | yes | text | Error Msg | Error Msg |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `otherclause` | character varying(2000) | yes | text | Other SQL Clause | Other SQL Clause |  |
| [AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md) | `ad_alertrule_uu` | character varying(36) | yes | text | AD_AlertRule_UU | AD_AlertRule_UU |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_archive_id` | numeric(10,0) | no | identifier | Archive | Document and Report Archive |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `binarydata` | bytea | yes | other | Binary Data | Binary Data |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `c_bpartner_id` | numeric(10,0) | yes | identifier | Business Partner | Identifies a Business Partner | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `isreport` | character(1) | no | flag | Report | Indicates a Report record | `Y`, `N` |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_archive_uu` | character varying(36) | yes | text | AD_Archive_UU | AD_Archive_UU |  |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `ad_storageprovider_id` | numeric(10,0) | yes | identifier | Storage Provider | Storage Provider | → [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) |
| [AD_ARCHIVE](../../source/data-model/ad/ad_archive.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_ARCHIVE_BLOB](../../source/data-model/ad/ad_archive_blob.md) | `ad_archive_id` | NUMERIC(10,0) | no | identifier |  |  |  |
| [AD_ARCHIVE_BLOB](../../source/data-model/ad/ad_archive_blob.md) | `binarydata` | oid | yes | other |  |  |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `ad_attachment_id` | numeric(10,0) | no | identifier | Attachment | Attachment for the document |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `record_id` | numeric(10,0) | yes | identifier | Record ID | Direct internal record ID |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `title` | character varying(60) | no | code | Title | Name this entity is referred to as | `.` = None; `laf` = List in Attachment File; `xml` = List in XML; `zip` = List in ZIP file |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `binarydata` | bytea | yes | other | Binary Data | Binary Data |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `textmsg` | character varying(2000) | yes | text | Text Message | Text Message |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `ad_attachment_uu` | character varying(36) | yes | text | AD_Attachment_UU | AD_Attachment_UU |  |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `ad_storageprovider_id` | numeric(10,0) | yes | identifier | Storage Provider | Storage Provider | → [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) |
| [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) | `record_uu` | character varying(36) | yes | text | Record UUID | Record UUID |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `AD_AttachmentFile_UU` | UUID | no | identifier | AD_AttachmentFile_UU | AD_AttachmentFile_UU |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `AD_Attachment_ID` | NUMERIC(10) | yes | identifier | Attachment | Attachment for the document | → [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `Created` | TIMESTAMP | no | timestamp | Created | Date this record was created |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `CreatedBy` | NUMERIC(10) | no | number | Created By | User who created this records |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `FileName` | VARCHAR(1000) | yes | text | File Name | Name of the local file or URL |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `FileSize` | NUMERIC(10) | yes | number | File Size | Size of the File in bytes |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `IsActive` | CHAR(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `IsActive IN ('Y', 'N')` |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `SHA256Checksum` | VARCHAR(64) | yes | text | SHA256 Checksum | SHA256 Checksum |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `MIMEType` | VARCHAR(1000) | yes | text | MIME Type | MIME Type |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `SeqNo` | NUMERIC(10) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `Updated` | TIMESTAMP | no | timestamp | Updated | Date this record was updated |  |
| [AD_ATTACHMENTFILE](../../source/data-model/ad/ad_attachmentfile.md) | `UpdatedBy` | NUMERIC(10) | no | number | Updated By | User who updated this records |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `ad_attachmentnote_id` | numeric(10,0) | no | identifier | Attachment Note | Personal Attachment Note |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `ad_attachment_id` | numeric(10,0) | no | identifier | Attachment | Attachment for the document | → [AD_ATTACHMENT](../../source/data-model/ad/ad_attachment.md) |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `title` | character varying(60) | no | text | Title | Name this entity is referred to as |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `textmsg` | character varying(2000) | no | text | Text Message | Text Message |  |
| [AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md) | `ad_attachmentnote_uu` | character varying(36) | yes | text | AD_AttachmentNote_UU | AD_AttachmentNote_UU |  |
| [AD_ATTACHMENT_ENTRY](../../source/data-model/ad/ad_attachment_entry.md) | `ad_attachment_id` | NUMERIC(10,0) | no | identifier |  |  |  |
| [AD_ATTACHMENT_ENTRY](../../source/data-model/ad/ad_attachment_entry.md) | `seqno` | NUMERIC(10,0) | no | number |  |  |  |
| [AD_ATTACHMENT_ENTRY](../../source/data-model/ad/ad_attachment_entry.md) | `binarydata` | oid | yes | other |  |  |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_attribute_id` | numeric(10,0) | no | identifier | System Attribute | System Attribute |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `callout` | character varying(60) | yes | text | Callout | Fully qualified class names and method - separated by semicolons |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `valuemin` | character varying(20) | yes | text | Min. Value | Minimum Value for a field |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `valuemax` | character varying(20) | yes | text | Max. Value | Maximum Value for a field |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `isupdateable` | character(1) | no | flag | Updatable | Determines, if the field can be updated | `Y`, `N`<br>check `isupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ismandatory` | character(1) | no | flag | Mandatory | Data entry is required in this column | `Y`, `N`<br>check `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `isencrypted` | character(1) | no | flag | Encrypted | Display or Storage is encrypted | `Y`, `N`<br>check `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `fieldlength` | numeric(10,0) | yes | number | Length | Length of the column in the database |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `displaylength` | numeric(10,0) | yes | number | Display Length | Length of the display in characters |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `vformat` | character varying(60) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `issameline` | character(1) | no | flag | Same Line | Displayed on same line as previous field | `Y`, `N`<br>check `issameline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `isheading` | character(1) | no | flag | Heading only | Field without Column - Only label is displayed | `Y`, `N`<br>check `isheading = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `isfieldonly` | character(1) | no | flag | Field Only | Label is not displayed | `Y`, `N`<br>check `isfieldonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) | `ad_attribute_uu` | character varying(36) | yes | text | AD_Attribute_UU | AD_Attribute_UU |  |
| [AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | `ad_attribute_id` | numeric(10,0) | no | identifier | System Attribute | System Attribute | → [AD_ATTRIBUTE](../../source/data-model/ad/ad_attribute.md) |
| [AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | `record_id` | numeric(10,0) | no | identifier | Record ID | Direct internal record ID |  |
| [AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | `v_number` | numeric | yes | number | Number | Number |  |
| [AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | `v_date` | timestamp without time zone | yes | timestamp | Date | Date |  |
| [AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | `v_string` | character varying(2000) | yes | text | String | String |  |
| [AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md) | `ad_attribute_value_uu` | character varying(36) | yes | text | AD_Attribute_Value_UU | AD_Attribute_Value_UU |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_authorizationaccount_id` | numeric(10,0) | no | identifier | Authorization Account | Authorization Account |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_authorizationaccount_uu` | character varying(36) | yes | text | AD_AuthorizationAccount_UU | AD_AuthorizationAccount_UU |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `email` | character varying(200) | yes | text | EMail Address | Electronic Mail Address |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `accesstoken` | text | yes | text | Access Token | Access Token |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `refreshtoken` | character varying(4000) | yes | text | Refresh Token | Refresh Token |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `expireinseconds` | numeric | yes | number | Expire in Seconds | Expire in Seconds |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_authorizationscope` | character varying(10) | yes | text |  |  |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `accesstokentimestamp` | timestamp without time zone | yes | timestamp | Access Token Timestamp | Access Token Timestamp |  |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `isauthorized` | character(1) | no | flag | Authorized | Authorized | `Y`, `N`<br>check `isauthorized = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_authorizationcredential_id` | numeric(10,0) | yes | identifier | Authorization Credential | Authorization Credential | → [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `isaccessrevoked` | character(1) | no | flag | Access Revoked | Access Revoked | `Y`, `N`<br>check `isaccessrevoked = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `ad_authorizationscopes` | character varying(255) | yes | code | Authorization Scopes | Authorization Scopes | `Calendar` = Calendar; `Document` = Document; `EMail` = EMail; `Profile` = Profile; `Storage` = Storage |
| [AD_AUTHORIZATIONACCOUNT](../../source/data-model/ad/ad_authorizationaccount.md) | `preferred_username` | character varying(1000) | yes | text | Preferred User Name | Preferred User Name |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `ad_authorizationcredential_id` | numeric(10,0) | no | identifier | Authorization Credential | Authorization Credential |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `ad_authorizationcredential_uu` | character varying(36) | yes | text | AD_AuthorizationCredential_UU | AD_AuthorizationCredential_UU |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `authorizationclientid` | character varying(2000) | no | text | Authorization client-id | Authorization client-id |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `authorizationclientsecret` | character varying(2000) | no | text | Authorization client-secret | Authorization client-secret |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `authorizationredirecturl` | character varying(2000) | no | text | Authorization Redirect URL | Authorization Redirect URL |  |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `ad_authorizationprovider_id` | numeric(10,0) | no | identifier | Authorization Provider | Authorization Provider | → [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) |
| [AD_AUTHORIZATIONCREDENTIAL](../../source/data-model/ad/ad_authorizationcredential.md) | `ad_authorizationscopelist` | character varying(2000) | no | code | Scope List | Scope List | `Calendar` = Calendar; `Document` = Document; `EMail` = EMail; `Profile` = Profile; `Storage` = Storage |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `ad_authorizationprovider_id` | numeric(10,0) | no | identifier | Authorization Provider | Authorization Provider |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `ad_authorizationprovider_uu` | character varying(36) | yes | text | AD_AuthorizationProvider_UU | AD_AuthorizationProvider_UU |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `authorizationendpoint` | character varying(2000) | no | text | Authorization Endpoint | Authorization Endpoint |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `tokenendpoint` | character varying(2000) | no | text | Token Endpoint | Token Endpoint |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `revokeendpoint` | character varying(2000) | yes | text | Revoke Endpoint | Revoke Endpoint |  |
| [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) | `ad_authorizationtype` | character varying(10) | no | code | Authorization Type | Authorization Type | `OAuth2` = OAuth2; `SAML` = SAML (not implemented yet) |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `ad_authorizationscopeprov_id` | numeric(10,0) | no | identifier | Authorization Scope Provider | Authorization Scope Provider |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `ad_authorizationscopeprov_uu` | character varying(36) | yes | text | AD_AuthorizationScopeProv_UU | AD_AuthorizationScopeProv_UU |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `ad_authorizationprovider_id` | numeric(10,0) | yes | identifier | Authorization Provider | Authorization Provider | → [AD_AUTHORIZATIONPROVIDER](../../source/data-model/ad/ad_authorizationprovider.md) |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `ad_authorizationscope` | character varying(10) | no | code | Authorization Scope | Authorization Scope | `Calendar` = Calendar; `Document` = Document; `EMail` = EMail; `Profile` = Profile; `Storage` = Storage |
| [AD_AUTHORIZATIONSCOPEPROV](../../source/data-model/ad/ad_authorizationscopeprov.md) | `scopeurl` | character varying(2000) | no | text | Scope URL | Scope URL |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `broadcastfrequency` | character varying(60) | no | code | Broadcast Frequency | How Many Times Message Should be Broadcasted | `A` = Until Acknowledge; `E` = Until Expiration; `J` = Just Once; `O` = Until Expiration or Acknowledge |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `broadcastmessage` | text | no | text | Broadcast Message | Broadcast Message |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `broadcasttype` | character varying(32) | no | code | Broadcast Type | Type of Broadcast | `I` = Immediate; `IL` = Immediate + Login; `L` = Login |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `expiration` | timestamp without time zone | yes | timestamp | Expire On | Expire On |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `logacknowledge` | character(1) | yes | flag | Log Acknowledge | Want to Log the Acknowledgment of Message? | `Y`, `N`<br>check `logacknowledge = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `target` | character varying(60) | no | code | Target | Target tenant | `C` = Client; `E` = Everybody; `R` = Role; `U` = User |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ad_role_id` | numeric(10,0) | yes | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ad_user_id` | numeric(10,0) | yes | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `testmessage` | character(1) | yes | text | Test Message | Test broadcast message |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `publish` | character(1) | yes | text | Publish | Publish Broadcast Message | check `ispublished = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `expirenow` | character(1) | yes | text | Expire Now | Expire the broadcast message |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ad_broadcastmessage_id` | numeric(10,0) | no | identifier | Broadcast Message | Broadcast Message |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ispublished` | character(1) | yes | flag | Published | The Topic is published and can be viewed | `Y`, `N`<br>check `ispublished = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `processed` | character(1) | yes | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `expired` | character(1) | yes | flag | Expired | Expired | `Y`, `N`<br>check `expired = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `ad_broadcastmessage_uu` | character varying(36) | yes | text | AD_BroadcastMessage_UU | AD_BroadcastMessage_UU |  |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `notification_client_id` | numeric(10,0) | yes | identifier | Notification Tenant | Notification Tenant | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) | `title` | character varying(60) | yes | text | Title | Name this entity is referred to as |  |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `ad_broadcastmessage_id` | numeric(10,0) | no | identifier |  |  | → [AD_BROADCASTMESSAGE](../../source/data-model/ad/ad_broadcastmessage.md) |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `ad_broadcastmessage_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `broadcastmessage` | text | no | text |  |  |  |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_BROADCASTMESSAGE_TRL](../../source/data-model/ad/ad_broadcastmessage_trl.md) | `title` | character varying(60) | yes | text |  |  |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `ad_chart_id` | numeric(10,0) | no | identifier | Chart | Chart |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `charttype` | character varying(2) | no | code | Chart Type | Type of chart to render | `AC` = Area Chart; `AS` = Stacked Area Chart; `B3` = 3D Bar Chart; `B4` = 3D Stacked Bar Chart; `BC` = Bar Chart; `BS` = Stacked Bar Chart; `L3` = 3D Line Chart; `LC` = Line Chart; [and 4 more](../../source/data-model/ad/ad_chart.md#codes) |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `isactive` | character(1) | yes | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `winheight` | numeric(10,0) | yes | number | Window Height | Window Height |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `isdisplaylegend` | character(1) | no | flag | Display Legend | Display chart legend | `Y`, `N`<br>check `isdisplaylegend = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `chartorientation` | character(1) | no | code | Orientation | The orientation of the chart. | `H` = Horizontal; `V` = Vertical |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `istimeseries` | character(1) | no | flag | Time Series | The domain data for the chart is organised by time. | `Y`, `N`<br>check `istimeseries = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `timeunit` | character(1) | yes | code | Time Unit | The unit of time for grouping chart data. | `D` = Day; `M` = Month; `Q` = Quarter; `W` = Week; `Y` = Year |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `timescope` | numeric(10,0) | yes | number | Time Scope | The number of time units to include the chart result. |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `domainlabel` | character varying(60) | yes | text | Domain Label | Label for the domain axis. |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `rangelabel` | character varying(60) | yes | text | Range Label | Label for the range axis. |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `ad_chart_uu` | character varying(36) | yes | text | AD_Chart_UU | AD_Chart_UU |  |
| [AD_CHART](../../source/data-model/ad/ad_chart.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `ad_chartdatasource_id` | numeric(10,0) | no | identifier | Chart Datasource | Chart Datasource |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `ad_chart_id` | numeric(10,0) | no | identifier | Chart | Chart | → [AD_CHART](../../source/data-model/ad/ad_chart.md) |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `categorycolumn` | character varying(124) | yes | text | Category Column | Fully qualified data category column |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `datecolumn` | character varying(124) | yes | text | Date Column | Fully qualified date column |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `fromclause` | character varying(2000) | no | text | Sql FROM | SQL FROM clause |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `keycolumn` | character varying(124) | yes | text | Key Column | Key Column for Table |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `valuecolumn` | character varying(124) | no | text | Value Column | Fully qualified data value column |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `whereclause` | character varying(2000) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `timeoffset` | numeric(10,0) | yes | number | Time Offset | Number of time units to offset displayed chart data from the current date. |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `seriescolumn` | character varying(124) | yes | text | Series Column | Series Column |  |
| [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) | `ad_chartdatasource_uu` | character varying(36) | yes | text | AD_ChartDatasource_UU | AD_ChartDatasource_UU |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `ad_chartdatasource_id` | numeric(10,0) | no | identifier |  |  | → [AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md) |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `ad_chartdatasource_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_CHARTDATASOURCE_TRL](../../source/data-model/ad/ad_chartdatasource_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `ad_chart_id` | numeric(10,0) | no | identifier |  |  | → [AD_CHART](../../source/data-model/ad/ad_chart.md) |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `ad_chart_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `domainlabel` | character varying(60) | yes | text |  |  |  |
| [AD_CHART_TRL](../../source/data-model/ad/ad_chart_trl.md) | `rangelabel` | character varying(60) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `smtphost` | character varying(60) | yes | text | Mail Host | Hostname of Mail Server for SMTP and IMAP |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `requestemail` | character varying(60) | yes | text | Request EMail | EMail address to send automated mails from or receive mails for automated processing (fully qualified) |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `requestuser` | character varying(60) | yes | text | Request User | User Name (ID) of the email owner |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `requestuserpw` | character varying(255) | yes | text | Request User Password | Password of the user name (ID) for mail processing |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `requestfolder` | character varying(20) | yes | text | Request Folder | EMail folder to process incoming emails; if empty INBOX is used |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ad_language` | character varying(6) | yes | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ismultilingualdocument` | character(1) | no | flag | Multi Lingual Documents | Documents are Multi Lingual | `Y`, `N` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `issmtpauthorization` | character(1) | no | flag | SMTP Authentication | Your mail server requires Authentication | `Y`, `N` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `isusebetafunctions` | character(1) | no | flag | Use Beta Functions | Enable the use of Beta Functionality | `Y`, `N` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ldapquery` | character varying(255) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `modelvalidationclasses` | character varying(255) | yes | text | Model Validation Classes | List of data model validation classes separated by ; |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `autoarchive` | character(1) | no | code | Auto Archive | Enable and level of automatic Archive of documents | `1` = All (Reports, Documents); `2` = Documents; `3` = External Documents; `N` = None |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `mmpolicy` | character(1) | no | code | Material Policy | Material Movement Policy | `F` = FiFo; `L` = LiFo |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `emailtest` | character(1) | yes | text | EMail Test | Test EMail |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `isserveremail` | character(1) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `documentdir` | character varying(60) | yes | text | Document Directory | Directory for documents from the application server |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ispostimmediate` | character(1) | no | flag | Post Immediately (Deprecated) | Post the accounting immediately for testing (Deprecated) | `Y`, `N` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `iscostimmediate` | character(1) | no | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `storeattachmentsonfilesystem` | character(1) | no | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `windowsattachmentpath` | character varying(255) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `unixattachmentpath` | character varying(255) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `storearchiveonfilesystem` | character(1) | no | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `windowsarchivepath` | character varying(255) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `unixarchivepath` | character varying(255) | yes | text |  |  |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `isuseasp` | character(1) | no | flag | Is Use ASP | Is Use ASP | `Y`, `N`<br>check `isuseasp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ad_replicationstrategy_id` | numeric(10,0) | yes | identifier | Replication Strategy | Data Replication Strategy | → [AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md) |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ad_client_uu` | character varying(36) | yes | text | AD_Client_UU | AD_Client_UU |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `ad_passwordrule_id` | numeric(10,0) | yes | identifier | Password Policies | Password Policies | → [AD_PASSWORDRULE](../../source/data-model/ad/ad_passwordrule.md) |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `issecuresmtp` | character(1) | no | flag | SMTP SSL/TLS | Use SSL/TLS for SMTP | `Y`, `N`<br>check `issecuresmtp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `smtpport` | numeric(10,0) | yes | number | SMTP Port | SMTP Port Number |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `loginprefix` | character varying(40) | yes | text | Login Prefix | Login Prefix |  |
| [AD_CLIENT](../../source/data-model/ad/ad_client.md) | `authenticationtype` | character varying(10) | no | code | Authentication Type | Authentication Type | `AAS` = Application and SSO; `APO` = Application Only; `SSO` = SSO Only |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `isdiscountlineamt` | character(1) | no | flag | Discount calculated from Line Amounts | Payment Discount calculation does not include Taxes and Charges | `Y`, `N`<br>check `isdiscountlineamt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_calendar_id` | numeric(10,0) | yes | identifier | Calendar | Accounting Calendar Name | → [C_CALENDAR](../../source/data-model/c/c_calendar.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_acctschema1_id` | numeric(10,0) | yes | identifier | Primary Accounting Schema | Primary rules for accounting | → [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_uom_volume_id` | numeric(10,0) | yes | identifier | UOM for Volume | Standard Unit of Measure for Volume | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_uom_weight_id` | numeric(10,0) | yes | identifier | UOM for Weight | Standard Unit of Measure for Weight | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_uom_length_id` | numeric(10,0) | yes | identifier | UOM for Length | Standard Unit of Measure for Length | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_uom_time_id` | numeric(10,0) | yes | identifier | UOM for Time | Standard Unit of Measure for Time | → [C_UOM](../../source/data-model/c/c_uom.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_menu_id` | numeric(10,0) | yes | identifier | Menu Tree | Tree of the menu | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_org_id` | numeric(10,0) | yes | identifier | Organization Tree | Trees are used for (financial) reporting and security access (via role) | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_bpartner_id` | numeric(10,0) | yes | identifier | BPartner Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_project_id` | numeric(10,0) | yes | identifier | Project Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_salesregion_id` | numeric(10,0) | yes | identifier | Sales Region Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_product_id` | numeric(10,0) | yes | identifier | Product Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `m_productfreight_id` | numeric(10,0) | yes | identifier | Product for Freight | Product for Freight | → [M_PRODUCT](../../source/data-model/m/m_product.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_bpartnercashtrx_id` | numeric(10,0) | yes | identifier | Template B.Partner | Business Partner used for creating new Business Partners on the fly | → [C_BPARTNER](../../source/data-model/c/c_bpartner.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `keeplogdays` | numeric(10,0) | yes | number | Days to keep Log | Number of days to keep the log entries |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_activity_id` | numeric(10,0) | yes | identifier | Activity Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_tree_campaign_id` | numeric(10,0) | yes | identifier | Campaign Tree | Trees are used for (financial) reporting | → [AD_TREE](../../source/data-model/ad/ad_tree.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `logo_id` | numeric(10,0) | yes | identifier | Logo | Logo | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `logoreport_id` | numeric(10,0) | yes | identifier | Logo Report | Logo Report |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `logoweb_id` | numeric(10,0) | yes | identifier | Logo Web | Logo Web |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_clientinfo_uu` | character varying(36) | yes | text | AD_ClientInfo_UU | AD_ClientInfo_UU |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `ad_storageprovider_id` | numeric(10,0) | yes | identifier | Storage Provider | Storage Provider | → [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `storagearchive_id` | numeric(10,0) | yes | identifier | Archive Store | Archive Store | → [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `c_chargefreight_id` | numeric(10,0) | yes | identifier | Charge for Freight | Charge for Freight | → [C_CHARGE](../../source/data-model/c/c_charge.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `fy_startdate` | timestamp without time zone | yes | timestamp | Financial Year Start Date | Financial Year Start Date |  |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `isconfirmondocclose` | character(1) | no | flag | Show Confirmation On Document Action Close | Show Confirmation On Document Action Close | `Y`, `N`<br>check `isconfirmondocclose = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `isconfirmondocvoid` | character(1) | no | flag | Show Confirmation On Document Action Void | Show Confirmation On Document Action Void | `Y`, `N`<br>check `isconfirmondocvoid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `storageimage_id` | numeric(10,0) | yes | identifier | Image Store | Storage provider for Image | → [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) |
| [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md) | `timezone` | character varying(60) | yes | text | Time Zone | Time zone name |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `ad_clientshare_id` | numeric(10,0) | no | identifier | Tenant Share | Force (not) sharing of tenant/org entities |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `sharetype` | character(1) | no | code | Share Type | Type of sharing | `C` = Client (all shared); `O` = Org (not shared); `x` = Client or Org |
| [AD_CLIENTSHARE](../../source/data-model/ad/ad_clientshare.md) | `ad_clientshare_uu` | character varying(36) | yes | text | AD_ClientShare_UU | AD_ClientShare_UU |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `ad_color_id` | numeric(10,0) | no | identifier | System Color | Color for backgrounds or indicators |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `isdefault` | character(1) | no | flag | Default | Default value | `Y`, `N` |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `colortype` | character(1) | no | code | Color Type | Color presentation for this color | `F` = Normal (Flat); `G` = Gradient; `L` = Line; `T` = Texture (Picture) |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `red` | numeric(10,0) | no | number | Red | RGB value |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `green` | numeric(10,0) | no | number | Green | RGB value |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `blue` | numeric(10,0) | no | number | Blue | Color RGB blue value |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `alpha` | numeric(10,0) | no | number | Alpha | Color Alpha value 0-255 |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `ad_image_id` | numeric(10,0) | yes | identifier | Image | Image or Icon | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `imagealpha` | numeric | no | number | Image Alpha | Image Texture Composite Alpha |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `red_1` | numeric(10,0) | yes | number | 2nd Red | RGB value for second color |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `green_1` | numeric(10,0) | yes | number | 2nd Green | RGB value for second color |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `blue_1` | numeric(10,0) | yes | number | 2nd Blue | RGB value for second color |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `alpha_1` | numeric(10,0) | yes | number | 2nd Alpha | Alpha value for second color |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `linewidth` | numeric(10,0) | yes | number | Line Width | Width of the lines |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `linedistance` | numeric(10,0) | yes | number | Line Distance | Distance between lines |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `startpoint` | numeric(10,0) | yes | code | Start Point | Start point of the gradient colors | `1` = North; `2` = North East; `3` = East; `4` = South East; `5` = South; `6` = South West; `7` = West; `8` = North West |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `repeatdistance` | numeric(10,0) | yes | number | Repeat Distance | Distance in points to repeat gradient color - or zero |  |
| [AD_COLOR](../../source/data-model/ad/ad_color.md) | `ad_color_uu` | character varying(36) | yes | text | AD_Color_UU | AD_Color_UU |  |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `ad_color_id` | numeric(10,0) | no | identifier |  |  | → [AD_COLOR](../../source/data-model/ad/ad_color.md) |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `ad_color_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_COLOR_TRL](../../source/data-model/ad/ad_color_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_column_id` | numeric(10,0) | no | identifier | Column | Column in the table |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `version` | numeric | no | number | Version | Version of the table definition |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `columnname` | character varying(63) | no | text | DB Column Name | Name of the column in the database |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_reference_id` | numeric(10,0) | no | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `fieldlength` | numeric(10,0) | yes | number | Length | Length of the column in the database |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `iskey` | character(1) | no | flag | Key column | This column is the key in this table | `Y`, `N`<br>check `iskey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isparent` | character(1) | no | flag | Parent link column | This column is a link to the parent table (e.g. header from lines) - incl. Association key columns | `Y`, `N`<br>check `isparent = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ismandatory` | character(1) | no | flag | Mandatory | Data entry is required in this column | `Y`, `N`<br>check `ismandatory = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isupdateable` | character(1) | no | flag | Updatable | Determines, if the field can be updated | `Y`, `N`<br>check `isupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isidentifier` | character(1) | no | flag | Identifier | This column is part of the record identifier | `Y`, `N`<br>check `isidentifier = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `istranslated` | character(1) | no | flag | Translated | This column is translated | `Y`, `N`<br>check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isencrypted` | character(1) | no | code | Encrypted | Display or Storage is encrypted | `N` = Not Encrypted; `Y` = Encrypted<br>check `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `callout` | character varying(255) | yes | text | Callout | Fully qualified class names and method - separated by semicolons |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `vformat` | character varying(255) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `valuemin` | character varying(20) | yes | text | Min. Value | Minimum Value for a field |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `valuemax` | character varying(20) | yes | text | Max. Value | Maximum Value for a field |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isselectioncolumn` | character(1) | no | flag | Selection Column | Is this column used for finding rows in windows | `Y`, `N`<br>check `isselectioncolumn = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_element_id` | numeric(10,0) | yes | identifier | System Element | System Element enables the central maintenance of column description and help. | → [AD_ELEMENT](../../source/data-model/ad/ad_element.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_process_id` | numeric(10,0) | yes | identifier | Process | Process or Report | → [AD_PROCESS](../../source/data-model/ad/ad_process.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `issyncdatabase` | character(1) | yes | text | Synchronize Database | Change database table definition when changing dictionary definition | check `issyncdatabase = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isalwaysupdateable` | character(1) | no | flag | Always Updatable | The column is always updateable, even if the record is not active or processed | `Y`, `N` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `columnsql` | character varying(4000) | yes | text | Column SQL | Virtual Column (r/o) |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `mandatorylogic` | character varying(2000) | yes | text | Mandatory Logic | Mandatory Logic |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `infofactoryclass` | character varying(255) | yes | text |  |  |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isautocomplete` | character(1) | no | flag | Auto complete | Automatic completion for text fields | `Y`, `N`<br>check `isautocomplete = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isallowlogging` | character(1) | yes | flag | Allow Logging | Determine if a column must be recorded into the change log | `Y`, `N`<br>check `isallowlogging = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `formatpattern` | character varying(22) | yes | text | Format Pattern | The pattern used to format a number or date. |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_column_uu` | character varying(36) | yes | text | AD_Column_UU | AD_Column_UU |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `isallowcopy` | character(1) | no | flag | Allow Copy | Determine if a column must be copied when pushing the button to copy record | `Y`, `N`<br>check `isallowcopy = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `seqnoselection` | numeric(10,0) | yes | number | Selection Column Sequence | Selection Column Sequence |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `istoolbarbutton` | character(1) | no | code | Toolbar Button | Show the button on the toolbar, the window, or both | `B` = Both; `N` = Window; `Y` = Toolbar |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `issecure` | character(1) | no | flag | Secure content | Defines whether content must be treated as secure | `Y`, `N`<br>check `issecure = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_chart_id` | numeric(10,0) | yes | identifier | Chart | Chart | → [AD_CHART](../../source/data-model/ad/ad_chart.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `fkconstraintname` | character varying(63) | yes | text | Constraint Name | Constraint Name |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `fkconstrainttype` | character(1) | yes | code | Constraint Type | Constraint Type | `C` = Cascade; `D` = Do Not Create - Ignore; `M` = Model Cascade; `N` = No Action - Forbid Deletion; `O` = Model No Action - Forbid Deletion; `S` = Set Null; `T` = Model Set Null |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `pa_dashboardcontent_id` | numeric(10,0) | yes | identifier | Dashboard Content | Dashboard Content | → [PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ishtml` | character(1) | yes | flag | HTML | Text has HTML tags | `Y`, `N`<br>check `ishtml = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_val_rule_lookup_id` | numeric(10,0) | yes | identifier | Dynamic Validation (Lookup) | Override Dynamic Validation Rule for Lookup Window | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier | Info Window | Info and search/select Window | → [AD_INFOWINDOW](../../source/data-model/ad/ad_infowindow.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `alwaysupdatablelogic` | character varying(2000) | yes | text | Always Updatable Logic | Logic to determine if field is Updatable irrespective if record&#039;s active status or processed status. This logic Applicable only if Always Updatable is N. |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `fkconstraintmsg_id` | numeric(10,0) | yes | identifier | Constraint Message | Constraint Message | → [AD_MESSAGE](../../source/data-model/ad/ad_message.md) |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `partitioningmethod` | character varying(2) | yes | code | Partitioning Method | Indicates how the Table is partitioned | `L` = List; `R` = Range |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `ispartitionkey` | character(1) | no | flag | Partition Key | This is a partition key | `Y`, `N`<br>check `ispartitionkey = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `seqnopartition` | numeric(10,0) | yes | number | Partition Key Sequence | Indicates the order of partition keys |  |
| [AD_COLUMN](../../source/data-model/ad/ad_column.md) | `rangepartitioninterval` | character varying(30) | yes | text | Range Partition Interval | Indicates the interval used in a range partitioning |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `ad_column_id` | numeric(10,0) | no | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N` |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `isexclude` | character(1) | no | flag | Exclude | Exclude access to the data - if not selected Include access to the data | `Y`, `N` |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_COLUMN_ACCESS](../../source/data-model/ad/ad_column_access.md) | `ad_column_access_uu` | character varying(36) | yes | text | AD_Column_Access_UU | AD_Column_Access_UU |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `ad_column_id` | numeric(10,0) | no | identifier |  |  | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `ad_column_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_COLUMN_TRL](../../source/data-model/ad/ad_column_trl.md) | `placeholder` | character varying(255) | yes | text |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_ctxhelp_id` | numeric(10,0) | no | identifier | Context Help | Context Help |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_ctxhelp_uu` | character varying(36) | yes | text | AD_CtxHelp_UU | AD_CtxHelp_UU |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_form_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_process_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_tab_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ctxtype` | character(1) | yes | code | Context Type | Type of Context Help | `A` = All; `F` = Form; `H` = Home; `I` = Info; `K` = Task; `N` = Node; `P` = Process; `T` = Tab; [and 1 more](../../source/data-model/ad/ad_ctxhelp.md#codes) |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `name` | character varying(120) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_infowindow_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_workflow_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_task_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) | `ad_table_id` | numeric(10,0) | yes | identifier |  |  |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `ad_ctxhelp_id` | numeric(10,0) | no | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `ad_ctxhelpmsg_id` | numeric(10,0) | no | identifier | Context Help Message | Context Help Message |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `ad_ctxhelpmsg_uu` | character varying(36) | yes | text | AD_CtxHelpMsg_UU | AD_CtxHelpMsg_UU |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `line` | numeric(10,0) | yes | number |  |  |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `msgtext` | character varying(2000) | no | text | Message Text | Textual Informational, Menu or Error Message |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `ad_ctxhelpmsg_id` | numeric(10,0) | no | identifier |  |  | → [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `ad_ctxhelpmsg_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `msgtext` | character varying(2000) | no | text |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_CTXHELPMSG_TRL](../../source/data-model/ad/ad_ctxhelpmsg_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_ctxhelpsuggestion_id` | numeric(10,0) | no | identifier | Context Help Suggestion | Context Help Suggestion |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_ctxhelp_id` | numeric(10,0) | no | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_ctxhelpmsg_id` | numeric(10,0) | no | identifier | Context Help Message | Context Help Message | → [AD_CTXHELPMSG](../../source/data-model/ad/ad_ctxhelpmsg.md) |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_ctxhelpsuggestion_uu` | character varying(36) | no | text | Context Help Suggestion UUID | Context Help Suggestion UUID |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_language` | character varying(6) | no | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_userclient_id` | numeric(10,0) | no | identifier | Tenant of User | Tenant of User | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `msgtext` | character varying(2000) | no | text | Message Text | Textual Informational, Menu or Error Message |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `isapproved` | character(1) | no | flag | Approved | Indicates if this document requires approval | `Y`, `N`<br>check `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `acceptsuggestion` | character(1) | yes | text | Accept | Accept suggested changes |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `rejectsuggestion` | character(1) | yes | text | Reject | Reject suggested changes |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `comparesuggestion` | character(1) | yes | text | Compare | Compare suggested text with original text |  |
| [AD_CTXHELPSUGGESTION](../../source/data-model/ad/ad_ctxhelpsuggestion.md) | `issaveastenantcustomization` | character(1) | no | flag | Save As Tenant Customization | Apply changes as tenant customization | `Y`, `N`<br>check `issaveastenantcustomization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `ad_desktop_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `ad_image_id` | numeric(10,0) | yes | identifier |  |  | → [AD_IMAGE](../../source/data-model/ad/ad_image.md) |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `ad_color_id` | numeric(10,0) | yes | identifier |  |  | → [AD_COLOR](../../source/data-model/ad/ad_color.md) |
| [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) | `ad_desktop_uu` | character varying(36) | yes | text |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `ad_desktopworkbench_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `ad_workbench_id` | numeric(10,0) | no | identifier |  |  | → [AD_WORKBENCH](../../source/data-model/ad/ad_workbench.md) |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `ad_desktop_id` | numeric(10,0) | no | identifier |  |  | → [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `seqno` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOPWORKBENCH](../../source/data-model/ad/ad_desktopworkbench.md) | `ad_desktopworkbench_uu` | character varying(36) | yes | text |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `ad_desktop_id` | numeric(10,0) | no | identifier |  |  | → [AD_DESKTOP](../../source/data-model/ad/ad_desktop.md) |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_DESKTOP_TRL](../../source/data-model/ad/ad_desktop_trl.md) | `ad_desktop_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N` |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `c_doctype_id` | numeric(10,0) | no | identifier | Document Type | Document type or rules | → [C_DOCTYPE](../../source/data-model/c/c_doctype.md) |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `ad_ref_list_id` | numeric(10,0) | no | identifier | Reference List | Reference List based on Table | → [AD_REF_LIST](../../source/data-model/ad/ad_ref_list.md) |
| [AD_DOCUMENT_ACTION_ACCESS](../../source/data-model/ad/ad_document_action_access.md) | `ad_document_action_access_uu` | character varying(36) | yes | text | AD_Document_Action_Access_UU | AD_Document_Action_Access_UU |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `ad_element_id` | numeric(10,0) | no | identifier | System Element | System Element enables the central maintenance of column description and help. |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `columnname` | character varying(63) | no | text | DB Column Name | Name of the column in the database |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `printname` | character varying(60) | no | text | Print Text | The label text to be printed on a document or correspondence. |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `po_name` | character varying(60) | yes | text | PO Name | Name on PO Screens |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `po_printname` | character varying(60) | yes | text | PO Print name | Print name on PO Screens/Reports |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `po_description` | character varying(255) | yes | text | PO Description | Description in PO Screens |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `po_help` | character varying(2000) | yes | text | PO Help | Help for PO Screens |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `ad_element_uu` | character varying(36) | yes | text | AD_Element_UU | AD_Element_UU |  |
| [AD_ELEMENT](../../source/data-model/ad/ad_element.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `ad_element_id` | numeric(10,0) | no | identifier |  |  | → [AD_ELEMENT](../../source/data-model/ad/ad_element.md) |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `printname` | character varying(60) | no | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `po_name` | character varying(60) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `po_printname` | character varying(60) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `po_description` | character varying(255) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `po_help` | character varying(2000) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `ad_element_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_ELEMENT_TRL](../../source/data-model/ad/ad_element_trl.md) | `placeholder` | character varying(255) | yes | text |  |  |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `ad_entitytype_id` | numeric(10,0) | no | identifier | Entity Type | System Entity Type |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `version` | character varying(20) | yes | text | Version | Version of the table definition |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `modelpackage` | character varying(255) | yes | text | Model Package | Java Package of the model classes |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `classpath` | character varying(255) | yes | text | Classpath | Extension Classpath |  |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) | `ad_entitytype_uu` | character varying(36) | yes | text | AD_EntityType_UU | AD_EntityType_UU |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `ad_error_id` | numeric(10,0) | no | identifier | Error | Error |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `code` | character varying(2000) | yes | text | Validation code | Validation Code |  |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `ad_language` | character varying(6) | yes | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_ERROR](../../source/data-model/ad/ad_error.md) | `ad_error_uu` | character varying(36) | yes | text | AD_Error_UU | AD_Error_UU |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_field_id` | numeric(10,0) | no | identifier | Field | Field on a database table |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `iscentrallymaintained` | character(1) | no | flag | Centrally maintained | Information maintained in System Element table | `Y`, `N`<br>check `iscentrallymaintained = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_tab_id` | numeric(10,0) | no | identifier | Tab | Tab within a Window | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_column_id` | numeric(10,0) | yes | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_fieldgroup_id` | numeric(10,0) | yes | identifier | Field Group | Logical grouping of fields | → [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isdisplayed` | character(1) | no | flag | Displayed | Determines, if this field is displayed | `Y`, `N`<br>check `isdisplayed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])`<br>check `isdisplayedgrid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `displaylogic` | character varying(2000) | yes | text | Display Logic | If the Field is displayed, the result determines if the field is actually displayed |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `displaylength` | numeric(10,0) | yes | number | Display Length | Length of the display in characters |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isreadonly` | character(1) | no | flag | Read Only | Field is read only | `Y`, `N`<br>check `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `seqno` | numeric(10,0) | yes | number | Sequence | Method of ordering records; lowest number comes first |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `sortno` | numeric(10,0) | yes | number | Record Sort No | Determines in what order the records are displayed |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `issameline` | character(1) | no | flag | Same Line | Displayed on same line as previous field | `Y`, `N`<br>check `issameline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isheading` | character(1) | no | flag | Heading only | Field without Column - Only label is displayed | `Y`, `N`<br>check `isheading = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isfieldonly` | character(1) | no | flag | Field Only | Label is not displayed | `Y`, `N`<br>check `isfieldonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isencrypted` | character(1) | no | flag | Encrypted | Display or Storage is encrypted | `Y`, `N`<br>check `isencrypted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `obscuretype` | character(3) | yes | code | Obscure | Type of obscuring the data (limiting the display) | `904` = Obscure Digits but last 4; `944` = Obscure Digits but first/last 4; `A04` = Obscure AlphaNumeric but last 4; `A44` = Obscure AlphaNumeric but first/last 4 |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_reference_id` | numeric(10,0) | yes | identifier | Reference | System Reference and Validation | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ismandatory` | character(1) | yes | code | Mandatory | Data entry is required in this column | `N` = No; `Y` = Yes |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `included_tab_id` | numeric(10,0) | yes | identifier | Included Tab | Included Tab in this Tab (Master Detail) | → [AD_TAB](../../source/data-model/ad/ad_tab.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `defaultvalue` | character varying(2000) | yes | text | Default Logic | Default value hierarchy, separated by ; |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_reference_value_id` | numeric(10,0) | yes | identifier | Reference Key | Required to specify, if data type is Table or List | → [AD_REFERENCE](../../source/data-model/ad/ad_reference.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_val_rule_id` | numeric(10,0) | yes | identifier | Dynamic Validation | Dynamic Validation Rule | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `infofactoryclass` | character varying(255) | yes | text |  |  |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_field_uu` | character varying(36) | yes | text | AD_Field_UU | AD_Field_UU |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isallowcopy` | character(1) | yes | code | Allow Copy | Determine if a column must be copied when pushing the button to copy record | `N` = No; `Y` = Yes |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `seqnogrid` | numeric(10,0) | yes | number | Grid Sequence No | Grid Sequence No |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isdisplayedgrid` | character(1) | yes | flag | Show in Grid | Show in Grid | `Y`, `N`<br>check `isdisplayedgrid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `xposition` | numeric(10,0) | yes | number | X Position | Absolute X (horizontal) position in 1/72 of an inch |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `numlines` | numeric(10,0) | yes | number | Number of Lines | Number of lines for a field |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `columnspan` | numeric(10,0) | yes | number | Column Span | Number of column for a box of field |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isquickentry` | character(1) | no | flag | Quick Entry | Quick Entry | `Y`, `N`<br>check `isquickentry = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isupdateable` | character(1) | yes | code | Updatable | Determines, if the field can be updated | `N` = No; `Y` = Yes |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isalwaysupdateable` | character(1) | yes | code | Always Updatable | The column is always updateable, even if the record is not active or processed | `N` = No; `Y` = Yes |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `mandatorylogic` | character varying(2000) | yes | text | Mandatory Logic | Mandatory Logic |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `readonlylogic` | character varying(2000) | yes | text | Read Only Logic | Logic to determine if field is read only (applies only when field is read-write) |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `istoolbarbutton` | character(1) | yes | code | Toolbar Button | Show the button on the toolbar, the window, or both | `B` = Both; `N` = Window; `Y` = Toolbar |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isadvancedfield` | character(1) | yes | flag | Advanced Field | Advanced Field | `Y`, `N`<br>check `isadvancedfield = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isdefaultfocus` | character(1) | no | flag | Default Focus | Default Focus | `Y`, `N`<br>check `isdefaultfocus = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `vformat` | character varying(255) | yes | text | Value Format | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;, or ~regex |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_labelstyle_id` | numeric(10,0) | yes | identifier | Label Style | Label CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_fieldstyle_id` | numeric(10,0) | yes | identifier | Field Style | Field CSS Style | → [AD_STYLE](../../source/data-model/ad/ad_style.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `placeholder` | character varying(255) | yes | text | Placeholder | Placeholder |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isquickform` | character(1) | no | flag | Quick Form | Display in Quick Form | `Y`, `N`<br>check `isquickform = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `isselectioncolumn` | character(1) | yes | code | Selection Column | Is this column used for finding rows in windows | `N` = No; `Y` = Yes |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_val_rule_lookup_id` | numeric(10,0) | yes | identifier | Dynamic Validation (Lookup) | Override Dynamic Validation Rule for Lookup Window | → [AD_VAL_RULE](../../source/data-model/ad/ad_val_rule.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `columnsql` | character varying(4000) | yes | text | Column SQL | Virtual Column (r/o) |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ad_chart_id` | numeric(10,0) | yes | identifier | Chart | Chart | → [AD_CHART](../../source/data-model/ad/ad_chart.md) |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `alwaysupdatablelogic` | character varying(2000) | yes | text | Always Updatable Logic | Logic to determine if field is Updatable irrespective if record&#039;s active status or processed status. This logic Applicable only if Always Updatable is N. |  |
| [AD_FIELD](../../source/data-model/ad/ad_field.md) | `ishtml` | character(1) | yes | code | HTML | Text has HTML tags | `N` = No; `Y` = Yes |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `ad_fieldgroup_id` | numeric(10,0) | no | identifier | Field Group | Logical grouping of fields |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `fieldgrouptype` | character varying(10) | yes | code | Field Group Type | Field Group Type | `C` = Collapse; `D` = Do Nothing; `L` = Label; `T` = Tab |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `iscollapsedbydefault` | character(1) | yes | flag | Collapsed By Default | Flag to set the initial state of collapsible field group. | `Y`, `N`<br>check `iscollapsedbydefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) | `ad_fieldgroup_uu` | character varying(36) | yes | text | AD_FieldGroup_UU | AD_FieldGroup_UU |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `ad_fieldgroup_id` | numeric(10,0) | no | identifier |  |  | → [AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md) |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDGROUP_TRL](../../source/data-model/ad/ad_fieldgroup_trl.md) | `ad_fieldgroup_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `acceptsuggestion` | character(1) | yes | text | Accept | Accept suggested changes |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_field_id` | numeric(10,0) | no | identifier | Field | Field on a database table | → [AD_FIELD](../../source/data-model/ad/ad_field.md) |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_fieldsuggestion_id` | numeric(10,0) | no | identifier | Field Suggestions | Field Suggestions |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_fieldsuggestion_uu` | character varying(36) | no | text | Field Suggestions UUID | Field Suggestions UUID |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_language` | character varying(6) | no | identifier | Language | Language for this entity | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_userclient_id` | numeric(10,0) | no | identifier | Tenant of User | Tenant of User | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `comparesuggestion` | character(1) | yes | text | Compare | Compare suggested text with original text |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `fieldsuggestiontarget` | character(1) | no | code | Apply Suggestion To | Apply Suggestion To | `E` = Element; `F` = Field |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `isapproved` | character(1) | no | flag | Approved | Indicates if this document requires approval | `Y`, `N`<br>check `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `isupdatebaselanguage` | character(1) | no | flag | Update Base Language | Update Base Language | `Y`, `N`<br>check `isupdatebaselanguage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `name` | character varying(60) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `processed` | character(1) | no | flag | Processed | The document has been processed | `Y`, `N`<br>check `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `rejectsuggestion` | character(1) | yes | text | Reject | Reject suggested changes |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_FIELDSUGGESTION](../../source/data-model/ad/ad_fieldsuggestion.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `ad_field_id` | numeric(10,0) | no | identifier |  |  | → [AD_FIELD](../../source/data-model/ad/ad_field.md) |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `ad_field_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_FIELD_TRL](../../source/data-model/ad/ad_field_trl.md) | `placeholder` | character varying(255) | yes | text |  |  |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `ad_find_id` | numeric(10,0) | no | identifier | Find | Find |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `find_id` | numeric | no | identifier | Find | Find |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `andor` | character(1) | no | code | And/Or | Logical operation: AND or OR | `A` = And; `O` = Or |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `ad_column_id` | numeric(10,0) | no | identifier | Column | Column in the table | → [AD_COLUMN](../../source/data-model/ad/ad_column.md) |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `operation` | character(2) | no | code | Operation | Compare Operation | `!=` = !=; `<<` = &lt;; `<=` = &lt;=; `==` = =; `>=` = &gt;=; `>>` = &gt;; `AB` = \|&lt;x&gt;\|; `SQ` = sql; [and 1 more](../../source/data-model/ad/ad_find.md#codes) |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `value2` | character varying(40) | yes | text | Value To | Value To |  |
| [AD_FIND](../../source/data-model/ad/ad_find.md) | `ad_find_uu` | character varying(36) | yes | text | AD_Find_UU | AD_Find_UU |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `ad_form_id` | numeric(10,0) | no | identifier | Special Form | Special Form |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `accesslevel` | character(1) | no | code | Data Access Level | Access Level required | `1` = Organization; `2` = Client only; `3` = Client+Organization; `4` = System only; `6` = System+Client; `7` = All |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `classname` | character varying(60) | yes | text | Classname | Java Classname |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `isbetafunctionality` | character(1) | no | flag | Beta Functionality | This functionality is considered Beta | `Y`, `N` |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `jspurl` | character varying(120) | yes | text | jsp URL | Web URL of the jsp function |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `ad_form_uu` | character varying(36) | yes | text | AD_Form_UU | AD_Form_UU |  |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `ad_ctxhelp_id` | numeric(10,0) | yes | identifier | Context Help | Context Help | → [AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md) |
| [AD_FORM](../../source/data-model/ad/ad_form.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `ad_form_id` | numeric(10,0) | no | identifier | Special Form | Special Form | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `ad_role_id` | numeric(10,0) | no | identifier | Role | Responsibility Role | → [AD_ROLE](../../source/data-model/ad/ad_role.md) |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `isreadwrite` | character(1) | no | flag | Read Write | Field is read / write | `Y`, `N`<br>check `isreadwrite = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FORM_ACCESS](../../source/data-model/ad/ad_form_access.md) | `ad_form_access_uu` | character varying(36) | yes | text | AD_Form_Access_UU | AD_Form_Access_UU |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `ad_form_id` | numeric(10,0) | no | identifier |  |  | → [AD_FORM](../../source/data-model/ad/ad_form.md) |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `createdby` | numeric(10,0) | no | number |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_FORM_TRL](../../source/data-model/ad/ad_form_trl.md) | `ad_form_trl_uu` | character varying(36) | yes | text |  |  |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `ad_housekeeping_id` | numeric(10,0) | no | identifier | House Keeping Configuration | House Keeping Configuration |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `ad_table_id` | numeric(10,0) | yes | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `backupfolder` | character varying(255) | yes | text | Backup Folder | Backup Folder |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `isexportxmlbackup` | character(1) | yes | flag | Export XML Backup | Export XML Backup | `Y`, `N`<br>check `isexportxmlbackup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `issaveinhistoric` | character(1) | yes | flag | Save In Historic | Save In Historic | `Y`, `N`<br>check `issaveinhistoric = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `lastdeleted` | numeric(10,0) | yes | number | Last Deleted | Last Deleted |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `lastrun` | timestamp without time zone | yes | timestamp | Last Run | Last Run |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `processing` | character(1) | yes | flag | Process Now | Process Now | `Y`, `N` |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `value` | character varying(40) | no | text | Search Key | Search key for the record in the format required - must be unique |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `whereclause` | character varying(255) | yes | text | Sql WHERE | Fully qualified SQL WHERE clause |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `ad_housekeeping_uu` | character varying(36) | yes | text | AD_HouseKeeping_UU | AD_HouseKeeping_UU |  |
| [AD_HOUSEKEEPING](../../source/data-model/ad/ad_housekeeping.md) | `tablename` | character varying(60) | yes | text | DB Table Name | Name of the table in the database |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `ad_image_id` | numeric(10,0) | no | identifier | Image | Image or Icon |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `imageurl` | character varying(120) | yes | text | Image URL | URL of  image |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `binarydata` | bytea | yes | other | Binary Data | Binary Data |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `entitytype` | character varying(40) | no | identifier | Entity Type | Dictionary Entity Type; Determines ownership and synchronization | → [AD_ENTITYTYPE](../../source/data-model/ad/ad_entitytype.md) |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `ad_image_uu` | character varying(36) | yes | text | AD_Image_UU | AD_Image_UU |  |
| [AD_IMAGE](../../source/data-model/ad/ad_image.md) | `ad_storageprovider_id` | numeric(10,0) | yes | identifier | Storage Provider | Storage Provider | → [AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md) |
| [AD_IMAGE_BLOB](../../source/data-model/ad/ad_image_blob.md) | `ad_image_id` | NUMERIC(10,0) | no | identifier |  |  |  |
| [AD_IMAGE_BLOB](../../source/data-model/ad/ad_image_blob.md) | `binarydata` | oid | yes | other |  |  |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `ad_impformat_id` | numeric(10,0) | no | identifier | Import Format | Import Format |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `ad_table_id` | numeric(10,0) | no | identifier | Table | Database Table information | → [AD_TABLE](../../source/data-model/ad/ad_table.md) |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `formattype` | character(1) | no | code | Format | Format of the data | `C` = Comma Separated; `F` = Fixed Position; `T` = Tab Separated; `U` = Custom Separator Char; `X` = XML |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `processing` | character(1) | no | flag | Process Now | Process Now | `Y`, `N` |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `separatorchar` | character varying(1) | yes | text | Separator Character | Separator Character |  |
| [AD_IMPFORMAT](../../source/data-model/ad/ad_impformat.md) | `ad_impformat_uu` | character varying(36) | yes | text | AD_ImpFormat_UU | AD_ImpFormat_UU |  |
