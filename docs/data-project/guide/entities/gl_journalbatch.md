---
title: "Journal Batch (gl_journalbatch)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.a48ed6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Journal Batch (gl_journalbatch)

Journal Batch (`gl_journalbatch`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/gl_journalbatch.md#what-it-is" facts="835eb2477af4fb3e" status="template" -->
One row is one journal Batch, identified by `gl_journalbatch_id`.
<!-- /ekos:narrated -->

## Lifecycle

A journal Batch moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 28 columns; every column is on the [reference page](../../source/data-model/gl/gl_journalbatch.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Journal Batch | `gl_journalbatch_id` | General Ledger Journal Batch |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | GL Category | `gl_category_id` | → Gl category |
| refers to | Period | `c_period_id` | → C period |
| refers to | Currency | `c_currency_id` | → C currency |
| refers to | Document Type | `c_doctype_id` | → C doctype |
| money | Total Debit | `totaldr` | Total debit in document currency |
| money | Total Credit | `totalcr` | Total Credit in document currency |
| money | Control Amount | `controlamt` | If not zero, the Debit amount of the document must be equal this amount |
| dates | Document Date | `datedoc` | Date of the Document |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Posting Type | `postingtype` | `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, and 1 more |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

3 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`), Processed (`processed`), Approved (`isapproved`).

## Relationships

Each journal Batch belongs to one c doctype (`c_doctype_id`). A journal Batch may refer to a c currency (`c_currency_id`). A journal Batch may refer to a c period (`c_period_id`). A journal Batch may refer to a gl category (`gl_category_id`). 6 table(s) point to it, among them a asset addition, gl journal, c recurring, c recurring run, i fajournal, i gljournal.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.GL_JOURNALBATCH` (full load), conformed in silver as [ADEMPIERE__GL_JOURNALBATCH](../../target/silver/tables/adempiere__gl_journalbatch.md) ([how it is built](../../target/transformations/TR-563-adempiere__gl_journalbatch.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `gl_journalbatch`; 28 column(s), 5 declared reference(s); application model `org.compiere.model.X_GL_JournalBatch`. Every column, key, code and check: the [reference page](../../source/data-model/gl/gl_journalbatch.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.gl_journalbatch.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
