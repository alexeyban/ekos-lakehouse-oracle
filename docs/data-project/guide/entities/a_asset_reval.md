---
title: "Asset Revaluation (a_asset_reval)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.e304a0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Asset Revaluation (a_asset_reval)

Asset Revaluation (`a_asset_reval`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/a_asset_reval.md#what-it-is" facts="a903f4eff7c17dd2" status="template" -->
One row is one asset Revaluation, identified by `a_asset_reval_id`.
<!-- /ekos:narrated -->

## Lifecycle

An asset Revaluation moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 10 of 24 columns; every column is on the [reference page](../../source/data-model/a/a_asset_reval.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Asset Revaluation | `a_asset_reval_id` | Asset Revaluation |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Asset | `a_asset_id` | → A asset |
| money | Asset Cost | `a_asset_cost` | Asset Cost |
| money | Asset Cost Change | `a_asset_cost_change` | Asset Cost Change |
| dates | Account Date | `dateacct` | Accounting Date |
| dates | Document Date | `datedoc` | Date of the Document |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | Posting Type | `postingtype` | `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, and 1 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

3 yes/no flags (`Y`/`N`, booleans in silver): Posted (`posted`), Processed (`processed`), Process Now (`processing`).

## Relationships

Each asset Revaluation belongs to one a asset (`a_asset_id`).

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.A_ASSET_REVAL` (incremental load), conformed in silver as [ADEMPIERE__A_ASSET_REVAL](../../target/silver/tables/adempiere__a_asset_reval.md) ([how it is built](../../target/transformations/TR-275-adempiere__a_asset_reval.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `a_asset_reval`; 24 column(s), 1 declared reference(s); application model `org.compiere.model.X_A_Asset_Reval`. Every column, key, code and check: the [reference page](../../source/data-model/a/a_asset_reval.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.a_asset_reval.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
