---
title: "A_ASSET_CLASS"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.097cdf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_CLASS

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Class`, access level 7 - System - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `a_asset_class_id` | Asset class | numeric(10,0) | yes | Asset class |
| `description` | Description | character varying(2000) |  | Optional short description of the record |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | Organizational entity within tenant; default `NULL::numeric` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `isactive` | Active | character(1) |  | The record is active in the system; default `NULL::bpchar` |
| `value` | Search Key | character varying(40) | yes | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(2000) | yes | Alphanumeric identifier of the entity |
| `a_life_period_min` | Life periods (min) | numeric(10,0) | yes | Life periods (min) |
| `a_life_period_max` | Life periods (max) | numeric(10,0) | yes | Life periods (max) |
| `a_value_2004` | Value 2004 | character varying(40) |  | Value 2004; default `NULL::character varying` |
| `a_life_period_2004` | Life Periods 2004 (min) | numeric(10,0) |  | Life Periods 2004 (min); default `NULL::numeric` |
| `mfx_grupa` | Fixed Asset Group | numeric(10,0) |  | Fixed Asset Group; default `NULL::numeric` |
| `mfx_subgrupa` | Fixed Asset Subgroup | numeric(10,0) |  | Fixed Asset Subgroup; default `NULL::numeric` |
| `mfx_clasa` | Fixed Asset Class | numeric(10,0) |  | Fixed Asset Class; default `NULL::numeric` |
| `mfx_subclasa` | Fixed Asset Subclass | numeric(10,0) |  | Fixed Asset Subclass; default `NULL::numeric` |
| `a_asset_class_uu` | A_Asset_Class_UU | character varying(36) |  | A_Asset_Class_UU; default `NULL::character varying` |

key is given for 1 of 20 rows only: `a_asset_class_id` (PK).

values is given for 1 of 20 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `a_asset_class.a_asset_class_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |
| [A_ASSET_GROUP](../../../source/data-model/a/a_asset_group.md) | a_asset_group.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.a_asset_class_id → a_asset_class.a_asset_class_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET_CLASS ||--o{ A_ASSET : ""
  A_ASSET_CLASS ||--o{ A_ASSET_GROUP : ""
  A_ASSET_CLASS ||--o{ I_FIXEDASSET : ""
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
| component | `org.adempiere.base` | read |  |  |

## Schema history

29 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_VALUE_2004 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_CLASS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_class.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
