---
title: "AD_STORAGEPROVIDER"
order: 172
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.06f4c7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_STORAGEPROVIDER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_StorageProvider`, access level 6 - System - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant; default `NULL::numeric` |
| `ad_storageprovider_id` | Storage Provider | numeric(10,0) | yes |  | Storage Provider |
| `ad_storageprovider_uu` | AD_StorageProvider_UU | character varying(36) |  |  | AD_StorageProvider_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records; default `NULL::numeric` |
| `folder` | Folder | character varying(255) |  |  | A folder on a local or remote system to store data into; default `NULL::character varying` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `method` | Method | character varying(60) |  | `DB` Database, `DB_LOB` Database with Large Object Support, `FileSystem` File System | Method; default `NULL::character varying` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `password` |  | character varying(255) |  |  | ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records; default `NULL::numeric` |
| `url` | URL | character varying(225) |  |  | Full URL address - e.g. http://www.idempiere.org; default `NULL::character varying` |
| `username` | User Name | character varying(60) |  |  | User Name; default `NULL::character varying` |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |

key is given for 1 of 16 rows only: `ad_storageprovider_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_storageprovider.ad_storageprovider_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_storageprovider.ad_storageprovider_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ARCHIVE](../../../source/data-model/ad/ad_archive.md) | ad_archive.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |
| [AD_ATTACHMENT](../../../source/data-model/ad/ad_attachment.md) | ad_attachment.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_image.ad_storageprovider_id → ad_storageprovider.ad_storageprovider_id | NO ACTION |

```mermaid
erDiagram
  AD_STORAGEPROVIDER ||--o{ AD_ARCHIVE : ""
  AD_STORAGEPROVIDER ||--o{ AD_ATTACHMENT : ""
  AD_STORAGEPROVIDER ||--o{ AD_CLIENTINFO : ""
  AD_STORAGEPROVIDER ||--o{ AD_IMAGE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `METHOD` | `DB` | Database |
| `METHOD` | `DB_LOB` | Database with Large Object Support |
| `METHOD` | `FileSystem` | File System |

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

## Schema history

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-04-16T17:30 | i8.2 | `add_column` | IsDefault | IDEMPIERE-4763 |
| 2021-04-16T17:30 | i8.2 | `add_column` | IsDefault | IDEMPIERE-4763 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | USERNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_STORAGEPROVIDER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | URL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PASSWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_storageprovider.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
