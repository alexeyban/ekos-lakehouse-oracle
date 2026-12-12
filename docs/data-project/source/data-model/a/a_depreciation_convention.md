---
title: "A_DEPRECIATION_CONVENTION"
order: 29
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.cae609
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_DEPRECIATION_CONVENTION

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Convention`, access level 7 - System - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `a_depreciation_convention_id` | Depreciation Convention | numeric(10,0) | yes |  | Depreciation Convention |
| `description` | Description | character varying(510) |  |  | Optional short description of the record |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `conventiontype` | Convention Type | character varying(10) |  |  | Convention Type |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `textmsg` | Text Message | character varying(2000) |  |  | Text Message |
| `name` | Name | character varying(120) |  |  | Alphanumeric identifier of the entity |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now; default `NULL::bpchar` |
| `a_depreciation_convention_uu` | A_Depreciation_Convention_UU | character varying(36) |  |  | A_Depreciation_Convention_UU; default `NULL::character varying` |

key is given for 1 of 15 rows only: `a_depreciation_convention_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_convention.a_depreciation_convention_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | a_asset_acct.a_depreciation_conv_id → a_depreciation_convention.a_depreciation_convention_id | NO ACTION |
| [A_ASSET_GROUP_ACCT](../../../source/data-model/a/a_asset_group_acct.md) | a_asset_group_acct.a_depreciation_conv_id → a_depreciation_convention.a_depreciation_convention_id | NO ACTION |

```mermaid
erDiagram
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_ACCT : ""
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_GROUP_ACCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_CONVENTION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TEXTMSG | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONVENTIONTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_depreciation_convention.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
