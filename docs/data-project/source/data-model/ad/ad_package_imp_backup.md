---
title: "AD_PACKAGE_IMP_BACKUP"
order: 99
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4f9a72
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_IMP_BACKUP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp_Backup`, access level 6 - System - Client.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_package_imp_backup_id` | Imp. Package Backup | numeric(10,0) | PK | yes |  | Imp. Package Backup |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_package_imp_id` | Package Imp | numeric(10,0) |  | yes |  | Package Imp. |
| `ad_package_imp_detail_id` | Imp. Package Detail | numeric(10,0) |  | yes |  | Imp. Package Detail |
| `ad_table_id` | Table | numeric(10,0) |  |  |  | Database Table information |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_reference_id` | Reference | numeric(10,0) | → [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) |  |  | System Reference and Validation |
| `ad_package_imp_bck_dir` | Package Imp. Bck. Directory | character varying(255) |  |  |  | Package Imp. Bck. Directory |
| `ad_package_imp_org_dir` | Package Imp. Org. Dir | character varying(255) |  |  |  | Package Imp. Org. Dir. |
| `colvalue` | Col Value | character varying(2000) |  |  |  | Col Value |
| `uninstall` | Uninstall | character(1) |  |  | `Y` yes, `N` no | Uninstall |
| `ad_package_imp_backup_uu` | AD_Package_Imp_Backup_UU | character varying(36) |  |  |  | AD_Package_Imp_Backup_UU; default `NULL::character varying` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_package_imp_backup.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_REFERENCE](../../../source/data-model/ad/ad_reference.md) | ad_package_imp_backup.ad_reference_id → ad_reference.ad_reference_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_PACKAGE_IMP_BACKUP : ""
  AD_REFERENCE ||--o{ AD_PACKAGE_IMP_BACKUP : ""
```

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
| component | `org.adempiere.pipo` | read |  |  |

## Schema history

18 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | COLVALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_IMP_BCK_DIR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_IMP_ORG_DIR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_IMP_BACKUP_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_imp_backup.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
