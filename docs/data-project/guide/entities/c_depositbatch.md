---
title: "Deposit Batch (c_depositbatch)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.cac7f7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Deposit Batch (c_depositbatch)

Deposit Batch (`c_depositbatch`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_depositbatch.md#what-it-is" facts="fceb5a140681ed85" status="template" -->
One row is one deposit Batch, identified by `c_depositbatch_id`.
<!-- /ekos:narrated -->

## Lifecycle

A deposit Batch moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 10 of 22 columns; every column is on the [reference page](../../source/data-model/c/c_depositbatch.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Document No | `documentno` | Document sequence number of the document |
| identity | Deposit Batch | `c_depositbatch_id` | Deposit Batch |
| refers to | Bank Account | `c_bankaccount_id` | → C bankaccount |
| refers to | Document Type | `c_doctype_id` | → C doctype |
| refers to | Currency | `c_currency_id` | → C currency |
| money | Deposit Amount | `depositamt` | Deposit Amount |
| dates | Deposit Date | `datedeposit` | Deposit Date |
| dates | Document Date | `datedoc` | Date of the Document |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

1 yes/no flags (`Y`/`N`, booleans in silver): Processed (`processed`).

## Relationships

Each deposit Batch belongs to one c bankaccount (`c_bankaccount_id`). Each deposit Batch belongs to one c currency (`c_currency_id`). Each deposit Batch belongs to one c doctype (`c_doctype_id`). A deposit Batch has many lines (`C_DEPOSITBATCHLINE`). 2 table(s) point to it, among them c payment, c bankstatementline.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_DEPOSITBATCH` (full load), conformed in silver as [ADEMPIERE__C_DEPOSITBATCH](../../target/silver/tables/adempiere__c_depositbatch.md) ([how it is built](../../target/transformations/TR-417-adempiere__c_depositbatch.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_depositbatch`; 22 column(s), 3 declared reference(s); application model `org.compiere.model.X_C_DepositBatch`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_depositbatch.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_depositbatch.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
