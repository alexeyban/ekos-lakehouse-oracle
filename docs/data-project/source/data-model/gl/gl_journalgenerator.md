---
title: "GL_JOURNALGENERATOR"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d77e23
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_JOURNALGENERATOR

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_JournalGenerator`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_journalgenerator_id` | numeric(10,0) | PK | yes | GL Journal Generator |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_elementvalueadjustdr_id` | numeric(10,0) |  |  | Account Adjust DR | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_elementvalueadjustcr_id` | numeric(10,0) |  |  | Account Adjust CR | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  |  | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `gl_category_id` | numeric(10,0) |  |  | GL Category | [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  |
| `generategljournal` | character(1) |  |  | Generate GL Journal |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  |  | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `postingtype` | character(1) |  |  | Posting Type |  |  |  |
| `gl_journalgenerator_uu` | character varying(36) |  |  | GL_JournalGenerator_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `gl_journalgenerator.gl_journalgenerator_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | gl_journalgenerator.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | gl_journalgenerator.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | gl_journalgenerator.c_elementvalueadjustcr_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | gl_journalgenerator.gl_category_id → gl_category.gl_category_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [GL_JOURNALGENERATORLINE](../../../source/data-model/gl/gl_journalgeneratorline.md) | gl_journalgeneratorline.gl_journalgenerator_id → gl_journalgenerator.gl_journalgenerator_id | NO ACTION |

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ GL_JOURNALGENERATOR : ""
  C_DOCTYPE ||--o{ GL_JOURNALGENERATOR : ""
  C_ELEMENTVALUE ||--o{ GL_JOURNALGENERATOR : ""
  GL_CATEGORY ||--o{ GL_JOURNALGENERATOR : ""
  GL_JOURNALGENERATOR ||--o{ GL_JOURNALGENERATORLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

38 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-06T18:11 | i7.1z | `modify_column` | GenerateGLJournal | IDEMPIERE-4398 |
| 2020-08-06T18:11 | i7.1z | `modify_column` | GenerateGLJournal | IDEMPIERE-4398 |
| 2020-08-06T18:11 | i7.1z | `modify_column` | GenerateGLJournal | IDEMPIERE-4398 |

## Notes

<!-- ekos:manual id="table.gl_journalgenerator.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
