---
title: "TR-771 ADEMPIERE__PP_ORDER_NODE_PRODUCT"
order: 1170
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c45d1d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-771 ADEMPIERE__PP_ORDER_NODE_PRODUCT

|  |  |
|---|---|
| ID | TR-771 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_NODE_PRODUCT` (from [ADEMPIERE.PP_ORDER_NODE_PRODUCT](../../source/tables/adempiere.pp_order_node_product.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT` — [model page](../../target/silver/tables/adempiere__pp_order_node_product.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_NODE_PRODUCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_NODE_PRODUCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_NODE_PRODUCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSUBCONTRACTING` = computed as `CASE "ISSUBCONTRACTING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `M_PRODUCT_ID`, `PP_ORDER_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_NODE_PRODUCT_ID`, `PP_ORDER_WORKFLOW_ID`, `UPDATED`, `UPDATEDBY`, `YIELD` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1621 | `silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PRODUCT_ID`, `PP_ORDER_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_NODE_PRODUCT_ID`, `PP_ORDER_WORKFLOW_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2464 | `silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT` has one row per `PP_ORDER_NODE_PRODUCT_ID`. | unique: not run |
| CON-5698 | `ADEMPIERE__PP_ORDER_NODE_PRODUCT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5699 | `ADEMPIERE__PP_ORDER_NODE_PRODUCT`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-5700 | `ADEMPIERE__PP_ORDER_NODE_PRODUCT`.`PP_ORDER_NODE_ID` references ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID". | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID": not run |
| CON-5701 | `ADEMPIERE__PP_ORDER_NODE_PRODUCT`.`PP_ORDER_WORKFLOW_ID` references ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID". | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_NODE_PRODUCT_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT` — [model page](../../target/silver/tables/adempiere__pp_order_node_product.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order_node_product-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
