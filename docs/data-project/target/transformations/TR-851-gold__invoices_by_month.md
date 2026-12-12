---
title: "TR-851 gold__invoices_by_month"
order: 1250
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.eaca07
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-851 gold__invoices_by_month

How `gold.invoices_by_month` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-851 |
| Input | [ADEMPIERE__C_INVOICE](../../target/silver/tables/adempiere__c_invoice.md) |
| Output | `gold.invoices_by_month` — [model page](../../target/gold/marts/invoices_by_month.md) |
| Type | aggregation, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. Read `ADEMPIERE__C_INVOICE` as `C_INVOICE`.
2. Keep rows where `"C_INVOICE"."DOCSTATUS" = 'CO'`.
3. Keep rows where `"C_INVOICE"."ISSOTRX" = TRUE`.
4. `month` = `C_INVOICE.DATEINVOICED` truncated to the month.
5. `invoiced` = the sum of `C_INVOICE.GRANDTOTAL`.
6. `invoices` = the number of rows.
7. One row per `DATE_TRUNC('MONTH', "C_INVOICE"."DATEINVOICED")`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-007 | `invoices_by_month` counts only rows where `c_invoice.docstatus = 'CO'`. | — |
| BR-008 | `invoices_by_month` counts only rows where `c_invoice.issotrx is true`. | — |
| BR-009 | `invoices_by_month.invoiced` is sum of c_invoice.grandtotal. | — |
| BR-010 | `invoices_by_month.invoices` is count of c_invoice. | — |
| BR-011 | `invoices_by_month.month` is month of c_invoice.dateinvoiced. | — |
| CON-543 | `gold.invoices_by_month` has one row per `month`. | unique combination (month): not run |

## Error handling

- Rows dropped, not kept anywhere: rows failing `"C_INVOICE"."DOCSTATUS" = 'CO'`; rows failing `"C_INVOICE"."ISSOTRX" = TRUE`.
- 1 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `gold.invoices_by_month` — [model page](../../target/gold/marts/invoices_by_month.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-gold__invoices_by_month-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
