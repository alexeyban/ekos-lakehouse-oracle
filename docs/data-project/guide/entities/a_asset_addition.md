---
title: "Asset Addition (a_asset_addition)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.f62abb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Asset Addition (a_asset_addition)

Asset Addition (`a_asset_addition`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/a_asset_addition.md#what-it-is" facts="781adcfaaafd1849" status="template" -->
One row is one asset Addition, identified by `a_asset_addition_id`.
<!-- /ekos:narrated -->

## Lifecycle

An asset Addition moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 52 columns; every column is on the [reference page](../../source/data-model/a/a_asset_addition.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Asset Addition | `a_asset_addition_id` | Asset Addition |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Asset | `a_asset_id` | → A asset |
| refers to | Invoice Line | `c_invoiceline_id` | → C invoiceline |
| refers to | Journal Batch | `gl_journalbatch_id` | → Gl journalbatch |
| refers to | Shipment/Receipt Line | `m_inoutline_id` | → M inoutline |
| money | Asset value | `assetvalueamt` | Book Value of the asset |
| money | Source Amount | `assetsourceamt` | Source Amount |
| money | Rate | `currencyrate` | Currency Conversion Rate |
| money | Entered Amount | `assetamtentered` | Entered Amount |
| dates | Document Date | `datedoc` | Date of the Document |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Posting Type | `postingtype` | `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, and 1 more |
| status | Source Type | `a_sourcetype` | `IMP` Imported, `INV` Invoice, `JRN` Journal Entry, `MAN` Manual, and 1 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Processed (`processed`), Create Asset (`a_createasset`), Approved (`isapproved`), Process Now (`processing`), Posted (`posted`).

## Relationships

A asset Addition may refer to a [c invoice](../../guide/entities/c_invoice.md) (`c_invoice_id`). A asset Addition may refer to a [c project](../../guide/entities/c_project.md) (`c_project_id`). A asset Addition may refer to a [gl journalbatch](../../guide/entities/gl_journalbatch.md) (`gl_journalbatch_id`). Each asset Addition belongs to one a asset (`a_asset_id`). Each asset Addition belongs to one c conversiontype (`c_conversiontype_id`). It refers to 10 more tables. 2 table(s) point to it, among them a asset change, a depreciation exp.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.A_ASSET_ADDITION` (incremental load), conformed in silver as [ADEMPIERE__A_ASSET_ADDITION](../../target/silver/tables/adempiere__a_asset_addition.md) ([how it is built](../../target/transformations/TR-259-adempiere__a_asset_addition.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `a_asset_addition`; 52 column(s), 15 declared reference(s); application model `org.compiere.model.X_A_Asset_Addition`. Every column, key, code and check: the [reference page](../../source/data-model/a/a_asset_addition.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.a_asset_addition.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
