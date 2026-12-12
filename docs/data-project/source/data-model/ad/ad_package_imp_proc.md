---
title: "AD_PACKAGE_IMP_PROC"
order: 102
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.871132
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_IMP_PROC

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp_Proc`, access level 6 - System - Client.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_package_imp_proc_id` | Package Imp. Proc | numeric(10,0) | yes |  | Package Imp. Proc. |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `ad_override_dict` | Update System Maintained Application Dictionary | character(1) |  | `Y` yes, `N` no | Update System Maintained Application Dictionary |
| `ad_package_dir` | Package Directory | character varying(255) |  |  | Package directory, default to AdempiereHome/packages |
| `ad_package_source` | Package Source | character varying(255) |  |  | Fully qualified package source file name |
| `ad_package_source_type` | Package Source Type | character varying(10) | yes | `File` File, `WS` WebService | Type of package source - file, ftp, webservice etc |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `ad_package_imp_proc_uu` | AD_Package_Imp_Proc_UU | character varying(36) |  |  | AD_Package_Imp_Proc_UU; default `NULL::character varying` |
| `dateprocessed` | Date Processed | timestamp without time zone |  |  | Date Processed |
| `p_msg` | Process Message | character varying(2000) |  |  | Process Message; default `NULL::character varying` |
| `name` | Name | character varying(500) | yes |  | Alphanumeric identifier of the entity |

key is given for 1 of 17 rows only: `ad_package_imp_proc_id` (PK).

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_IMP](../../../source/data-model/ad/ad_package_imp.md) | ad_package_imp.ad_package_imp_proc_id → ad_package_imp_proc.ad_package_imp_proc_id | NO ACTION |

```mermaid
erDiagram
  AD_PACKAGE_IMP_PROC ||--o{ AD_PACKAGE_IMP : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `AD_PACKAGE_SOURCE_TYPE` | `File` | File |
| `AD_PACKAGE_SOURCE_TYPE` | `WS` | WebService |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-30T15:14 | iD10 | `modify_column` | Name | IDEMPIERE-5243 |
| 2022-03-30T15:14 | iD10 | `modify_column` | Name | IDEMPIERE-5243 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_SOURCE_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | P_MSG | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_DIR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_IMP_PROC_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_imp_proc.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
