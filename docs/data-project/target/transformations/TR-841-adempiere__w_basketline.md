---
title: "TR-841 ADEMPIERE__W_BASKETLINE"
order: 1240
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7c0f2c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-841 ADEMPIERE__W_BASKETLINE

|  |  |
|---|---|
| ID | TR-841 |
| Input | `bronze_idem_ADEMPIERE.W_BASKETLINE` (from [ADEMPIERE.W_BASKETLINE](../../source/tables/adempiere.w_basketline.md)) |
| Output | `silver_ADEMPIERE.W_BASKETLINE` — [model page](../../target/silver/tables/adempiere__w_basketline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_BASKETLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_BASKETLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_BASKETLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `W_BASKETLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `W_BASKET_ID`, `LINE`, `QTY`, `PRICE`, `PRODUCT` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1691 | `silver_ADEMPIERE.W_BASKETLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ISACTIVE`, `LINE`, `PRICE`, `PRODUCT`, `QTY`, `UPDATED`, `UPDATEDBY`, `W_BASKETLINE_ID`, `W_BASKET_ID` never NULL. | not_null (14 columns): not run 14 |
| CON-2534 | `silver_ADEMPIERE.W_BASKETLINE` has one row per `W_BASKETLINE_ID`. | unique: not run |
| CON-5922 | `ADEMPIERE__W_BASKETLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5923 | `ADEMPIERE__W_BASKETLINE`.`W_BASKET_ID` references ADEMPIERE__W_BASKET."W_BASKET_ID". | relationships → ADEMPIERE__W_BASKET."W_BASKET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_BASKETLINE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_BASKETLINE` — [model page](../../target/silver/tables/adempiere__w_basketline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__w_basketline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
