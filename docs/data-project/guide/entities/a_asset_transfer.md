---
title: "A asset transfer (a_asset_transfer)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.2781ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A asset transfer (a_asset_transfer)

A asset transfer (`a_asset_transfer`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/a_asset_transfer.md#what-it-is" facts="2b880634f0a7d6e4" status="template" -->
One row is one a asset transfer, identified by `a_asset_transfer_id`.
<!-- /ekos:narrated -->

## Lifecycle

An a asset transfer moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 52 columns; every column is on the [reference page](../../source/data-model/a/a_asset_transfer.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | A_Asset_Transfer_ID | `a_asset_transfer_id` | A_Asset_Transfer_ID |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Accumulated Depreciation Account | `a_accumdepreciation_acct` | → C validcombination |
| refers to | Period | `c_period_id` | → C period |
| refers to | Accounting Schema | `c_acctschema_id` | → C acctschema |
| refers to | Asset | `a_asset_id` | → A asset |
| money | Disposal Revenue | `a_disposal_revenue` | Disposal Revenue |
| money | Disposal Revenue Acct (new) | `a_disposal_revenue_new_acct` | Disposal Revenue Acct (new) |
| money | Disposal Revenue Acct | `a_disposal_revenue_acct` | Disposal Revenue Acct |
| dates | Account Date | `dateacct` | Accounting Date |
| dates | Document Date | `datedoc` | Date of the Document |
| status | Posting Type | `postingtype` | `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, and 1 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |

5 yes/no flags (`Y`/`N`, booleans in silver): A_Transfer_Balance_IS (`a_transfer_balance_is`), A_Transfer_Balance (`a_transfer_balance`), Process Now (`processing`), Processed (`processed`), Posted (`posted`).

## Relationships

Each a asset transfer belongs to one a asset (`a_asset_id`). Each a asset transfer belongs to one c acctschema (`c_acctschema_id`). A a asset transfer may refer to a c period (`c_period_id`). A a asset transfer may refer to a c validcombination (`a_accumdepreciation_acct`).

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.A_ASSET_TRANSFER` (incremental load), conformed in silver as [ADEMPIERE__A_ASSET_TRANSFER](../../target/silver/tables/adempiere__a_asset_transfer.md) ([how it is built](../../target/transformations/TR-280-adempiere__a_asset_transfer.md)). No gold mart reads it yet.

## Watch out

Columns that may hold personal data: `a_disposal_loss_new` may hold personal data (national id); `a_disposal_loss_new_acct` may hold personal data (national id). Masking is decided per column in the lakehouse settings.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `a_asset_transfer`; 52 column(s), 4 declared reference(s); application model `org.compiere.model.X_A_Asset_Transfer`. Every column, key, code and check: the [reference page](../../source/data-model/a/a_asset_transfer.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.a_asset_transfer.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
