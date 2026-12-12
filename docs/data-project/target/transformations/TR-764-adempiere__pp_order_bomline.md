---
title: "TR-764 ADEMPIERE__PP_ORDER_BOMLINE"
order: 1163
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fcbe9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-764 ADEMPIERE__PP_ORDER_BOMLINE

How `silver_ADEMPIERE.PP_ORDER_BOMLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-764 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE` (from [ADEMPIERE.PP_ORDER_BOMLINE](../../source/data-model/pp/pp_order_bomline.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_BOMLINE` — [model page](../../target/silver/tables/adempiere__pp_order_bomline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_BOMLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_BOMLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCRITICAL` = computed as `CASE "ISCRITICAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISQTYPERCENTAGE` = computed as `CASE "ISQTYPERCENTAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `DESCRIPTION`, `FEATURE`, `M_PRODUCT_ID`, `BACKFLUSHGROUP`, `C_UOM_ID`, `COMPONENTTYPE`, `CREATED`, `CREATEDBY`, `DATEDELIVERED`, `FORECAST`, `HELP`, `ISSUEMETHOD` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2155 | `silver_ADEMPIERE.PP_ORDER_BOMLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `ISACTIVE`, `ISCRITICAL`, `LINE`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PP_ORDER_BOMLINE_ID`, `PP_ORDER_BOM_ID`, `PP_ORDER_ID`, `QTYBATCH`, `QTYBOM`, `QTYDELIVERED`, `QTYPOST`, `QTYREJECT`, `QTYREQUIERED`, `QTYRESERVED`, `QTYSCRAP`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (24 columns): not run 24 |
| CON-2998 | `silver_ADEMPIERE.PP_ORDER_BOMLINE` has one row per `PP_ORDER_BOMLINE_ID`. | unique: not run |
| CON-486 | `ADEMPIERE__PP_ORDER_BOMLINE`.`COMPONENTTYPE`: accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant (from application code). | accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant: not run |
| CON-487 | `ADEMPIERE__PP_ORDER_BOMLINE`.`ISSUEMETHOD`: accepted values `0` Issue, `1` Backflush, `2` Floor Stock (from application code). | accepted values `0` Issue, `1` Backflush, `2` Floor Stock: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__PP_ORDER_BOMLINE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_CHANGENOTICE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PP_ORDER_BOM_ID`, `PP_ORDER_ID` (CON-6193 to CON-6201; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_BOMLINE_ID; rows deleted in the source (tombstones).
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_BOMLINE` — [model page](../../target/silver/tables/adempiere__pp_order_bomline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order_bomline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
