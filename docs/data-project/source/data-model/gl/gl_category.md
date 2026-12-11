---
title: "GL_CATEGORY"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.587134
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_CATEGORY

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Category`, access level 2 - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_category_id` | numeric(10,0) | PK | yes | GL Category |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `categorytype` | character(1) |  | yes | Category Type |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `docbasetype` | character(3) |  |  |  |  |  |  |
| `gl_category_uu` | character varying(36) |  |  | GL_Category_UU |  |  |  |
| `value` | character varying(60) |  | yes | Search Key |  |  |  |
| `printname` | character varying(60) |  |  | Print Text |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.gl_category.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
