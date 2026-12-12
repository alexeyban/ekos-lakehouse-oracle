---
title: "Bank Transfer (c_banktransfer)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.6bd626
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Bank Transfer (c_banktransfer)

Bank Transfer (`c_banktransfer`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/c_banktransfer.md#what-it-is" facts="3f0e2b5435e01670" status="template" -->
One row is one bank Transfer, identified by `c_banktransfer_id`.
<!-- /ekos:narrated -->

## Lifecycle

A bank Transfer moves Drafted (`DR`) → In Progress (`IP`) → Completed (`CO`) → Closed (`CL`). It leaves that path as Voided (`VO`) or Reversed (`RE`).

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

The fields a reader needs first, 14 of 34 columns; every column is on the [reference page](../../source/data-model/c/c_banktransfer.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Bank Transfer | `c_banktransfer_id` | Bank Transfer |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | From Bank Account | `from_c_bankaccount_id` | → C bankaccount |
| refers to | From Organization | `from_ad_org_id` | → Ad org |
| refers to | From Charge | `from_c_charge_id` | → C charge |
| refers to | From Bank Currency | `from_c_currency_id` | → C currency |
| money | From Amount | `from_amt` | From Amount |
| money | To Amount | `to_amt` | To Amount |
| money | Rate | `rate` | Rate or Tax or Exchange |
| dates | Payment date | `paydate` | Date Payment made |
| dates | Account Date | `dateacct` | Accounting Date |
| status | Document Action | `docaction` | `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, and 10 more |
| status | Document Status | `docstatus` | `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, and 8 more |
| status | From Tender Type | `from_tendertype` | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, and 2 more |

3 yes/no flags (`Y`/`N`, booleans in silver): Processed (`processed`), Process Now (`processing`), Override Currency Conversion Rate (`isoverridecurrencyrate`).

## Relationships

Each bank Transfer refers to a [c bpartner](../../guide/entities/c_bpartner.md) in 2 roles (`to_c_bpartner_id`, `from_c_bpartner_id`). Each bank Transfer refers to a c bankaccount in 2 roles (`from_c_bankaccount_id`, `to_c_bankaccount_id`). Each bank Transfer refers to a c charge in 2 roles (`from_c_charge_id`, `to_c_charge_id`). Each bank Transfer refers to a c currency in 2 roles (`from_c_currency_id`, `to_c_currency_id`). A bank Transfer may refer to a c conversiontype (`c_conversiontype_id`). It refers to 1 more tables. 2 table(s) point to it, among them c payment, c allocationline.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.C_BANKTRANSFER` (incremental load), conformed in silver as [ADEMPIERE__C_BANKTRANSFER](../../target/silver/tables/adempiere__c_banktransfer.md) ([how it is built](../../target/transformations/TR-369-adempiere__c_banktransfer.md)). No gold mart reads it yet.

## Watch out

No column is named like personal data.

2 open conflict(s) between sources about this table.

<details><summary>For engineers</summary>

Physical name `c_banktransfer`; 34 column(s), 6 declared reference(s); application model `org.compiere.model.X_C_BankTransfer`. Every column, key, code and check: the [reference page](../../source/data-model/c/c_banktransfer.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.c_banktransfer.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
