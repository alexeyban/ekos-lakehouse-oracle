---
title: "AD_ARCHIVE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.17f5a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_ARCHIVE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Archive`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_archive_id` | numeric(10,0) | PK | yes | Archive |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `record_id` | numeric(10,0) |  |  | Record ID |  |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `binarydata` | bytea |  |  | Binary Data |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `isreport` | character(1) |  | yes | Report |  |  |  |
| `ad_archive_uu` | character varying(36) |  |  | AD_Archive_UU |  |  |  |
| `ad_storageprovider_id` | numeric(10,0) |  |  | Storage Provider | [AD_STORAGEPROVIDER](../../../source/data-model/ad/ad_storageprovider.md) |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_archive.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
