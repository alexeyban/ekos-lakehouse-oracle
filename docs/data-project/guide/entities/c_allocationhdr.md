---
title: "Allocation (c_allocationhdr)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.b8e231
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Allocation (c_allocationhdr)

Allocation (`c_allocationhdr`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_allocationhdr.md#what-it-is" facts="aec9418f5b74d31e" status="template" -->
One row is one allocation, identified by `c_allocationhdr_id`.
<!-- /ekos:narrated -->

## Lifecycle

An allocation moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 10 of 25 columns; every column is on the [reference page](../../source/data-model/c/c_allocationhdr.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Allocation | `c_allocationhdr_id` | Payment allocation |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Currency | `c_currency_id` | → C currency |
| refers to | Reversal ID | `reversal_id` | → C allocationhdr |
| refers to | Document Type | `c_doctype_id` | → C doctype |
| money | Approval Amount | `approvalamt` | Document Approval Amount |
| dates | Transaction Date | `datetrx` | Transaction Date |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Manual (`ismanual`), Approved (`isapproved`), Process Now (`processing`), Processed (`processed`), Posted (`posted`).

## Relationships

Each allocation belongs to one c currency (`c_currency_id`). A allocation may refer to a c doctype (`c_doctype_id`). 1 table(s) point to it, among them c allocationline.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_ALLOCATIONHDR` (full load), conformed in silver as [ADEMPIERE__C_ALLOCATIONHDR](../../target/silver/tables/adempiere__c_allocationhdr.md) ([how it is built](../../target/transformations/TR-358-adempiere__c_allocationhdr.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_allocationhdr`; 25 column(s), 3 declared reference(s); application model `org.compiere.model.X_C_AllocationHdr`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_allocationhdr.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_allocationhdr.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
