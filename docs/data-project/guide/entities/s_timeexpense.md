---
title: "Expense Report (s_timeexpense)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.a06461
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Expense Report (s_timeexpense)

Expense Report (`s_timeexpense`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/s_timeexpense.md#what-it-is" facts="fdcd862d91d09c75" status="template" -->
One row is one expense report, identified by `s_timeexpense_id`.
<!-- /ekos:narrated -->

## Lifecycle

An expense report moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 9 of 21 columns; every column is on the [reference page](../../source/data-model/s/s_timeexpense.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Expense Report | `s_timeexpense_id` | Time and Expense Report |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Business Partner | `c_bpartner_id` | → Business Partner |
| refers to | Price List | `m_pricelist_id` | → Price List |
| refers to | Warehouse | `m_warehouse_id` | → Warehouse |
| money | Approval Amount | `approvalamt` | Document Approval Amount |
| dates | Report Date | `datereport` | Expense/Time Report Date |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

3 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`), Processed (`processed`), Approved (`isapproved`).

## Relationships

Each expense report belongs to one [business partner](../../guide/entities/c_bpartner.md) (`c_bpartner_id`). Each expense report belongs to one price list (`m_pricelist_id`). Each expense report belongs to one warehouse (`m_warehouse_id`). An expense report has many lines (`S_TIMEEXPENSELINE`).

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.S_TIMEEXPENSE` (full load), conformed in silver as [ADEMPIERE__S_TIMEEXPENSE](../../target/silver/tables/adempiere__s_timeexpense.md) ([how it is built](../../target/transformations/TR-817-adempiere__s_timeexpense.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `s_timeexpense`; 21 column(s), 3 declared reference(s); application model `org.compiere.model.X_S_TimeExpense`. Every column, key, code and check: the [reference page](../../source/data-model/s/s_timeexpense.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.s_timeexpense.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
