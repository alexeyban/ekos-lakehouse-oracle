---
title: "TR-853 gold__sales_by_month"
order: 1252
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0c5d2d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-853 gold__sales_by_month

How `gold.sales_by_month` is built from 2 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-853 |
| Input | [ADEMPIERE__C_BPARTNER](../../target/silver/tables/adempiere__c_bpartner.md)<br>[ADEMPIERE__C_ORDER](../../target/silver/tables/adempiere__c_order.md) |
| Output | `gold.sales_by_month` — [model page](../../target/gold/marts/sales_by_month.md) |
| Type | aggregation, join/conform, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. Read `ADEMPIERE__C_ORDER` as `C_ORDER`.
2. Join `ADEMPIERE__C_BPARTNER` as `C_BPARTNER` (left) on `"C_ORDER"."C_BPARTNER_ID" = "C_BPARTNER"."C_BPARTNER_ID"`.
3. Keep rows where `"C_ORDER"."ISSOTRX" = TRUE`.
4. Keep rows where `"C_ORDER"."DOCSTATUS" = 'CO'`.
5. `month` = `C_ORDER.DATEORDERED` truncated to the month.
6. Rename `C_BPARTNER.NAME` to `customer`.
7. `total` = the sum of `C_ORDER.GRANDTOTAL`.
8. `orders` = the number of rows.
9. One row per `DATE_TRUNC('MONTH', "C_ORDER"."DATEORDERED")`, `"C_BPARTNER"."NAME"`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-017 | `sales_by_month.customer` is c_bpartner.name via c_order.c_bpartner_id. | — |
| BR-018 | `sales_by_month` counts only rows where `c_order.docstatus = 'CO'`. | — |
| BR-019 | `sales_by_month` counts only rows where `c_order.issotrx is true`. | — |
| BR-020 | `sales_by_month.month` is month of c_order.dateordered. | — |
| BR-021 | `sales_by_month.orders` is count of c_order. | — |
| BR-022 | `sales_by_month.total` is sum of c_order.grandtotal. | — |
| CON-545 | `gold.sales_by_month` has one row per `month`, `customer`. | unique combination (month, customer): not run |

## Error handling

- Rows dropped, not kept anywhere: rows failing `"C_ORDER"."ISSOTRX" = TRUE`; rows failing `"C_ORDER"."DOCSTATUS" = 'CO'`.
- 1 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `gold.sales_by_month` — [model page](../../target/gold/marts/sales_by_month.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-gold__sales_by_month-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
