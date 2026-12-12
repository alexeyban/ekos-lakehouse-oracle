---
title: "Cash Journal (c_cash)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.be7a32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Cash Journal (c_cash)

Cash Journal (`c_cash`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_cash.md#what-it-is" facts="2730c7110bc52455" status="template" -->
One row is one cash Journal, identified by `c_cash_id`.
<!-- /ekos:narrated -->

## Lifecycle

A cash Journal moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 10 of 30 columns; every column is on the [reference page](../../source/data-model/c/c_cash.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Cash Journal | `c_cash_id` | Cash Journal |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| refers to | Cash Book | `c_cashbook_id` | → C cashbook |
| refers to | Project | `c_project_id` | → C project |
| refers to | Campaign | `c_campaign_id` | → C campaign |
| refers to | Activity | `c_activity_id` | → C activity |
| dates | Statement date | `statementdate` | Date of the statement |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

4 yes/no flags (`Y`/`N`, booleans in silver): Process Now (`processing`), Processed (`processed`), Posted (`posted`), Approved (`isapproved`).

## Relationships

A cash Journal may refer to a [c project](../../guide/entities/c_project.md) (`c_project_id`). Each cash Journal belongs to one c cashbook (`c_cashbook_id`). A cash Journal may refer to a c activity (`c_activity_id`). A cash Journal may refer to a c campaign (`c_campaign_id`). Each cash Journal refers to a c elementvalue in 2 roles (`user1_id`, `user2_id`). It refers to 1 more tables. A cash Journal has many lines (`C_CASHLINE`).

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_CASH` (full load), conformed in silver as [ADEMPIERE__C_CASH](../../target/silver/tables/adempiere__c_cash.md) ([how it is built](../../target/transformations/TR-386-adempiere__c_cash.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_cash`; 30 column(s), 6 declared reference(s); application model `org.compiere.model.X_C_Cash`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_cash.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_cash.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
