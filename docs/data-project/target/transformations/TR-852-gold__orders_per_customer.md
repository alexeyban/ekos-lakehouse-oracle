---
title: "TR-852 gold__orders_per_customer"
order: 1251
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d59377
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-852 gold__orders_per_customer

How `gold.orders_per_customer` is built from 2 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-852 |
| Input | [ADEMPIERE__C_BPARTNER](../../target/silver/tables/adempiere__c_bpartner.md)<br>[ADEMPIERE__C_ORDER](../../target/silver/tables/adempiere__c_order.md) |
| Output | `gold.orders_per_customer` — [model page](../../target/gold/marts/orders_per_customer.md) |
| Type | aggregation, join/conform, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. Read `ADEMPIERE__C_ORDER` as `C_ORDER`.
2. Join `ADEMPIERE__C_BPARTNER` as `C_BPARTNER` (left) on `"C_ORDER"."C_BPARTNER_ID" = "C_BPARTNER"."C_BPARTNER_ID"`.
3. Keep rows where `"C_ORDER"."ISACTIVE" = TRUE`.
4. Keep rows where `"C_ORDER"."DOCSTATUS" = 'CO'`.
5. `month` = `C_ORDER.CREATED` truncated to the month.
6. Rename `C_BPARTNER.NAME` to `customer`.
7. `count_of_c_order_id` = the number of rows.
8. One row per `DATE_TRUNC('MONTH', "C_ORDER"."CREATED")`, `"C_BPARTNER"."NAME"`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-012 | `orders_per_customer.count_of_c_order_id` is count of c_order. | — |
| BR-013 | `orders_per_customer.customer` is c_bpartner.name via c_order.c_bpartner_id. | — |
| BR-014 | `orders_per_customer` counts only rows where `C_ORDER.ISACTIVE = true`. | — |
| BR-015 | `orders_per_customer` counts only rows where `c_order.docstatus = 'CO'`. | — |
| BR-016 | `orders_per_customer.month` is month of C_ORDER.CREATED. | — |
| CON-544 | `gold.orders_per_customer` has one row per `month`, `customer`. | unique combination (month, customer): not run |

## Error handling

- Rows dropped, not kept anywhere: rows failing `"C_ORDER"."ISACTIVE" = TRUE`; rows failing `"C_ORDER"."DOCSTATUS" = 'CO'`.
- 1 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `gold.orders_per_customer` — [model page](../../target/gold/marts/orders_per_customer.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-gold__orders_per_customer-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
