---
title: "Asset Disposed (a_asset_disposed)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.0491a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Asset Disposed (a_asset_disposed)

Asset Disposed (`a_asset_disposed`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/a_asset_disposed.md#what-it-is" facts="90092885ae9bc66b" status="template" -->
One row is one asset Disposed, identified by `a_asset_disposed_id`.
<!-- /ekos:narrated -->

## Lifecycle

An asset Disposed moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 39 columns; every column is on the [reference page](../../source/data-model/a/a_asset_disposed.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Asset Disposed | `a_asset_disposed_id` | Asset Disposed |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Asset | `a_asset_id` | → A asset |
| refers to | Period | `c_period_id` | → C period |
| refers to | Asset Trade | `a_asset_trade_id` | → A asset |
| refers to | Invoice | `c_invoice_id` | → C invoice |
| money | Disposal Amount | `a_disposal_amt` | Disposal Amount |
| money | Asset Cost | `a_asset_cost` | Asset Cost |
| dates | Disposed Date | `a_disposed_date` | Disposed Date |
| dates | Document Date | `datedoc` | Date of the Document |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Disposed Reason | `a_disposed_reason` | `C` Charity, `D` Destroyed, `S` Scraped, `S1` Sold, and 2 more |
| status | Disposed Method | `a_disposed_method` | `C` Cash, `C_` Cash_, `PD` Partial Retirement, `PR` Preservation, and 4 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Processed (`processed`), Process Now (`processing`), Approved (`isapproved`), Disposed (`isdisposed`), Posted (`posted`).

## Relationships

A asset Disposed may refer to a [c invoice](../../guide/entities/c_invoice.md) (`c_invoice_id`). Each asset Disposed refers to a a asset in 2 roles (`a_asset_id`, `a_asset_trade_id`). A asset Disposed may refer to a c doctype (`c_doctype_id`). A asset Disposed may refer to a c invoiceline (`c_invoiceline_id`). A asset Disposed may refer to a c period (`c_period_id`). 1 table(s) point to it, among them a depreciation exp.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.A_ASSET_DISPOSED` (incremental load), conformed in silver as [ADEMPIERE__A_ASSET_DISPOSED](../../target/silver/tables/adempiere__a_asset_disposed.md) ([how it is built](../../target/transformations/TR-264-adempiere__a_asset_disposed.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `a_asset_disposed`; 39 column(s), 5 declared reference(s); application model `org.compiere.model.X_A_Asset_Disposed`. Every column, key, code and check: the [reference page](../../source/data-model/a/a_asset_disposed.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.a_asset_disposed.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
