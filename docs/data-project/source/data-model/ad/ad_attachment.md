---
title: "AD_ATTACHMENT"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2e9dc5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ATTACHMENT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Attachment`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_attachment_id` | Attachment | numeric(10,0) | PK | yes |  | Attachment for the document |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID |
| `title` | Title | character varying(60) |  | yes | `.` None, `laf` List in Attachment File, `xml` List in XML, [1 more](#codes) | Name this entity is referred to as |
| `binarydata` | Binary Data | bytea |  |  |  | Binary Data |
| `textmsg` | Text Message | character varying(2000) |  |  |  | Text Message |
| `ad_attachment_uu` | AD_Attachment_UU | character varying(36) |  |  |  | AD_Attachment_UU; default `NULL::character varying` |
| `ad_storageprovider_id` | Storage Provider | numeric(10,0) | → [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  | Storage Provider; default `NULL::numeric` |
| `record_uu` | Record UUID | character varying(36) |  |  |  | Record UUID; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_attachment.ad_attachment_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) | ad_attachment.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_attachment.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ATTACHMENTNOTE](../../../source/data-model/ad/ad_attachmentnote.md) | ad_attachmentnote.ad_attachment_id → ad_attachment.ad_attachment_id | NO ACTION |

```mermaid
erDiagram
  AD_ATTACHMENT ||--o{ AD_ATTACHMENTNOTE : ""
  AD_STORAGEPROVIDER ||--o{ AD_ATTACHMENT : ""
  AD_TABLE ||--o{ AD_ATTACHMENT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TITLE` | `.` | None |
| `TITLE` | `laf` | List in Attachment File |
| `TITLE` | `xml` | List in XML |
| `TITLE` | `zip` | List in ZIP file |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

29 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-04-28T23:41 | iD12 | `create_index` |  | IDEMPIERE-6983 |
| 2026-04-28T23:41 | iD12 | `create_index` |  | IDEMPIERE-6983 |
| 2023-05-29T13:32 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `create_index` |  | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `modify_column` | Record_ID | IDEMPIERE-5567 |
| 2023-05-29T13:32 | iD11 | `add_column` | Record_UU | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-04-16T22:11 | i8.2 | `add_constraint` |  | IDEMPIERE-4762 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_attachment.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
