---
title: "TR-767 ADEMPIERE__PP_ORDER_COST"
order: 1166
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.63f55c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-767 ADEMPIERE__PP_ORDER_COST

How `silver_ADEMPIERE.PP_ORDER_COST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-767 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_COST` (from [ADEMPIERE.PP_ORDER_COST](../../source/data-model/pp/pp_order_cost.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_COST` — [model page](../../target/silver/tables/adempiere__pp_order_cost.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_COST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_COST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_COST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `C_ACCTSCHEMA_ID`, `COSTINGMETHOD`, `CREATED`, `CREATEDBY`, `CUMULATEDAMT`, `CUMULATEDAMTPOST`, `CUMULATEDQTY`, `CUMULATEDQTYPOST`, `CURRENTCOSTPRICE` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2158 | `silver_ADEMPIERE.PP_ORDER_COST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_COSTTYPE_ID`, `M_PRODUCT_ID`, `PP_ORDER_COST_ID`, `PP_ORDER_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-3001 | `silver_ADEMPIERE.PP_ORDER_COST` has one row per `PP_ORDER_COST_ID`. | unique: not run |
| CON-488 | `ADEMPIERE__PP_ORDER_COST`.`COSTINGMETHOD`: accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _ (from application code). | accepted values `A` Average PO, `F` Fifo, `I` Average Invoice, `L` Lifo, `S` Standard Costing, `U` User Defined, `i` Last Invoice, `p` Last PO Price, `x` _: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__PP_ORDER_COST`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" on `AD_WORKFLOW_ID`, `C_ACCTSCHEMA_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `M_COSTTYPE_ID`, `M_PRODUCT_ID`, `PP_ORDER_ID` (CON-6206 to CON-6212; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_COST_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_COST` — [model page](../../target/silver/tables/adempiere__pp_order_cost.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order_cost-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
