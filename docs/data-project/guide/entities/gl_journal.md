---
title: "Journal (gl_journal)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.0fc4a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Journal (gl_journal)

Journal (`gl_journal`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/gl_journal.md#what-it-is" facts="c493b51d771a7a05" status="template" -->
One row is one journal, identified by `gl_journal_id`.
<!-- /ekos:narrated -->

## Lifecycle

A journal moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

Every status of Document Status (`docstatus`):

| status | meaning | role |
|---|---|---|
| `??` | Unknown |  |
| `AP` | Approved |  |
| `CL` | Closed | main path or exit |
| `CO` | Completed | main path or exit |
| `DR` | Drafted | main path or exit |
| `IN` | Invalid |  |
| `IP` | In Progress | main path or exit |
| `NA` | Not Approved |  |
| `RE` | Reversed | main path or exit |
| `VO` | Voided | main path or exit |
| `WC` | Waiting Confirmation |  |
| `WP` | Waiting Payment |  |

## Key fields

The fields a reader needs first, 14 of 36 columns; every column is on the [reference page](../../source/data-model/gl/gl_journal.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Journal | `gl_journal_id` | General Ledger Journal |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Accounting Schema | `c_acctschema_id` | → Accounting Schema |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| refers to | Budget | `gl_budget_id` | → Budget |
| refers to | GL Category | `gl_category_id` | → GL Category |
| money | Rate | `currencyrate` | Currency Conversion Rate |
| money | Total Debit | `totaldr` | Total debit in document currency |
| money | Total Credit | `totalcr` | Total Credit in document currency |
| money | Control Amount | `controlamt` | If not zero, the Debit amount of the document must be equal this amount |
| dates | Document Date | `datedoc` | Date of the Document |
| dates | Account Date | `dateacct` | Accounting Date |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Approved (`isapproved`), Printed (`isprinted`), Process Now (`processing`), Processed (`processed`), Posted (`posted`).

## Relationships

A journal may refer to a [journal batch](../../guide/entities/gl_journalbatch.md) (`gl_journalbatch_id`). Each journal belongs to one accounting schema (`c_acctschema_id`). Each journal belongs to one currency type (`c_conversiontype_id`). Each journal belongs to one document type (`c_doctype_id`). Each journal belongs to one period (`c_period_id`). It refers to 3 more tables. A journal has many lines (`GL_JOURNALLINE`). 3 table(s) point to it, among them revenue recognition run, FA journal, import GL journal.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.GL_JOURNAL` (full load), conformed in silver as [ADEMPIERE__GL_JOURNAL](../../target/silver/tables/adempiere__gl_journal.md) ([how it is built](../../target/transformations/TR-562-adempiere__gl_journal.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

The application requires `c_currency_id` but the database allows NULL there: rows written outside the application may lack them.

1 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `gl_journal`; 36 column(s), 9 declared reference(s); application model `org.compiere.model.X_GL_Journal`. Every column, key, code and check: the [reference page](../../source/data-model/gl/gl_journal.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.gl_journal.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
