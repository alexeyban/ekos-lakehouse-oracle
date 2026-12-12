---
title: "AD_ARCHIVE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.975086
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ARCHIVE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Archive`, access level 7 - System - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_archive_id` | Archive | numeric(10,0) | PK | yes | Document and Report Archive |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) |  |  | Direct internal record ID |
| `ad_process_id` | Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  | Process or Report |
| `binarydata` | Binary Data | bytea |  |  | Binary Data |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `isreport` | Report | character(1) |  | yes | Indicates a Report record; default `'Y'::bpchar` |
| `ad_archive_uu` | AD_Archive_UU | character varying(36) |  |  | AD_Archive_UU; default `NULL::character varying` |
| `ad_storageprovider_id` | Storage Provider | numeric(10,0) | → [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  | Storage Provider; default `NULL::numeric` |
| `record_uu` | Record UUID | character varying(36) |  |  | Record UUID; default `NULL::character varying` |

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `isreport` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_archive.ad_archive_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_archive.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) | ad_archive.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_archive.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | ad_archive.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_PROCESS ||--o{ AD_ARCHIVE : ""
  AD_STORAGEPROVIDER ||--o{ AD_ARCHIVE : ""
  AD_TABLE ||--o{ AD_ARCHIVE : ""
  C_BPARTNER ||--o{ AD_ARCHIVE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-06-10T14:12 | iD11 | `create_index` |  |  |
| 2023-06-10T14:12 | iD11 | `add_column` | Record_UU |  |
| 2023-06-10T14:12 | iD11 | `create_index` |  |  |
| 2023-06-10T14:12 | iD11 | `add_column` | Record_UU |  |
| 2023-06-10T14:12 | iD11 | `create_index` |  |  |
| 2023-06-10T14:12 | iD11 | `create_index` |  |  |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-04-16T22:11 | i8.2 | `add_column` | AD_StorageProvider_ID | IDEMPIERE-4762 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.BinaryData.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_archive.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
