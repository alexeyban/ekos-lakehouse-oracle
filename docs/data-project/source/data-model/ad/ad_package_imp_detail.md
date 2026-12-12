---
title: "AD_PACKAGE_IMP_DETAIL"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.aaaa37
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_IMP_DETAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp_Detail`, access level 6 - System - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_package_imp_detail_id` | Imp. Package Detail | numeric(10,0) | PK | yes | Imp. Package Detail |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(2000) |  |  | Alphanumeric identifier of the entity |
| `ad_package_imp_id` | Package Imp | numeric(10,0) | → [AD_PACKAGE_IMP](../../../source/data-model/ad/ad_package_imp.md) | yes | Package Imp. |
| `record_id` | Record ID | numeric(10,0) |  | yes | Direct internal record ID |
| `ad_backup_id` | Backup | numeric(10,0) |  |  | Backup |
| `action` | Action | character varying(20) |  |  | Indicates the Action to be performed |
| `success` | Success | character varying(20) |  |  | Success |
| `type` | Type | character varying(60) |  |  | Type of Validation (SQL, Java Script, Java Language) |
| `tablename` | DB Table Name | character varying(60) |  |  | Name of the table in the database |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  | Database Table information |
| `uninstall` | Uninstall | character(1) |  |  | Uninstall |
| `ad_package_imp_detail_uu` | AD_Package_Imp_Detail_UU | character varying(36) |  |  | AD_Package_Imp_Detail_UU; default `NULL::character varying` |
| `execcode` | Execution Code | text |  |  | Execution Code |
| `result` | Result | text |  |  | Result of the action taken |
| `record_uu` | Record UUID | character varying(36) |  |  | Record UUID; default `NULL::character varying` |

values is given for 2 of 22 rows only: `isactive` (`Y` yes, `N` no); `uninstall` (`Y` yes, `N` no).

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_IMP](../../../source/data-model/ad/ad_package_imp.md) | ad_package_imp_detail.ad_package_imp_id → ad_package_imp.ad_package_imp_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_package_imp_detail.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_PACKAGE_IMP ||--o{ AD_PACKAGE_IMP_DETAIL : ""
  AD_TABLE ||--o{ AD_PACKAGE_IMP_DETAIL : ""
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

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-11-26T16:58 | iD11 | `add_column` | Record_UU |  |
| 2023-11-26T16:58 | iD11 | `add_column` | Record_UU |  |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-09-17T18:08 | i8.2 | `add_column` | ExecCode | IDEMPIERE-4968 |
| 2021-09-17T18:08 | i8.2 | `add_column` | Result | IDEMPIERE-4968 |
| 2021-09-17T18:08 | i8.2 | `add_column` | ExecCode | IDEMPIERE-4968 |
| 2021-09-17T18:08 | i8.2 | `add_column` | Result | IDEMPIERE-4968 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_imp_detail.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
