---
title: "Depreciation Entry (a_depreciation_entry)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.9e20a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Depreciation Entry (a_depreciation_entry)

Depreciation Entry (`a_depreciation_entry`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/a_depreciation_entry.md#what-it-is" facts="33eb068f7676be1c" status="template" -->
One row is one depreciation Entry, identified by `a_depreciation_entry_id`.
<!-- /ekos:narrated -->

## Lifecycle

A depreciation Entry moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 12 of 27 columns; every column is on the [reference page](../../source/data-model/a/a_depreciation_entry.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Depreciation Entry | `a_depreciation_entry_id` | Depreciation Entry |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Currency | `c_currency_id` | → C currency |
| refers to | Period | `c_period_id` | → C period |
| refers to |  | `gl_category_id` | → Gl category |
| refers to | Document Type | `c_doctype_id` | → C doctype |
| dates | Document Date | `datedoc` | Date of the Document |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Entry Type | `a_entry_type` | `DEP` Depreciation, `DIS` Disposals, `FOR` Forecasts, `NEW` New, and 2 more |
| status | Posting Type | `postingtype` | `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, and 1 more |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

4 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`), Processed (`processed`), Approved (`isapproved`), Posted (`posted`).

## Relationships

Each depreciation Entry belongs to one c acctschema (`c_acctschema_id`). Each depreciation Entry belongs to one c currency (`c_currency_id`). Each depreciation Entry belongs to one c doctype (`c_doctype_id`). Each depreciation Entry belongs to one c period (`c_period_id`). A depreciation Entry may refer to a gl category (`gl_category_id`). 1 table(s) point to it, among them a depreciation exp.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.A_DEPRECIATION_ENTRY` (incremental load), conformed in silver as [ADEMPIERE__A_DEPRECIATION_ENTRY](../../target/silver/tables/adempiere__a_depreciation_entry.md) ([how it is built](../../target/transformations/TR-286-adempiere__a_depreciation_entry.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `a_depreciation_entry`; 27 column(s), 5 declared reference(s); application model `org.compiere.model.X_A_Depreciation_Entry`. Every column, key, code and check: the [reference page](../../source/data-model/a/a_depreciation_entry.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.a_depreciation_entry.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
