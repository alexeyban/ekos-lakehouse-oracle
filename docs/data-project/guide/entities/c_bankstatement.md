---
title: "Bank Statement (c_bankstatement)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.299a7f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Bank Statement (c_bankstatement)

Bank Statement (`c_bankstatement`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_bankstatement.md#what-it-is" facts="d416e9a382eefa54" status="template" -->
One row is one bank statement, identified by `c_bankstatement_id`.
<!-- /ekos:narrated -->

## Lifecycle

A bank statement moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 10 of 33 columns; every column is on the [reference page](../../source/data-model/c/c_bankstatement.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Bank Statement | `c_bankstatement_id` | Bank Statement of account |
| identity | Name | `name` | Alphanumeric identifier of the entity |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Bank Account | `c_bankaccount_id` | → Bank Account |
| refers to | Document Type | `c_doctype_id` | → Document Type |
| dates | Statement date | `statementdate` | Date of the statement |
| dates | EFT Statement Date | `eftstatementdate` | Electronic Funds Transfer Statement Date |
| dates | Account Date | `dateacct` | Accounting Date |
| codes | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| codes | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |

5 yes/no flags (`Y`/`N`, booleans in silver): Manual (`ismanual`), Process Now (`processing`), Processed (`processed`), Posted (`posted`), Approved (`isapproved`).

## Relationships

Each bank statement belongs to one bank account (`c_bankaccount_id`). Each bank statement belongs to one document type (`c_doctype_id`). A bank statement has many lines (`C_BANKSTATEMENTLINE`). 1 table(s) point to it, among them import bank statement.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_BANKSTATEMENT` (full load), conformed in silver as [ADEMPIERE__C_BANKSTATEMENT](../../target/silver/tables/adempiere__c_bankstatement.md) ([how it is built](../../target/transformations/TR-365-adempiere__c_bankstatement.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

<details><summary>For engineers</summary>

Physical name `c_bankstatement`; 33 column(s), 2 declared reference(s); application model `org.compiere.model.X_C_BankStatement`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_bankstatement.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_bankstatement.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
