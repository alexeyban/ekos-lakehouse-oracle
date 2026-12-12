---
title: "GL_JOURNAL"
order: 9
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a1f262
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# GL_JOURNAL

Area [GL](../../../source/data-model/gl/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_GL_Journal`, access level 1 - Org.

## Columns

36 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `gl_journal_id` | Journal | numeric(10,0) | PK | yes |  | General Ledger Journal |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes |  | Rules for accounting |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'N'::bpchar` |
| `description` | Description | character varying(255) |  | yes |  | Optional short description of the record |
| `postingtype` | Posting Type | character(1) |  | yes | `A` Actual, `B` Budget, `E` Commitment, [2 more](#codes) | The type of posted amount for the transaction |
| `gl_budget_id` | Budget | numeric(10,0) | → [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) |  |  | General Ledger Budget |
| `gl_category_id` | GL Category | numeric(10,0) | → [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | yes |  | General Ledger Category |
| `datedoc` | Document Date | timestamp without time zone |  | yes |  | Date of the Document |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_period_id` | Period | numeric(10,0) | → [C_PERIOD](../../../source/data-model/c/c_period.md) | yes |  | Period of the Calendar |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `currencyrate` | Rate | numeric |  | yes |  | Currency Conversion Rate; default `0` |
| `gl_journalbatch_id` | Journal Batch | numeric(10,0) | → [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) |  |  | General Ledger Journal Batch |
| `totaldr` | Total Debit | numeric |  | yes |  | Total debit in document currency; default `0` |
| `totalcr` | Total Credit | numeric |  | yes |  | Total Credit in document currency; default `0` |
| `controlamt` | Control Amount | numeric |  |  |  | If not zero, the Debit amount of the document must be equal this amount; default `0` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | yes |  | Currency Conversion Rate Type |
| `reversal_id` | Reversal ID | numeric(10,0) | → [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) |  |  | ID of document reversal |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `gl_journal_uu` | GL_Journal_UU | character varying(36) |  |  |  | GL_Journal_UU; default `NULL::character varying` |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record; default `NULL::bpchar` |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `POSTINGTYPE` | `A` | Actual |
| `POSTINGTYPE` | `B` | Budget |
| `POSTINGTYPE` | `E` | Commitment |
| `POSTINGTYPE` | `R` | Reservation |
| `POSTINGTYPE` | `S` | Statistical |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |

## Schema history

36 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_Currency_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.gl_journal.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
