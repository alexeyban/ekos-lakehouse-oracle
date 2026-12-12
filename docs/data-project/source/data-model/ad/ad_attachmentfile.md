---
title: "AD_ATTACHMENTFILE"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0653eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ATTACHMENTFILE

Area [AD](../../../source/data-model/ad/index.md) · class **unclassified** (proposed) · from DDL (postgres)

Application model: `org.compiere.model.X_AD_AttachmentFile`, access level 6 - System - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `AD_AttachmentFile_UU` | AD_AttachmentFile_UU | UUID | PK | yes | AD_AttachmentFile_UU |
| `AD_Attachment_ID` | Attachment | NUMERIC(10) | → [AD_ATTACHMENT](../../../source/data-model/ad/ad_attachment.md) (code) |  | Attachment for the document |
| `AD_Client_ID` | Tenant | NUMERIC(10) |  | yes | Tenant for this installation. |
| `AD_Org_ID` | Organization | NUMERIC(10) |  | yes | Organizational entity within tenant |
| `Created` | Created | TIMESTAMP |  | yes | Date this record was created |
| `CreatedBy` | Created By | NUMERIC(10) |  | yes | User who created this records |
| `FileName` | File Name | VARCHAR(1000) |  |  | Name of the local file or URL |
| `FileSize` | File Size | NUMERIC(10) |  |  | Size of the File in bytes |
| `IsActive` | Active | CHAR(1) |  | yes | The record is active in the system |
| `SHA256Checksum` | SHA256 Checksum | VARCHAR(64) |  |  | SHA256 Checksum |
| `MIMEType` | MIME Type | VARCHAR(1000) |  |  | MIME Type |
| `SeqNo` | Sequence | NUMERIC(10) |  |  | Method of ordering records; lowest number comes first |
| `Updated` | Updated | TIMESTAMP |  | yes | Date this record was updated |
| `UpdatedBy` | Updated By | NUMERIC(10) |  | yes | User who updated this records |

values is given for 1 of 14 rows only: `IsActive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
|  | `IsActive IN ('Y', 'N')` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

16 change(s); the latest:

release: iD13 (all 15 rows).

tickets: IDEMPIERE-6640 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2025-07-31T16:36 | `create_table` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `modify_column` | FileSize |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `create_table` |  |
| 2025-07-31T16:36 | `add_column` | FilePath |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_constraint` |  |
| 2025-07-31T16:36 | `add_column` | FilePath |
| 2025-07-31T16:36 | `add_constraint` |  |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_table_missing` | `database_table` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_attachmentfile.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
