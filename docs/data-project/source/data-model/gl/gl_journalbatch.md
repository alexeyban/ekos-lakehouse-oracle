---
title: "GL_JOURNALBATCH"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.72af77
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_JOURNALBATCH

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_JournalBatch`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_journalbatch_id` | numeric(10,0) | PK | yes | Journal Batch |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `description` | character varying(255) |  | yes | Description |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `gl_category_id` | numeric(10,0) |  |  | GL Category | [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  |
| `datedoc` | timestamp without time zone |  |  | Document Date |  |  |  |
| `dateacct` | timestamp without time zone |  |  | Account Date |  |  |  |
| `c_period_id` | numeric(10,0) |  |  | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `totaldr` | numeric |  | yes | Total Debit |  |  |  |
| `totalcr` | numeric |  | yes | Total Credit |  |  |  |
| `controlamt` | numeric |  |  | Control Amount |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `isapproved` | character(1) |  |  | Approved |  |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  |
| `gl_journalbatch_uu` | character varying(36) |  |  | GL_JournalBatch_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `gl_journalbatch.gl_journalbatch_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalbatch.gl_journalbatch_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journalbatch.gl_journalbatch_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | gl_journalbatch.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | gl_journalbatch.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | gl_journalbatch.c_period_id → c_period.c_period_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | gl_journalbatch.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journalbatch.reversal_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | c_recurring_run.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | CASCADE |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journalbatch.reversal_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | SET NULL |

```mermaid
erDiagram
  C_CURRENCY ||--o{ GL_JOURNALBATCH : ""
  C_DOCTYPE ||--o{ GL_JOURNALBATCH : ""
  C_PERIOD ||--o{ GL_JOURNALBATCH : ""
  GL_CATEGORY ||--o{ GL_JOURNALBATCH : ""
  GL_JOURNALBATCH ||--o{ A_ASSET_ADDITION : ""
  GL_JOURNALBATCH ||--o{ C_RECURRING : ""
  GL_JOURNALBATCH ||--o{ C_RECURRING_RUN : ""
  GL_JOURNALBATCH ||--o{ GL_JOURNAL : ""
  GL_JOURNALBATCH ||--o{ GL_JOURNALBATCH : ""
  GL_JOURNALBATCH ||--o{ I_FAJOURNAL : ""
  GL_JOURNALBATCH ||--o{ I_GLJOURNAL : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.gl_journalbatch.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
