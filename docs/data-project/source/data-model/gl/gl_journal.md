---
title: "GL_JOURNAL"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.30e122
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# GL_JOURNAL

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Journal`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `gl_journal_id` | numeric(10,0) | PK | yes | Journal |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `description` | character varying(255) |  | yes | Description |  |  |  |
| `postingtype` | character(1) |  | yes | Posting Type |  |  |  |
| `gl_budget_id` | numeric(10,0) |  |  | Budget | [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  |
| `gl_category_id` | numeric(10,0) |  | yes | GL Category | [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) |  |  |
| `datedoc` | timestamp without time zone |  | yes | Document Date |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_period_id` | numeric(10,0) |  | yes | Period | [C_PERIOD](../../../source/data-model/c/c_period.md) |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `currencyrate` | numeric |  | yes | Rate |  |  |  |
| `gl_journalbatch_id` | numeric(10,0) |  |  | Journal Batch | [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  |
| `totaldr` | numeric |  | yes | Total Debit |  |  |  |
| `totalcr` | numeric |  | yes | Total Credit |  |  |  |
| `controlamt` | numeric |  |  | Control Amount |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `c_conversiontype_id` | numeric(10,0) |  | yes | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `gl_journal_uu` | character varying(36) |  |  | GL_Journal_UU |  |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `gl_journal.gl_journal_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journal.gl_journal_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journal.gl_journal_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `gl_journal.gl_journal_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | gl_journal.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | gl_journal.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | gl_journal.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | gl_journal.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_PERIOD](../../../source/data-model/c/c_period.md) | gl_journal.c_period_id → c_period.c_period_id | NO ACTION |
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | gl_journal.gl_budget_id → gl_budget.gl_budget_id | NO ACTION |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | gl_journal.gl_category_id → gl_category.gl_category_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.reversal_id → gl_journal.gl_journal_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journal.gl_journalbatch_id → gl_journalbatch.gl_journalbatch_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_REVENUERECOGNITION_RUN](../../../source/data-model/c/c_revenuerecognition_run.md) | c_revenuerecognition_run.gl_journal_id → gl_journal.gl_journal_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.reversal_id → gl_journal.gl_journal_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.gl_journal_id → gl_journal.gl_journal_id | CASCADE |
| `I_FAJOURNAL` | i_fajournal.gl_journal_id → gl_journal.gl_journal_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.gl_journal_id → gl_journal.gl_journal_id | SET NULL |

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ GL_JOURNAL : ""
  C_CONVERSIONTYPE ||--o{ GL_JOURNAL : ""
  C_CURRENCY ||--o{ GL_JOURNAL : ""
  C_DOCTYPE ||--o{ GL_JOURNAL : ""
  C_PERIOD ||--o{ GL_JOURNAL : ""
  GL_BUDGET ||--o{ GL_JOURNAL : ""
  GL_CATEGORY ||--o{ GL_JOURNAL : ""
  GL_JOURNAL ||--o{ C_REVENUERECOGNITION_RUN : ""
  GL_JOURNAL ||--o{ GL_JOURNAL : ""
  GL_JOURNAL ||--o{ GL_JOURNALLINE : ""
  GL_JOURNAL ||--o{ I_FAJOURNAL : ""
  GL_JOURNAL ||--o{ I_GLJOURNAL : ""
  GL_JOURNALBATCH ||--o{ GL_JOURNAL : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_Currency_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.gl_journal.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
