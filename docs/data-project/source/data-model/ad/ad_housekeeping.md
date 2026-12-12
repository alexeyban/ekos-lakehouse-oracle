---
title: "AD_HOUSEKEEPING"
order: 55
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.588643
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_HOUSEKEEPING

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_HouseKeeping`, access level 4 - System.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_housekeeping_id` | House Keeping Configuration | numeric(10,0) | yes |  | House Keeping Configuration |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant; default `NULL::numeric` |
| `ad_table_id` | Table | numeric(10,0) |  |  | Database Table information |
| `backupfolder` | Backup Folder | character varying(255) |  |  | Backup Folder |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isexportxmlbackup` | Export XML Backup | character(1) |  | `Y` yes, `N` no | Export XML Backup |
| `issaveinhistoric` | Save In Historic | character(1) |  | `Y` yes, `N` no | Save In Historic |
| `lastdeleted` | Last Deleted | numeric(10,0) |  |  | Last Deleted |
| `lastrun` | Last Run | timestamp without time zone |  |  | Last Run |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |
| `whereclause` | Sql WHERE | character varying(255) |  |  | Fully qualified SQL WHERE clause |
| `ad_housekeeping_uu` | AD_HouseKeeping_UU | character varying(36) |  |  | AD_HouseKeeping_UU; default `NULL::character varying` |
| `tablename` | DB Table Name | character varying(60) |  |  | Name of the table in the database |

key is given for 2 of 22 rows only: `ad_housekeeping_id` (PK); `ad_table_id` (→ [AD_TABLE](../../../source/data-model/ad/ad_table.md)).

## Check constraints

| name | expression |
|---|---|
| `ad_housekeeping.ad_housekeeping_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_housekeeping.ad_housekeeping_isexportxmlbackup_check` | `isexportxmlbackup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_housekeeping.ad_housekeeping_issaveinhistoric_check` | `issaveinhistoric = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_housekeeping.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TABLE ||--o{ AD_HOUSEKEEPING : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-03T12:26 | iD11 | `modify_column` | TableName | IDEMPIERE-6064 |
| 2024-04-03T12:26 | iD11 | `modify_column` | TableName | IDEMPIERE-6064 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | WHERECLAUSE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_HOUSEKEEPING_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_housekeeping.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
