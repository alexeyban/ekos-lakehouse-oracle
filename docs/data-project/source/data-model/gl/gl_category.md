---
title: "GL_CATEGORY"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.451c81
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_CATEGORY

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Category`, access level 2 - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `gl_category_id` | GL Category | numeric(10,0) | yes |  | General Ledger Category |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `categorytype` | Category Type | character(1) | yes | `D` Document, `I` Import, `M` Manual, [1 more](#codes) | Source of the Journal with this category |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `docbasetype` |  | character(3) |  |  |  |
| `gl_category_uu` | GL_Category_UU | character varying(36) |  |  | GL_Category_UU; default `NULL::character varying` |
| `value` | Search Key | character varying(60) | yes |  | Search key for the record in the format required - must be unique; default `NULL::character varying` |
| `printname` | Print Text | character varying(60) |  |  | The label text to be printed on a document or correspondence.; default `NULL::character varying` |

key is given for 1 of 16 rows only: `gl_category_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `gl_category.gl_category_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_REVAL_ENTRY](../../../source/data-model/a/a_asset_reval_entry.md) | a_asset_reval_entry.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | a_depreciation_entry.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_doctype.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) | gl_category_trl.gl_category_id → gl_category.gl_category_id | CASCADE |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journalbatch.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | gl_journalgenerator.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [GL_JOURNALGENERATORSOURCE](../../../source/data-model/gl/gl_journalgeneratorsource.md) | gl_journalgeneratorsource.gl_category_id → gl_category.gl_category_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.gl_category_id → gl_category.gl_category_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.gl_category_id → gl_category.gl_category_id | SET NULL |

```mermaid
erDiagram
  GL_CATEGORY ||--o{ A_ASSET_REVAL_ENTRY : ""
  GL_CATEGORY ||--o{ A_DEPRECIATION_ENTRY : ""
  GL_CATEGORY ||--o{ C_DOCTYPE : ""
  GL_CATEGORY ||--o{ FACT_ACCT : ""
  GL_CATEGORY ||--o{ GL_CATEGORY_TRL : ""
  GL_CATEGORY ||--o{ GL_JOURNAL : ""
  GL_CATEGORY ||--o{ GL_JOURNALBATCH : ""
  GL_CATEGORY ||--o{ GL_JOURNALGENERATOR : ""
  GL_CATEGORY ||--o{ GL_JOURNALGENERATORSOURCE : ""
  GL_CATEGORY ||--o{ I_FAJOURNAL : ""
  GL_CATEGORY ||--o{ I_GLJOURNAL : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CATEGORYTYPE` | `D` | Document |
| `CATEGORYTYPE` | `I` | Import |
| `CATEGORYTYPE` | `M` | Manual |
| `CATEGORYTYPE` | `S` | System generated |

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

24 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-30T11:23 | iD10 | `add_column` | PrintName | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `modify_column` | Value | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `modify_column` | Value | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `create_index` |  | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `modify_column` | Value | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `add_column` | Value | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `add_column` | PrintName | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `create_index` |  | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `modify_column` | Value | IDEMPIERE-5505 |
| 2022-11-30T11:23 | iD10 | `add_column` | Value | IDEMPIERE-5505 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_category.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
